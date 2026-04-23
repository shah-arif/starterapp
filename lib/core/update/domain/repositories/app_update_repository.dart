import 'package:fpdart/fpdart.dart';
import 'package:starterapp/core/errors/failures.dart';
import '../entities/app_version_entity.dart';

abstract interface class AppUpdateRepository {
  Future<Either<Failure, AppVersionEntity>> getAppVersion();
}