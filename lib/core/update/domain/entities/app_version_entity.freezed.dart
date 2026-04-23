// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_version_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlatformVersionEntity {

 String get platformName; String get currentVersion; String get minimumVersion; String get releaseNote; String get platformUrl; String get demoOtp; String get demoUserId; bool get forceUpdate; bool get isTerminated; bool get isMaintenance; String get notice; String get note;
/// Create a copy of PlatformVersionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlatformVersionEntityCopyWith<PlatformVersionEntity> get copyWith => _$PlatformVersionEntityCopyWithImpl<PlatformVersionEntity>(this as PlatformVersionEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlatformVersionEntity&&(identical(other.platformName, platformName) || other.platformName == platformName)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion)&&(identical(other.releaseNote, releaseNote) || other.releaseNote == releaseNote)&&(identical(other.platformUrl, platformUrl) || other.platformUrl == platformUrl)&&(identical(other.demoOtp, demoOtp) || other.demoOtp == demoOtp)&&(identical(other.demoUserId, demoUserId) || other.demoUserId == demoUserId)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate)&&(identical(other.isTerminated, isTerminated) || other.isTerminated == isTerminated)&&(identical(other.isMaintenance, isMaintenance) || other.isMaintenance == isMaintenance)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,platformName,currentVersion,minimumVersion,releaseNote,platformUrl,demoOtp,demoUserId,forceUpdate,isTerminated,isMaintenance,notice,note);

@override
String toString() {
  return 'PlatformVersionEntity(platformName: $platformName, currentVersion: $currentVersion, minimumVersion: $minimumVersion, releaseNote: $releaseNote, platformUrl: $platformUrl, demoOtp: $demoOtp, demoUserId: $demoUserId, forceUpdate: $forceUpdate, isTerminated: $isTerminated, isMaintenance: $isMaintenance, notice: $notice, note: $note)';
}


}

/// @nodoc
abstract mixin class $PlatformVersionEntityCopyWith<$Res>  {
  factory $PlatformVersionEntityCopyWith(PlatformVersionEntity value, $Res Function(PlatformVersionEntity) _then) = _$PlatformVersionEntityCopyWithImpl;
@useResult
$Res call({
 String platformName, String currentVersion, String minimumVersion, String releaseNote, String platformUrl, String demoOtp, String demoUserId, bool forceUpdate, bool isTerminated, bool isMaintenance, String notice, String note
});




}
/// @nodoc
class _$PlatformVersionEntityCopyWithImpl<$Res>
    implements $PlatformVersionEntityCopyWith<$Res> {
  _$PlatformVersionEntityCopyWithImpl(this._self, this._then);

  final PlatformVersionEntity _self;
  final $Res Function(PlatformVersionEntity) _then;

/// Create a copy of PlatformVersionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platformName = null,Object? currentVersion = null,Object? minimumVersion = null,Object? releaseNote = null,Object? platformUrl = null,Object? demoOtp = null,Object? demoUserId = null,Object? forceUpdate = null,Object? isTerminated = null,Object? isMaintenance = null,Object? notice = null,Object? note = null,}) {
  return _then(_self.copyWith(
platformName: null == platformName ? _self.platformName : platformName // ignore: cast_nullable_to_non_nullable
as String,currentVersion: null == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,releaseNote: null == releaseNote ? _self.releaseNote : releaseNote // ignore: cast_nullable_to_non_nullable
as String,platformUrl: null == platformUrl ? _self.platformUrl : platformUrl // ignore: cast_nullable_to_non_nullable
as String,demoOtp: null == demoOtp ? _self.demoOtp : demoOtp // ignore: cast_nullable_to_non_nullable
as String,demoUserId: null == demoUserId ? _self.demoUserId : demoUserId // ignore: cast_nullable_to_non_nullable
as String,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as bool,isTerminated: null == isTerminated ? _self.isTerminated : isTerminated // ignore: cast_nullable_to_non_nullable
as bool,isMaintenance: null == isMaintenance ? _self.isMaintenance : isMaintenance // ignore: cast_nullable_to_non_nullable
as bool,notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PlatformVersionEntity].
extension PlatformVersionEntityPatterns on PlatformVersionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlatformVersionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlatformVersionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlatformVersionEntity value)  $default,){
final _that = this;
switch (_that) {
case _PlatformVersionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlatformVersionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PlatformVersionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String platformName,  String currentVersion,  String minimumVersion,  String releaseNote,  String platformUrl,  String demoOtp,  String demoUserId,  bool forceUpdate,  bool isTerminated,  bool isMaintenance,  String notice,  String note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlatformVersionEntity() when $default != null:
return $default(_that.platformName,_that.currentVersion,_that.minimumVersion,_that.releaseNote,_that.platformUrl,_that.demoOtp,_that.demoUserId,_that.forceUpdate,_that.isTerminated,_that.isMaintenance,_that.notice,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String platformName,  String currentVersion,  String minimumVersion,  String releaseNote,  String platformUrl,  String demoOtp,  String demoUserId,  bool forceUpdate,  bool isTerminated,  bool isMaintenance,  String notice,  String note)  $default,) {final _that = this;
switch (_that) {
case _PlatformVersionEntity():
return $default(_that.platformName,_that.currentVersion,_that.minimumVersion,_that.releaseNote,_that.platformUrl,_that.demoOtp,_that.demoUserId,_that.forceUpdate,_that.isTerminated,_that.isMaintenance,_that.notice,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String platformName,  String currentVersion,  String minimumVersion,  String releaseNote,  String platformUrl,  String demoOtp,  String demoUserId,  bool forceUpdate,  bool isTerminated,  bool isMaintenance,  String notice,  String note)?  $default,) {final _that = this;
switch (_that) {
case _PlatformVersionEntity() when $default != null:
return $default(_that.platformName,_that.currentVersion,_that.minimumVersion,_that.releaseNote,_that.platformUrl,_that.demoOtp,_that.demoUserId,_that.forceUpdate,_that.isTerminated,_that.isMaintenance,_that.notice,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _PlatformVersionEntity implements PlatformVersionEntity {
  const _PlatformVersionEntity({required this.platformName, required this.currentVersion, required this.minimumVersion, required this.releaseNote, required this.platformUrl, required this.demoOtp, required this.demoUserId, required this.forceUpdate, required this.isTerminated, required this.isMaintenance, required this.notice, required this.note});
  

@override final  String platformName;
@override final  String currentVersion;
@override final  String minimumVersion;
@override final  String releaseNote;
@override final  String platformUrl;
@override final  String demoOtp;
@override final  String demoUserId;
@override final  bool forceUpdate;
@override final  bool isTerminated;
@override final  bool isMaintenance;
@override final  String notice;
@override final  String note;

/// Create a copy of PlatformVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlatformVersionEntityCopyWith<_PlatformVersionEntity> get copyWith => __$PlatformVersionEntityCopyWithImpl<_PlatformVersionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlatformVersionEntity&&(identical(other.platformName, platformName) || other.platformName == platformName)&&(identical(other.currentVersion, currentVersion) || other.currentVersion == currentVersion)&&(identical(other.minimumVersion, minimumVersion) || other.minimumVersion == minimumVersion)&&(identical(other.releaseNote, releaseNote) || other.releaseNote == releaseNote)&&(identical(other.platformUrl, platformUrl) || other.platformUrl == platformUrl)&&(identical(other.demoOtp, demoOtp) || other.demoOtp == demoOtp)&&(identical(other.demoUserId, demoUserId) || other.demoUserId == demoUserId)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate)&&(identical(other.isTerminated, isTerminated) || other.isTerminated == isTerminated)&&(identical(other.isMaintenance, isMaintenance) || other.isMaintenance == isMaintenance)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,platformName,currentVersion,minimumVersion,releaseNote,platformUrl,demoOtp,demoUserId,forceUpdate,isTerminated,isMaintenance,notice,note);

@override
String toString() {
  return 'PlatformVersionEntity(platformName: $platformName, currentVersion: $currentVersion, minimumVersion: $minimumVersion, releaseNote: $releaseNote, platformUrl: $platformUrl, demoOtp: $demoOtp, demoUserId: $demoUserId, forceUpdate: $forceUpdate, isTerminated: $isTerminated, isMaintenance: $isMaintenance, notice: $notice, note: $note)';
}


}

/// @nodoc
abstract mixin class _$PlatformVersionEntityCopyWith<$Res> implements $PlatformVersionEntityCopyWith<$Res> {
  factory _$PlatformVersionEntityCopyWith(_PlatformVersionEntity value, $Res Function(_PlatformVersionEntity) _then) = __$PlatformVersionEntityCopyWithImpl;
@override @useResult
$Res call({
 String platformName, String currentVersion, String minimumVersion, String releaseNote, String platformUrl, String demoOtp, String demoUserId, bool forceUpdate, bool isTerminated, bool isMaintenance, String notice, String note
});




}
/// @nodoc
class __$PlatformVersionEntityCopyWithImpl<$Res>
    implements _$PlatformVersionEntityCopyWith<$Res> {
  __$PlatformVersionEntityCopyWithImpl(this._self, this._then);

  final _PlatformVersionEntity _self;
  final $Res Function(_PlatformVersionEntity) _then;

/// Create a copy of PlatformVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platformName = null,Object? currentVersion = null,Object? minimumVersion = null,Object? releaseNote = null,Object? platformUrl = null,Object? demoOtp = null,Object? demoUserId = null,Object? forceUpdate = null,Object? isTerminated = null,Object? isMaintenance = null,Object? notice = null,Object? note = null,}) {
  return _then(_PlatformVersionEntity(
platformName: null == platformName ? _self.platformName : platformName // ignore: cast_nullable_to_non_nullable
as String,currentVersion: null == currentVersion ? _self.currentVersion : currentVersion // ignore: cast_nullable_to_non_nullable
as String,minimumVersion: null == minimumVersion ? _self.minimumVersion : minimumVersion // ignore: cast_nullable_to_non_nullable
as String,releaseNote: null == releaseNote ? _self.releaseNote : releaseNote // ignore: cast_nullable_to_non_nullable
as String,platformUrl: null == platformUrl ? _self.platformUrl : platformUrl // ignore: cast_nullable_to_non_nullable
as String,demoOtp: null == demoOtp ? _self.demoOtp : demoOtp // ignore: cast_nullable_to_non_nullable
as String,demoUserId: null == demoUserId ? _self.demoUserId : demoUserId // ignore: cast_nullable_to_non_nullable
as String,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as bool,isTerminated: null == isTerminated ? _self.isTerminated : isTerminated // ignore: cast_nullable_to_non_nullable
as bool,isMaintenance: null == isMaintenance ? _self.isMaintenance : isMaintenance // ignore: cast_nullable_to_non_nullable
as bool,notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AppVersionEntity {

 PlatformVersionEntity get playStore; PlatformVersionEntity get appStore;
/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppVersionEntityCopyWith<AppVersionEntity> get copyWith => _$AppVersionEntityCopyWithImpl<AppVersionEntity>(this as AppVersionEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppVersionEntity&&(identical(other.playStore, playStore) || other.playStore == playStore)&&(identical(other.appStore, appStore) || other.appStore == appStore));
}


@override
int get hashCode => Object.hash(runtimeType,playStore,appStore);

@override
String toString() {
  return 'AppVersionEntity(playStore: $playStore, appStore: $appStore)';
}


}

/// @nodoc
abstract mixin class $AppVersionEntityCopyWith<$Res>  {
  factory $AppVersionEntityCopyWith(AppVersionEntity value, $Res Function(AppVersionEntity) _then) = _$AppVersionEntityCopyWithImpl;
@useResult
$Res call({
 PlatformVersionEntity playStore, PlatformVersionEntity appStore
});


$PlatformVersionEntityCopyWith<$Res> get playStore;$PlatformVersionEntityCopyWith<$Res> get appStore;

}
/// @nodoc
class _$AppVersionEntityCopyWithImpl<$Res>
    implements $AppVersionEntityCopyWith<$Res> {
  _$AppVersionEntityCopyWithImpl(this._self, this._then);

  final AppVersionEntity _self;
  final $Res Function(AppVersionEntity) _then;

/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? playStore = null,Object? appStore = null,}) {
  return _then(_self.copyWith(
playStore: null == playStore ? _self.playStore : playStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionEntity,appStore: null == appStore ? _self.appStore : appStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionEntity,
  ));
}
/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionEntityCopyWith<$Res> get playStore {
  
  return $PlatformVersionEntityCopyWith<$Res>(_self.playStore, (value) {
    return _then(_self.copyWith(playStore: value));
  });
}/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionEntityCopyWith<$Res> get appStore {
  
  return $PlatformVersionEntityCopyWith<$Res>(_self.appStore, (value) {
    return _then(_self.copyWith(appStore: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppVersionEntity].
extension AppVersionEntityPatterns on AppVersionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppVersionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppVersionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppVersionEntity value)  $default,){
final _that = this;
switch (_that) {
case _AppVersionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppVersionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AppVersionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PlatformVersionEntity playStore,  PlatformVersionEntity appStore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppVersionEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PlatformVersionEntity playStore,  PlatformVersionEntity appStore)  $default,) {final _that = this;
switch (_that) {
case _AppVersionEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PlatformVersionEntity playStore,  PlatformVersionEntity appStore)?  $default,) {final _that = this;
switch (_that) {
case _AppVersionEntity() when $default != null:
return $default(_that.playStore,_that.appStore);case _:
  return null;

}
}

}

/// @nodoc


class _AppVersionEntity implements AppVersionEntity {
  const _AppVersionEntity({required this.playStore, required this.appStore});
  

@override final  PlatformVersionEntity playStore;
@override final  PlatformVersionEntity appStore;

/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppVersionEntityCopyWith<_AppVersionEntity> get copyWith => __$AppVersionEntityCopyWithImpl<_AppVersionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppVersionEntity&&(identical(other.playStore, playStore) || other.playStore == playStore)&&(identical(other.appStore, appStore) || other.appStore == appStore));
}


@override
int get hashCode => Object.hash(runtimeType,playStore,appStore);

@override
String toString() {
  return 'AppVersionEntity(playStore: $playStore, appStore: $appStore)';
}


}

/// @nodoc
abstract mixin class _$AppVersionEntityCopyWith<$Res> implements $AppVersionEntityCopyWith<$Res> {
  factory _$AppVersionEntityCopyWith(_AppVersionEntity value, $Res Function(_AppVersionEntity) _then) = __$AppVersionEntityCopyWithImpl;
@override @useResult
$Res call({
 PlatformVersionEntity playStore, PlatformVersionEntity appStore
});


@override $PlatformVersionEntityCopyWith<$Res> get playStore;@override $PlatformVersionEntityCopyWith<$Res> get appStore;

}
/// @nodoc
class __$AppVersionEntityCopyWithImpl<$Res>
    implements _$AppVersionEntityCopyWith<$Res> {
  __$AppVersionEntityCopyWithImpl(this._self, this._then);

  final _AppVersionEntity _self;
  final $Res Function(_AppVersionEntity) _then;

/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? playStore = null,Object? appStore = null,}) {
  return _then(_AppVersionEntity(
playStore: null == playStore ? _self.playStore : playStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionEntity,appStore: null == appStore ? _self.appStore : appStore // ignore: cast_nullable_to_non_nullable
as PlatformVersionEntity,
  ));
}

/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionEntityCopyWith<$Res> get playStore {
  
  return $PlatformVersionEntityCopyWith<$Res>(_self.playStore, (value) {
    return _then(_self.copyWith(playStore: value));
  });
}/// Create a copy of AppVersionEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionEntityCopyWith<$Res> get appStore {
  
  return $PlatformVersionEntityCopyWith<$Res>(_self.appStore, (value) {
    return _then(_self.copyWith(appStore: value));
  });
}
}

// dart format on
