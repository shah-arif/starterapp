import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

part 'auth_remote_datasource.g.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> register(
    String email,
    String password,
    String name,
  );
  Future<void> logout();
  Future<UserModel> getProfile();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    try {
      // final response = await dioClient.post(
      //   ApiConstants.login,
      //   data: {
      //     'email': email,
      //     'password': password,
      //   },
      // );
      // Mocked response for data
      Future<Response> response = Future.delayed(
        const Duration(seconds: 1),
        () => Response(
          requestOptions: RequestOptions(path: ApiConstants.login),
          data: {
            'user': {
              'id': '1',
              'email': email,
              'name': 'Mocked User',
            },
            'accessToken': 'mocked_access_token',
            'refreshToken': 'mocked_refresh_token',
          },
          statusCode: 200,
        ),
      );
      return AuthResponseModel.fromJson((await response).data);
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Login failed',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<AuthResponseModel> register(
    String email,
    String password,
    String name,
  ) async {
    try {
      final response = await dioClient.post(
        ApiConstants.register,
        data: {'email': email, 'password': password, 'name': name},
      );

      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Registration failed',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      await dioClient.post(ApiConstants.logout);
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Logout failed',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await dioClient.get(ApiConstants.userProfile);
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Failed to get profile',
        e.response?.statusCode,
      );
    }
  }
}

@riverpod
AuthRemoteDataSource authRemoteDataSource(Ref ref) {
  return AuthRemoteDataSourceImpl(ref.watch(dioClientProvider));
}
