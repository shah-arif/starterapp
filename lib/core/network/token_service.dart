import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../constants/api_constants.dart';
import '../constants/storage_constants.dart';
import '../utils/logger.dart';

part 'token_service.g.dart';

class TokenService {
  final _storage = const FlutterSecureStorage();

  /// Prevents multiple simultaneous refresh calls (race condition guard)
  Future<String?>? _refreshFuture;

  Future<String?> getAccessToken() =>
      _storage.read(key: StorageConstants.accessToken);

  Future<String?> getRefreshToken() =>
      _storage.read(key: StorageConstants.refreshToken);

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      _storage.write(key: StorageConstants.accessToken, value: accessToken),
      _storage.write(key: StorageConstants.refreshToken, value: refreshToken),
    ]);
    AppLogger.info('Tokens saved successfully');
  }

  Future<void> clearTokens() async {
    await Future.wait([
      _storage.delete(key: StorageConstants.accessToken),
      _storage.delete(key: StorageConstants.refreshToken),
    ]);
    AppLogger.info('Tokens cleared');
  }

  Future<bool> hasValidTokens() async {
    final token = await getAccessToken();
    return token != null && token.isNotEmpty;
  }

  /// Deduplicates concurrent refresh calls — only one HTTP call goes out
  /// even if multiple requests 401 simultaneously.
  Future<String> refreshAccessToken() {
    _refreshFuture ??= _doRefresh().whenComplete(() {
      _refreshFuture = null;
    }) as Future<String?>?;
    return _refreshFuture!.then((_) async {
      final token = await getAccessToken();
      if (token == null) throw Exception('Access token missing after refresh');
      return token;
    });
  }

  Future<void> _doRefresh() async {
    final refreshToken = await getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception('No refresh token available — user must re-login');
    }

    AppLogger.info('Refreshing access token...');

    // Plain Dio — NOT the app Dio — to avoid interceptor loops
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    final response = await dio.post(
      ApiConstants.refreshToken,
      data: {'refresh_token': refreshToken},
    );

    final data = response.data as Map<String, dynamic>;
    final newAccessToken = data['access_token'] as String?;
    final newRefreshToken = data['refresh_token'] as String?;

    if (newAccessToken == null) {
      throw Exception('Invalid refresh response: missing access_token');
    }

    await saveTokens(
      accessToken: newAccessToken,
      // Fall back to existing refresh token if server uses non-rotating strategy
      refreshToken: newRefreshToken ?? refreshToken,
    );

    AppLogger.info('Token refresh successful');
  }
}

@riverpod
TokenService tokenService(Ref ref) {
  return TokenService();
}