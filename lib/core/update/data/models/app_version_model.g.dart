// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_version_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlatformVersionModel _$PlatformVersionModelFromJson(
  Map<String, dynamic> json,
) => _PlatformVersionModel(
  id: json['id'] as String,
  platformName: json['platform_name'] as String,
  appName: json['app_name'] as String,
  demoOtp: json['demo_otp'] as String,
  demoUserId: json['demo_user_id'] as String,
  platformUrl: json['platform_url'] as String,
  currentVersion: json['current_version'] as String,
  minimumVersion: json['minimum_version'] as String,
  releaseNote: json['release_note'] as String,
  forceUpdate: json['force_update'] as String,
  isTerminated: json['is_terminated'] as String,
  isMaintainance: json['is_maintainance'] as String,
  notice: json['notice'] as String,
  note: json['note'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$PlatformVersionModelToJson(
  _PlatformVersionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'platform_name': instance.platformName,
  'app_name': instance.appName,
  'demo_otp': instance.demoOtp,
  'demo_user_id': instance.demoUserId,
  'platform_url': instance.platformUrl,
  'current_version': instance.currentVersion,
  'minimum_version': instance.minimumVersion,
  'release_note': instance.releaseNote,
  'force_update': instance.forceUpdate,
  'is_terminated': instance.isTerminated,
  'is_maintainance': instance.isMaintainance,
  'notice': instance.notice,
  'note': instance.note,
  'status': instance.status,
};

_AppVersionModel _$AppVersionModelFromJson(Map<String, dynamic> json) =>
    _AppVersionModel(
      playStore: PlatformVersionModel.fromJson(
        json['PlayStore'] as Map<String, dynamic>,
      ),
      appStore: PlatformVersionModel.fromJson(
        json['AppStore'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AppVersionModelToJson(_AppVersionModel instance) =>
    <String, dynamic>{
      'PlayStore': instance.playStore,
      'AppStore': instance.appStore,
    };

_AppVersionResponse _$AppVersionResponseFromJson(Map<String, dynamic> json) =>
    _AppVersionResponse(
      status: json['status'] as String,
      code: json['code'] as String,
      version: AppVersionModel.fromJson(
        json['version'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$AppVersionResponseToJson(_AppVersionResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'code': instance.code,
      'version': instance.version,
    };
