import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/core/update/data/repositories/app_update_repository_impl.dart';
import '../entities/app_version_entity.dart';
import '../repositories/app_update_repository.dart';

part 'get_app_version_usecase.g.dart';

class GetAppVersionUsecase {
  const GetAppVersionUsecase(this._repository);

  final AppUpdateRepository _repository;

  Future<Either<Failure, AppVersionEntity>> call() =>
      _repository.getAppVersion();
}


@riverpod
GetAppVersionUsecase getAppVersionUsecase(Ref ref) {
  return GetAppVersionUsecase(ref.watch(appUpdateRepositoryProvider));
}