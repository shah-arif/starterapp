import 'package:dio/dio.dart';
import 'package:starterapp/core/network/token_service.dart';
import '../constants/api_constants.dart';
import '../utils/logger.dart';

class AuthInterceptor extends Interceptor {
  final TokenService tokenService;

  AuthInterceptor({required this.tokenService});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await tokenService.getAccessToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final isUnauthorized = err.response?.statusCode == 401;
    final isRefreshEndpoint =
        err.requestOptions.path.contains(ApiConstants.refreshToken);

    if (!isUnauthorized || isRefreshEndpoint) {
      return handler.next(err);
    }

    try {
      AppLogger.info('401 detected — attempting token refresh');
      final newToken = await tokenService.refreshAccessToken();

      final retryOptions = err.requestOptions;
      retryOptions.headers['Authorization'] = 'Bearer $newToken';

      // Plain Dio to avoid re-triggering AuthInterceptor
      final response = await Dio().fetch(retryOptions);
      return handler.resolve(response);
    } on DioException catch (e) {
      AppLogger.error('Token refresh failed', e);
      await tokenService.clearTokens();
      return handler.next(e);
    } catch (e) {
      AppLogger.error('Unexpected error during token refresh', e);
      await tokenService.clearTokens();
      return handler.next(err);
    }
  }
}

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final message = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        'Connection timeout. Please check your internet connection.',
      DioExceptionType.badResponse =>
        _handleStatusCode(err.response?.statusCode),
      DioExceptionType.cancel => 'Request cancelled',
      DioExceptionType.connectionError =>
        'No internet connection. Please try again.',
      _ => 'Network error occurred',
    };

    AppLogger.error('API Error: $message', err);
    handler.next(err);
  }

  String _handleStatusCode(int? statusCode) => switch (statusCode) {
        400 => 'Bad request',
        401 => 'Unauthorized access',
        403 => 'Forbidden',
        404 => 'Not found',
        422 => 'Validation error',
        429 => 'Too many requests. Please slow down.',
        500 => 'Internal server error',
        502 => 'Bad gateway',
        503 => 'Service unavailable',
        _ => 'Server error occurred (${statusCode ?? 'unknown'})',
      };
}