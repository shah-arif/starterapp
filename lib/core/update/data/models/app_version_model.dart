import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/app_version_entity.dart';

part 'app_version_model.freezed.dart';
part 'app_version_model.g.dart';

@freezed
abstract class PlatformVersionModel with _$PlatformVersionModel {
  const PlatformVersionModel._();

  const factory PlatformVersionModel({
    required String id,
    @JsonKey(name: 'platform_name') required String platformName,
    @JsonKey(name: 'app_name') required String appName,
    @JsonKey(name: 'demo_otp') required String demoOtp,
    @JsonKey(name: 'demo_user_id') required String demoUserId,
    @JsonKey(name: 'platform_url') required String platformUrl,
    @JsonKey(name: 'current_version') required String currentVersion,
    @JsonKey(name: 'minimum_version') required String minimumVersion,
    @JsonKey(name: 'release_note') required String releaseNote,
    @JsonKey(name: 'force_update') required String forceUpdate,
    @JsonKey(name: 'is_terminated') required String isTerminated,
    @JsonKey(name: 'is_maintainance') required String isMaintainance,
    required String notice,
    required String note,
    required String status,
  }) = _PlatformVersionModel;

  factory PlatformVersionModel.fromJson(Map<String, dynamic> json) =>
      _$PlatformVersionModelFromJson(json);

  PlatformVersionEntity toEntity() => PlatformVersionEntity(
        platformName: platformName,
        currentVersion: currentVersion,
        minimumVersion: minimumVersion,
        releaseNote: releaseNote,
        platformUrl: platformUrl,
        demoOtp: demoOtp,
        demoUserId: demoUserId,
        forceUpdate: forceUpdate == '1',
        isTerminated: isTerminated == '1',
        isMaintenance: isMaintainance == '1',
        notice: notice,
        note: note,
      );
}

@freezed
abstract class AppVersionModel with _$AppVersionModel {
  const AppVersionModel._();

  const factory AppVersionModel({
    @JsonKey(name: 'PlayStore') required PlatformVersionModel playStore,
    @JsonKey(name: 'AppStore') required PlatformVersionModel appStore,
  }) = _AppVersionModel;

  factory AppVersionModel.fromJson(Map<String, dynamic> json) =>
      _$AppVersionModelFromJson(json);

  AppVersionEntity toEntity() => AppVersionEntity(
        playStore: playStore.toEntity(),
        appStore: appStore.toEntity(),
      );
}

@freezed
abstract class AppVersionResponse with _$AppVersionResponse {
  const AppVersionResponse._();

  const factory AppVersionResponse({
    required String status,
    required String code,
    required AppVersionModel version,
  }) = _AppVersionResponse;

  factory AppVersionResponse.fromJson(Map<String, dynamic> json) =>
      _$AppVersionResponseFromJson(json);
}