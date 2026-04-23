import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_version_entity.freezed.dart';

@freezed
abstract class PlatformVersionEntity with _$PlatformVersionEntity {
  const factory PlatformVersionEntity({
    required String platformName,
    required String currentVersion,
    required String minimumVersion,
    required String releaseNote,
    required String platformUrl,
    required String demoOtp,
    required String demoUserId,
    required bool forceUpdate,
    required bool isTerminated,
    required bool isMaintenance,
    required String notice,
    required String note,
  }) = _PlatformVersionEntity;
}

@freezed
abstract class AppVersionEntity with _$AppVersionEntity {
  const factory AppVersionEntity({
    required PlatformVersionEntity playStore,
    required PlatformVersionEntity appStore,
  }) = _AppVersionEntity;
}