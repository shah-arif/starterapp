import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/exceptions.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/core/network/network_info.dart';
import '../../domain/entities/app_version_entity.dart';
import '../../domain/repositories/app_update_repository.dart';
import '../datasources/app_update_remote_datasource.dart';
import '../datasources/app_update_remote_datasource_impl.dart';

part 'app_update_repository_impl.g.dart';

class AppUpdateRepositoryImpl implements AppUpdateRepository {
  const AppUpdateRepositoryImpl({required AppUpdateRemoteDatasource remoteDatasource, required NetworkInfo networkInfo})
      : _remoteDatasource = remoteDatasource,
        _networkInfo = networkInfo;

  final AppUpdateRemoteDatasource _remoteDatasource;
  final NetworkInfo _networkInfo;

  @override
  Future<Either<Failure, AppVersionEntity>> getAppVersion() async {
    final isConnected = await _networkInfo.isConnected;

    if (!isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }
    try {
      final response = await _remoteDatasource.getAppVersion();
      return right(response.version.toEntity());
    } on NetworkException catch (e) {
      return left(NetworkFailure(e.message));
    } on AuthException catch (e) {
      return left(AuthenticationFailure(e.message));
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}

@riverpod
AppUpdateRepository appUpdateRepository(Ref ref) {
  return AppUpdateRepositoryImpl(
    remoteDatasource: ref.watch(appUpdateRemoteDatasourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
}