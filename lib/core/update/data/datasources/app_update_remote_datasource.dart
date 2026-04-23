import 'package:starterapp/core/update/data/models/app_version_model.dart';

abstract interface class AppUpdateRemoteDatasource {
  Future<AppVersionResponse> getAppVersion();
}