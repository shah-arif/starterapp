import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

part 'auth_repository_impl.g.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final NetworkInfo networkInfo;
  
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });
  
  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    if (!await networkInfo.isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }
    
    try {
      final authResponse = await remoteDataSource.login(email, password);
      
      // Cache tokens and user
      await localDataSource.cacheAuthTokens(
        authResponse.accessToken,
        authResponse.refreshToken,
      );
      await localDataSource.cacheUser(authResponse.user);
      
      return right(authResponse.user.toEntity());
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } on CacheException catch (e) {
      return left(CacheFailure(e.message));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, User>> register(
    String email,
    String password,
    String name,
  ) async {
    if (!await networkInfo.isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }
    
    try {
      final authResponse = await remoteDataSource.register(
        email,
        password,
        name,
      );
      
      await localDataSource.cacheAuthTokens(
        authResponse.accessToken,
        authResponse.refreshToken,
      );
      await localDataSource.cacheUser(authResponse.user);
      
      return right(authResponse.user.toEntity());
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } on CacheException catch (e) {
      return left(CacheFailure(e.message));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      if (await networkInfo.isConnected) {
        await remoteDataSource.logout();
      }
      await localDataSource.clearAuthData();
      return right(unit);
    } on ServerException catch (e) {
      // Still clear local data even if server call fails
      await localDataSource.clearAuthData();
      return left(ServerFailure(e.message, e.statusCode));
    } on CacheException catch (e) {
      return left(CacheFailure(e.message));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }
  
  @override
  Future<Either<Failure, Option<User>>> getCurrentUser() async {
    try {
      final cachedUser = await localDataSource.getCachedUser();
      
      if (cachedUser != null) {
        return right(some(cachedUser.toEntity()));
      }
      
      if (await networkInfo.isConnected) {
        final token = await localDataSource.getAccessToken();
        if (token != null) {
          final user = await remoteDataSource.getProfile();
          await localDataSource.cacheUser(user);
          return right(some(user.toEntity()));
        }
      }
      
      return right(none());
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } on CacheException catch (e) {
      return left(CacheFailure(e.message));
    } catch (e) {
      return right(none());
    }
  }
  
  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final token = await localDataSource.getAccessToken();
      return right(token != null && token.isNotEmpty);
    } catch (e) {
      return right(false);
    }
  }
}

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    localDataSource: ref.watch(authLocalDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
}