import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/network/token_service.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';
import 'dart:convert';
import '../../../../main.dart';

part 'auth_local_datasource.g.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheAuthTokens(String accessToken, String refreshToken);
  Future<void> cacheUser(UserModel user);
  Future<UserModel?> getCachedUser();
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearAuthData();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final TokenService tokenService;   
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  
  AuthLocalDataSourceImpl({
    required this.tokenService,
    required this.secureStorage,
    required this.sharedPreferences,
  });
  
  @override
  Future<void> cacheAuthTokens(String accessToken, String refreshToken) async {
    try {
      await tokenService.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
    } catch (e) {
      throw const CacheException('Failed to cache auth tokens');
    }
  }
  
  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      await Future.wait([
        sharedPreferences.setString(
          StorageConstants.cachedUser,
          json.encode(user.toJson()),
        ),
        secureStorage.write(
          key: StorageConstants.userId,
          value: user.id,
        ),
      ]);
    } catch (e) {
      throw const CacheException('Failed to cache user data');
    }
  }
  
  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final userJson = sharedPreferences.getString(StorageConstants.cachedUser);
      if (userJson != null) {
        return UserModel.fromJson(json.decode(userJson));
      }
      return null;
    } catch (e) {
      throw const CacheException('Failed to get cached user');
    }
  }
  
  @override
  Future<String?> getAccessToken() async {
    try {
      return await tokenService.getAccessToken();
    } catch (e) {
      throw const CacheException('Failed to get access token');
    }
  }
  
  @override
  Future<String?> getRefreshToken() async {
    try {
      return await secureStorage.read(key: StorageConstants.refreshToken);
    } catch (e) {
      throw const CacheException('Failed to get refresh token');
    }
  }
  
  @override
  Future<void> clearAuthData() async {
    try {
      await Future.wait([
        tokenService.clearTokens(),          // clears accessToken + refreshToken
        secureStorage.delete(key: StorageConstants.userId),
        sharedPreferences.remove(StorageConstants.cachedUser),
      ]);
    } catch (e) {
      throw const CacheException('Failed to clear auth data');
    }
  }
}

@riverpod
AuthLocalDataSource authLocalDataSource(Ref ref) {
  return AuthLocalDataSourceImpl(
    tokenService: ref.watch(tokenServiceProvider),
    secureStorage: const FlutterSecureStorage(),
    sharedPreferences: ref.watch(sharedPreferencesProvider),
  );
}