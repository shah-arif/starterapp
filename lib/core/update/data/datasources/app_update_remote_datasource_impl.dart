
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/constants/api_constants.dart';
import 'package:starterapp/core/errors/exceptions.dart';

import '../../../../core/network/dio_client.dart';
import '../models/app_version_model.dart';
import 'app_update_remote_datasource.dart';

part 'app_update_remote_datasource_impl.g.dart';

class AppUpdateRemoteDatasourceImpl implements AppUpdateRemoteDatasource {
  const AppUpdateRemoteDatasourceImpl(this._dioClient);

  final DioClient _dioClient;

  @override
  Future<AppVersionResponse> getAppVersion() async {
    try {

      final params = {
        'api_secret': 'kAXan6SFy5U3UrzHMMQgCzFEHwU9jzuBF6kbsFMjRsCSY8fFVhwhRTZvBqrMbcK3',
        'app_id': '4'
      };

      FormData formData = FormData.fromMap(params);

      final response = await _dioClient.post(ApiConstants.checkVersion, data: formData);
      var responseData = response.data is String
          ? jsonDecode(response.data)
          : response.data;
      return AppVersionResponse.fromJson(
        responseData as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      switch (e.type) {
        case DioExceptionType.connectionError:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.connectionTimeout:
          throw NetworkException(
            e.message ?? 'Network connection failed',
          );
        case DioExceptionType.badResponse:
          if (statusCode == 401 || statusCode == 403) {
            throw AuthException(
              e.response?.statusMessage ?? 'Authentication failed',
            );
          }
          throw ServerException(
            e.response?.statusMessage ?? 'Server error occurred',
            statusCode,
          );
        default:
          throw ServerException(
            e.message ?? 'Unexpected error occurred',
            statusCode,
          );
      }
    } catch (e) {
      // Already a typed exception — rethrow as-is
      if (e is ServerException || e is NetworkException || e is AuthException) {
        rethrow;
      }
      throw ServerException(e.toString());
    }
  }
}

@riverpod
AppUpdateRemoteDatasource appUpdateRemoteDatasource(Ref ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AppUpdateRemoteDatasourceImpl(dioClient);
}