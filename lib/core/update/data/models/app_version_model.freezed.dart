// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_version_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlatformVersionModel {

 String get id;@JsonKey(name: 'platform_name') String get platformName;@JsonKey(name: 'app_name') String get appName;@JsonKey(name: 'demo_otp') String get demoOtp;@JsonKey(name: 'demo_user_id') String get demoUserId;@JsonKey(name: 'platform_url') String get platformUrl;@JsonKey(name: 'current_version') String get currentVersion;@JsonKey(name: 'minimum_version') String get minimumVersion;@JsonKey(name: 'release_note') String get releaseNote;@JsonKey(name: 'force_update') String get forceUpdate;@JsonKey(name: 'is_terminated') String get isTerminated;@JsonKey(name: 'is_maintainance') String get isMaintainance; String get notice; String get note; String get status;
/// Create a copy of PlatformVersionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatformVersionModelCopyWith<PlatformVersionModel> get copyWith => _$PlatformVersionModelCopyWithImpl<PlatformVersionModel>(this as PlatformVersionModel, _$identity);

  /// Serializes this PlatformVersionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlatformVersionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.platformName, platformName) || other.platformName == platformName)&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.demoOtp, demoOtp) || other.demoOtp == demoOtp)&&(identical(other.demoUserId, demoUserId) || other.demoUserId == demoUserId)&&(identical(other.platformUrl, platformUrl) || other.platformUrl == platformUrl)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion)&&(identical(other.releaseNote, releaseNote) || other.releaseNote == releaseNote)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate)&&(identical(other.isTerminated, isTerminated) || other.isTerminated == isTerminated)&&(identical(other.isMaintainance, isMaintainance) || other.isMaintainance == isMaintainance)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.note, note) || other.note == note)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,platformName,appName,demoOtp,demoUserId,platformUrl,currentVersion,minimumVersion,releaseNote,forceUpdate,isTerminated,isMaintainance,notice,note,status);

@override
String toString() {
  return 'PlatformVersionModel(id: $id, platformName: $platformName, appName: $appName, demoOtp: $demoOtp, demoUserId: $demoUserId, platformUrl: $platformUrl, currentVersion: $currentVersion, minimumVersion: $minimumVersion, releaseNote: $releaseNote, forceUpdate: $forceUpdate, isTerminated: $isTerminated, isMaintainance: $isMaintainance, notice: $notice, note: $note, status: $status)';
}


}

/// @nodoc
abstract mixin class $PlatformVersionModelCopyWith<$Res>  {
  factory $PlatformVersionModelCopyWith(PlatformVersionModel value, $Res Function(PlatformVersionModel) _then) = _$PlatformVersionModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'platform_name') String platformName,@JsonKey(name: 'app_name') String appName,@JsonKey(name: 'demo_otp') String demoOtp,@JsonKey(name: 'demo_user_id') String demoUserId,@JsonKey(name: 'platform_url') String platformUrl,@JsonKey(name: 'current_version') String currentVersion,@JsonKey(name: 'minimum_version') String minimumVersion,@JsonKey(name: 'release_note') String releaseNote,@JsonKey(name: 'force_update') String forceUpdate,@JsonKey(name: 'is_terminated') String isTerminated,@JsonKey(name: 'is_maintainance') String isMaintainance, String notice, String note, String status
});




}
/// @nodoc
class _$PlatformVersionModelCopyWithImpl<$Res>
    implements $PlatformVersionModelCopyWith<$Res> {
  _$PlatformVersionModelCopyWithImpl(this._self, this._then);

  final PlatformVersionModel _self;
  final $Res Function(PlatformVersionModel) _then;

/// Create a copy of PlatformVersionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? platformName = null,Object? appName = null,Object? demoOtp = null,Object? demoUserId = null,Object? platformUrl = null,Object? currentVersion = null,Object? minimumVersion = null,Object? releaseNote = null,Object? forceUpdate = null,Object? isTerminated = null,Object? isMaintainance = null,Object? notice = null,Object? note = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,platformName: null == platformName ? _self.platformName : platformName // ignore: cast_nullable_to_non_nullable
as String,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,demoOtp: null == demoOtp ? _self.demoOtp : demoOtp // ignore: cast_nullable_to_non_nullable
as String,demoUserId: null == demoUserId ? _self.demoUserId : demoUserId // ignore: cast_nullable_to_non_nullable
as String,platformUrl: null == platformUrl ? _self.platformUrl : platformUrl // ignore: cast_nullable_to_non_nullable
as String,currentVersion: null == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,releaseNote: null == releaseNote ? _self.releaseNote : releaseNote // ignore: cast_nullable_to_non_nullable
as String,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as String,isTerminated: null == isTerminated ? _self.isTerminated : isTerminated // ignore: cast_nullable_to_non_nullable
as String,isMaintainance: null == isMaintainance ? _self.isMaintainance : isMaintainance // ignore: cast_nullable_to_non_nullable
as String,notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlatformVersionModel].
extension PlatformVersionModelPatterns on PlatformVersionModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlatformVersionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlatformVersionModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlatformVersionModel value)  $default,){
final _that = this;
switch (_that) {
case _PlatformVersionModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlatformVersionModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlatformVersionModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'platform_name')  String platformName, @JsonKey(name: 'app_name')  String appName, @JsonKey(name: 'demo_otp')  String demoOtp, @JsonKey(name: 'demo_user_id')  String demoUserId, @JsonKey(name: 'platform_url')  String platformUrl, @JsonKey(name: 'current_version')  String currentVersion, @JsonKey(name: 'minimum_version')  String minimumVersion, @JsonKey(name: 'release_note')  String releaseNote, @JsonKey(name: 'force_update')  String forceUpdate, @JsonKey(name: 'is_terminated')  String isTerminated, @JsonKey(name: 'is_maintainance')  String isMaintainance,  String notice,  String note,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlatformVersionModel() when $default != null:
return $default(_that.id,_that.platformName,_that.appName,_that.demoOtp,_that.demoUserId,_that.platformUrl,_that.currentVersion,_that.minimumVersion,_that.releaseNote,_that.forceUpdate,_that.isTerminated,_that.isMaintainance,_that.notice,_that.note,_that.status);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'platform_name')  String platformName, @JsonKey(name: 'app_name')  String appName, @JsonKey(name: 'demo_otp')  String demoOtp, @JsonKey(name: 'demo_user_id')  String demoUserId, @JsonKey(name: 'platform_url')  String platformUrl, @JsonKey(name: 'current_version')  String currentVersion, @JsonKey(name: 'minimum_version')  String minimumVersion, @JsonKey(name: 'release_note')  String releaseNote, @JsonKey(name: 'force_update')  String forceUpdate, @JsonKey(name: 'is_terminated')  String isTerminated, @JsonKey(name: 'is_maintainance')  String isMaintainance,  String notice,  String note,  String status)  $default,) {final _that = this;
switch (_that) {
case _PlatformVersionModel():
return $default(_that.id,_that.platformName,_that.appName,_that.demoOtp,_that.demoUserId,_that.platformUrl,_that.currentVersion,_that.minimumVersion,_that.releaseNote,_that.forceUpdate,_that.isTerminated,_that.isMaintainance,_that.notice,_that.note,_that.status);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'platform_name')  String platformName, @JsonKey(name: 'app_name')  String appName, @JsonKey(name: 'demo_otp')  String demoOtp, @JsonKey(name: 'demo_user_id')  String demoUserId, @JsonKey(name: 'platform_url')  String platformUrl, @JsonKey(name: 'current_version')  String currentVersion, @JsonKey(name: 'minimum_version')  String minimumVersion, @JsonKey(name: 'release_note')  String releaseNote, @JsonKey(name: 'force_update')  String forceUpdate, @JsonKey(name: 'is_terminated')  String isTerminated, @JsonKey(name: 'is_maintainance')  String isMaintainance,  String notice,  String note,  String status)?  $default,) {final _that = this;
switch (_that) {
case _PlatformVersionModel() when $default != null:
return $default(_that.id,_that.platformName,_that.appName,_that.demoOtp,_that.demoUserId,_that.platformUrl,_that.currentVersion,_that.minimumVersion,_that.releaseNote,_that.forceUpdate,_that.isTerminated,_that.isMaintainance,_that.notice,_that.note,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlatformVersionModel extends PlatformVersionModel {
  const _PlatformVersionModel({required this.id, @JsonKey(name: 'platform_name') required this.platformName, @JsonKey(name: 'app_name') required this.appName, @JsonKey(name: 'demo_otp') required this.demoOtp, @JsonKey(name: 'demo_user_id') required this.demoUserId, @JsonKey(name: 'platform_url') required this.platformUrl, @JsonKey(name: 'current_version') required this.currentVersion, @JsonKey(name: 'minimum_version') required this.minimumVersion, @JsonKey(name: 'release_note') required this.releaseNote, @JsonKey(name: 'force_update') required this.forceUpdate, @JsonKey(name: 'is_terminated') required this.isTerminated, @JsonKey(name: 'is_maintainance') required this.isMaintainance, required this.notice, required this.note, required this.status}): super._();
  factory _PlatformVersionModel.fromJson(Map<String, dynamic> json) => _$PlatformVersionModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'platform_name') final  String platformName;
@override@JsonKey(name: 'app_name') final  String appName;
@override@JsonKey(name: 'demo_otp') final  String demoOtp;
@override@JsonKey(name: 'demo_user_id') final  String demoUserId;
@override@JsonKey(name: 'platform_url') final  String platformUrl;
@override@JsonKey(name: 'current_version') final  String currentVersion;
@override@JsonKey(name: 'minimum_version') final  String minimumVersion;
@override@JsonKey(name: 'release_note') final  String releaseNote;
@override@JsonKey(name: 'force_update') final  String forceUpdate;
@override@JsonKey(name: 'is_terminated') final  String isTerminated;
@override@JsonKey(name: 'is_maintainance') final  String isMaintainance;
@override final  String notice;
@override final  String note;
@override final  String status;

/// Create a copy of PlatformVersionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlatformVersionModelCopyWith<_PlatformVersionModel> get copyWith => __$PlatformVersionModelCopyWithImpl<_PlatformVersionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlatformVersionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlatformVersionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.platformName, platformName) || other.platformName == platformName)&&(identical(other.appName, appName) || other.appName == appName)&&(identical(other.demoOtp, demoOtp) || other.demoOtp == demoOtp)&&(identical(other.demoUserId, demoUserId) || other.demoUserId == demoUserId)&&(identical(other.platformUrl, platformUrl) || other.platformUrl == platformUrl)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion)&&(identical(other.releaseNote, releaseNote) || other.releaseNote == releaseNote)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate)&&(identical(other.isTerminated, isTerminated) || other.isTerminated == isTerminated)&&(identical(other.isMaintainance, isMaintainance) || other.isMaintainance == isMaintainance)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.note, note) || other.note == note)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,platformName,appName,demoOtp,demoUserId,platformUrl,currentVersion,minimumVersion,releaseNote,forceUpdate,isTerminated,isMaintainance,notice,note,status);

@override
String toString() {
  return 'PlatformVersionModel(id: $id, platformName: $platformName, appName: $appName, demoOtp: $demoOtp, demoUserId: $demoUserId, platformUrl: $platformUrl, currentVersion: $currentVersion, minimumVersion: $minimumVersion, releaseNote: $releaseNote, forceUpdate: $forceUpdate, isTerminated: $isTerminated, isMaintainance: $isMaintainance, notice: $notice, note: $note, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PlatformVersionModelCopyWith<$Res> implements $PlatformVersionModelCopyWith<$Res> {
  factory _$PlatformVersionModelCopyWith(_PlatformVersionModel value, $Res Function(_PlatformVersionModel) _then) = __$PlatformVersionModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'platform_name') String platformName,@JsonKey(name: 'app_name') String appName,@JsonKey(name: 'demo_otp') String demoOtp,@JsonKey(name: 'demo_user_id') String demoUserId,@JsonKey(name: 'platform_url') String platformUrl,@JsonKey(name: 'current_version') String currentVersion,@JsonKey(name: 'minimum_version') String minimumVersion,@JsonKey(name: 'release_note') String releaseNote,@JsonKey(name: 'force_update') String forceUpdate,@JsonKey(name: 'is_terminated') String isTerminated,@JsonKey(name: 'is_maintainance') String isMaintainance, String notice, String note, String status
});




}
/// @nodoc
class __$PlatformVersionModelCopyWithImpl<$Res>
    implements _$PlatformVersionModelCopyWith<$Res> {
  __$PlatformVersionModelCopyWithImpl(this._self, this._then);

  final _PlatformVersionModel _self;
  final $Res Function(_PlatformVersionModel) _then;

/// Create a copy of PlatformVersionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? platformName = null,Object? appName = null,Object? demoOtp = null,Object? demoUserId = null,Object? platformUrl = null,Object? currentVersion = null,Object? minimumVersion = null,Object? releaseNote = null,Object? forceUpdate = null,Object? isTerminated = null,Object? isMaintainance = null,Object? notice = null,Object? note = null,Object? status = null,}) {
  return _then(_PlatformVersionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,platformName: null == platformName ? _self.platformName : platformName // ignore: cast_nullable_to_non_nullable
as String,appName: null == appName ? _self.appName : appName // ignore: cast_nullable_to_non_nullable
as String,demoOtp: null == demoOtp ? _self.demoOtp : demoOtp // ignore: cast_nullable_to_non_nullable
as String,demoUserId: null == demoUserId ? _self.demoUserId : demoUserId // ignore: cast_nullable_to_non_nullable
as String,platformUrl: null == platformUrl ? _self.platformUrl : platformUrl // ignore: cast_nullable_to_non_nullable
as String,currentVersion: null == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,releaseNote: null == releaseNote ? _self.releaseNote : releaseNote // ignore: cast_nullable_to_non_nullable
as String,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as String,isTerminated: null == isTerminated ? _self.isTerminated : isTerminated // ignore: cast_nullable_to_non_nullable
as String,isMaintainance: null == isMaintainance ? _self.isMaintainance : isMaintainance // ignore: cast_nullable_to_non_nullable
as String,notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppVersionModel {

@JsonKey(name: 'PlayStore') PlatformVersionModel get playStore;@JsonKey(name: 'AppStore') PlatformVersionModel get appStore;
/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppVersionModelCopyWith<AppVersionModel> get copyWith => _$AppVersionModelCopyWithImpl<AppVersionModel>(this as AppVersionModel, _$identity);

  /// Serializes this AppVersionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersionModel&&(identical(other.playStore, playStore) || other.playStore == playStore)&&(identical(other.appStore, appStore) || other.appStore == appStore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,playStore,appStore);

@override
String toString() {
  return 'AppVersionModel(playStore: $playStore, appStore: $appStore)';
}


}

/// @nodoc
abstract mixin class $AppVersionModelCopyWith<$Res>  {
  factory $AppVersionModelCopyWith(AppVersionModel value, $Res Function(AppVersionModel) _then) = _$AppVersionModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'PlayStore') PlatformVersionModel playStore,@JsonKey(name: 'AppStore') PlatformVersionModel appStore
});


$PlatformVersionModelCopyWith<$Res> get playStore;$PlatformVersionModelCopyWith<$Res> get appStore;

}
/// @nodoc
class _$AppVersionModelCopyWithImpl<$Res>
    implements $AppVersionModelCopyWith<$Res> {
  _$AppVersionModelCopyWithImpl(this._self, this._then);

  final AppVersionModel _self;
  final $Res Function(AppVersionModel) _then;

/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playStore = null,Object? appStore = null,}) {
  return _then(_self.copyWith(
playStore: null == playStore ? _self.playStore : playStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionModel,appStore: null == appStore ? _self.appStore : appStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionModel,
  ));
}
/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionModelCopyWith<$Res> get playStore {
  
  return $PlatformVersionModelCopyWith<$Res>(_self.playStore, (value) {
    return _then(_self.copyWith(playStore: value));
  });
}/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionModelCopyWith<$Res> get appStore {
  
  return $PlatformVersionModelCopyWith<$Res>(_self.appStore, (value) {
    return _then(_self.copyWith(appStore: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppVersionModel].
extension AppVersionModelPatterns on AppVersionModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppVersionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppVersionModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppVersionModel value)  $default,){
final _that = this;
switch (_that) {
case _AppVersionModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppVersionModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppVersionModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'PlayStore')  PlatformVersionModel playStore, @JsonKey(name: 'AppStore')  PlatformVersionModel appStore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppVersionModel() when $default != null:
return $default(_that.playStore,_that.appStore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'PlayStore')  PlatformVersionModel playStore, @JsonKey(name: 'AppStore')  PlatformVersionModel appStore)  $default,) {final _that = this;
switch (_that) {
case _AppVersionModel():
return $default(_that.playStore,_that.appStore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'PlayStore')  PlatformVersionModel playStore, @JsonKey(name: 'AppStore')  PlatformVersionModel appStore)?  $default,) {final _that = this;
switch (_that) {
case _AppVersionModel() when $default != null:
return $default(_that.playStore,_that.appStore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppVersionModel extends AppVersionModel {
  const _AppVersionModel({@JsonKey(name: 'PlayStore') required this.playStore, @JsonKey(name: 'AppStore') required this.appStore}): super._();
  factory _AppVersionModel.fromJson(Map<String, dynamic> json) => _$AppVersionModelFromJson(json);

@override@JsonKey(name: 'PlayStore') final  PlatformVersionModel playStore;
@override@JsonKey(name: 'AppStore') final  PlatformVersionModel appStore;

/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppVersionModelCopyWith<_AppVersionModel> get copyWith => __$AppVersionModelCopyWithImpl<_AppVersionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppVersionModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppVersionModel&&(identical(other.playStore, playStore) || other.playStore == playStore)&&(identical(other.appStore, appStore) || other.appStore == appStore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,playStore,appStore);

@override
String toString() {
  return 'AppVersionModel(playStore: $playStore, appStore: $appStore)';
}


}

/// @nodoc
abstract mixin class _$AppVersionModelCopyWith<$Res> implements $AppVersionModelCopyWith<$Res> {
  factory _$AppVersionModelCopyWith(_AppVersionModel value, $Res Function(_AppVersionModel) _then) = __$AppVersionModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'PlayStore') PlatformVersionModel playStore,@JsonKey(name: 'AppStore') PlatformVersionModel appStore
});


@override $PlatformVersionModelCopyWith<$Res> get playStore;@override $PlatformVersionModelCopyWith<$Res> get appStore;

}
/// @nodoc
class __$AppVersionModelCopyWithImpl<$Res>
    implements _$AppVersionModelCopyWith<$Res> {
  __$AppVersionModelCopyWithImpl(this._self, this._then);

  final _AppVersionModel _self;
  final $Res Function(_AppVersionModel) _then;

/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playStore = null,Object? appStore = null,}) {
  return _then(_AppVersionModel(
playStore: null == playStore ? _self.playStore : playStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionModel,appStore: null == appStore ? _self.appStore : appStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionModel,
  ));
}

/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionModelCopyWith<$Res> get playStore {
  
  return $PlatformVersionModelCopyWith<$Res>(_self.playStore, (value) {
    return _then(_self.copyWith(playStore: value));
  });
}/// Create a copy of AppVersionModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionModelCopyWith<$Res> get appStore {
  
  return $PlatformVersionModelCopyWith<$Res>(_self.appStore, (value) {
    return _then(_self.copyWith(appStore: value));
  });
}
}


/// @nodoc
mixin _$AppVersionResponse {

 String get status; String get code; AppVersionModel get version;
/// Create a copy of AppVersionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppVersionResponseCopyWith<AppVersionResponse> get copyWith => _$AppVersionResponseCopyWithImpl<AppVersionResponse>(this as AppVersionResponse, _$identity);

  /// Serializes this AppVersionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersionResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.code, code) || other.code == code)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,code,version);

@override
String toString() {
  return 'AppVersionResponse(status: $status, code: $code, version: $version)';
}


}

/// @nodoc
abstract mixin class $AppVersionResponseCopyWith<$Res>  {
  factory $AppVersionResponseCopyWith(AppVersionResponse value, $Res Function(AppVersionResponse) _then) = _$AppVersionResponseCopyWithImpl;
@useResult
$Res call({
 String status, String code, AppVersionModel version
});


$AppVersionModelCopyWith<$Res> get version;

}
/// @nodoc
class _$AppVersionResponseCopyWithImpl<$Res>
    implements $AppVersionResponseCopyWith<$Res> {
  _$AppVersionResponseCopyWithImpl(this._self, this._then);

  final AppVersionResponse _self;
  final $Res Function(AppVersionResponse) _then;

/// Create a copy of AppVersionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? code = null,Object? version = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as AppVersionModel,
  ));
}
/// Create a copy of AppVersionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppVersionModelCopyWith<$Res> get version {
  
  return $AppVersionModelCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppVersionResponse].
extension AppVersionResponsePatterns on AppVersionResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppVersionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppVersionResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppVersionResponse value)  $default,){
final _that = this;
switch (_that) {
case _AppVersionResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppVersionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _AppVersionResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String code,  AppVersionModel version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppVersionResponse() when $default != null:
return $default(_that.status,_that.code,_that.version);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String code,  AppVersionModel version)  $default,) {final _that = this;
switch (_that) {
case _AppVersionResponse():
return $default(_that.status,_that.code,_that.version);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String code,  AppVersionModel version)?  $default,) {final _that = this;
switch (_that) {
case _AppVersionResponse() when $default != null:
return $default(_that.status,_that.code,_that.version);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppVersionResponse extends AppVersionResponse {
  const _AppVersionResponse({required this.status, required this.code, required this.version}): super._();
  factory _AppVersionResponse.fromJson(Map<String, dynamic> json) => _$AppVersionResponseFromJson(json);

@override final  String status;
@override final  String code;
@override final  AppVersionModel version;

/// Create a copy of AppVersionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppVersionResponseCopyWith<_AppVersionResponse> get copyWith => __$AppVersionResponseCopyWithImpl<_AppVersionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppVersionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppVersionResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.code, code) || other.code == code)&&(identical(other.version, version) || other.version == version));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,code,version);

@override
String toString() {
  return 'AppVersionResponse(status: $status, code: $code, version: $version)';
}


}

/// @nodoc
abstract mixin class _$AppVersionResponseCopyWith<$Res> implements $AppVersionResponseCopyWith<$Res> {
  factory _$AppVersionResponseCopyWith(_AppVersionResponse value, $Res Function(_AppVersionResponse) _then) = __$AppVersionResponseCopyWithImpl;
@override @useResult
$Res call({
 String status, String code, AppVersionModel version
});


@override $AppVersionModelCopyWith<$Res> get version;

}
/// @nodoc
class __$AppVersionResponseCopyWithImpl<$Res>
    implements _$AppVersionResponseCopyWith<$Res> {
  __$AppVersionResponseCopyWithImpl(this._self, this._then);

  final _AppVersionResponse _self;
  final $Res Function(_AppVersionResponse) _then;

/// Create a copy of AppVersionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? code = null,Object? version = null,}) {
  return _then(_AppVersionResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as AppVersionModel,
  ));
}

/// Create a copy of AppVersionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppVersionModelCopyWith<$Res> get version {
  
  return $AppVersionModelCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}
}

// dart format on
