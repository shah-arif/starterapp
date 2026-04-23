// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'splash_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SplashState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState()';
}


}

/// @nodoc
class $SplashStateCopyWith<$Res>  {
$SplashStateCopyWith(SplashState _, $Res Function(SplashState) __);
}


/// Adds pattern-matching-related methods to [SplashState].
extension SplashStatePatterns on SplashState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SplashStateLoading value)?  loading,TResult Function( SplashStateReady value)?  ready,TResult Function( SplashStateUpdateAvailable value)?  updateAvailable,TResult Function( SplashStateMaintenance value)?  maintenance,TResult Function( SplashStateTerminated value)?  terminated,TResult Function( SplashStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SplashStateLoading() when loading != null:
return loading(_that);case SplashStateReady() when ready != null:
return ready(_that);case SplashStateUpdateAvailable() when updateAvailable != null:
return updateAvailable(_that);case SplashStateMaintenance() when maintenance != null:
return maintenance(_that);case SplashStateTerminated() when terminated != null:
return terminated(_that);case SplashStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SplashStateLoading value)  loading,required TResult Function( SplashStateReady value)  ready,required TResult Function( SplashStateUpdateAvailable value)  updateAvailable,required TResult Function( SplashStateMaintenance value)  maintenance,required TResult Function( SplashStateTerminated value)  terminated,required TResult Function( SplashStateError value)  error,}){
final _that = this;
switch (_that) {
case SplashStateLoading():
return loading(_that);case SplashStateReady():
return ready(_that);case SplashStateUpdateAvailable():
return updateAvailable(_that);case SplashStateMaintenance():
return maintenance(_that);case SplashStateTerminated():
return terminated(_that);case SplashStateError():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SplashStateLoading value)?  loading,TResult? Function( SplashStateReady value)?  ready,TResult? Function( SplashStateUpdateAvailable value)?  updateAvailable,TResult? Function( SplashStateMaintenance value)?  maintenance,TResult? Function( SplashStateTerminated value)?  terminated,TResult? Function( SplashStateError value)?  error,}){
final _that = this;
switch (_that) {
case SplashStateLoading() when loading != null:
return loading(_that);case SplashStateReady() when ready != null:
return ready(_that);case SplashStateUpdateAvailable() when updateAvailable != null:
return updateAvailable(_that);case SplashStateMaintenance() when maintenance != null:
return maintenance(_that);case SplashStateTerminated() when terminated != null:
return terminated(_that);case SplashStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function()?  ready,TResult Function( PlatformVersionEntity version,  bool forceUpdate)?  updateAvailable,TResult Function( String notice)?  maintenance,TResult Function( String notice)?  terminated,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SplashStateLoading() when loading != null:
return loading();case SplashStateReady() when ready != null:
return ready();case SplashStateUpdateAvailable() when updateAvailable != null:
return updateAvailable(_that.version,_that.forceUpdate);case SplashStateMaintenance() when maintenance != null:
return maintenance(_that.notice);case SplashStateTerminated() when terminated != null:
return terminated(_that.notice);case SplashStateError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function()  ready,required TResult Function( PlatformVersionEntity version,  bool forceUpdate)  updateAvailable,required TResult Function( String notice)  maintenance,required TResult Function( String notice)  terminated,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case SplashStateLoading():
return loading();case SplashStateReady():
return ready();case SplashStateUpdateAvailable():
return updateAvailable(_that.version,_that.forceUpdate);case SplashStateMaintenance():
return maintenance(_that.notice);case SplashStateTerminated():
return terminated(_that.notice);case SplashStateError():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function()?  ready,TResult? Function( PlatformVersionEntity version,  bool forceUpdate)?  updateAvailable,TResult? Function( String notice)?  maintenance,TResult? Function( String notice)?  terminated,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case SplashStateLoading() when loading != null:
return loading();case SplashStateReady() when ready != null:
return ready();case SplashStateUpdateAvailable() when updateAvailable != null:
return updateAvailable(_that.version,_that.forceUpdate);case SplashStateMaintenance() when maintenance != null:
return maintenance(_that.notice);case SplashStateTerminated() when terminated != null:
return terminated(_that.notice);case SplashStateError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class SplashStateLoading implements SplashState {
  const SplashStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.loading()';
}


}




/// @nodoc


class SplashStateReady implements SplashState {
  const SplashStateReady();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashStateReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SplashState.ready()';
}


}




/// @nodoc


class SplashStateUpdateAvailable implements SplashState {
  const SplashStateUpdateAvailable({required this.version, required this.forceUpdate});
  

 final  PlatformVersionEntity version;
 final  bool forceUpdate;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashStateUpdateAvailableCopyWith<SplashStateUpdateAvailable> get copyWith => _$SplashStateUpdateAvailableCopyWithImpl<SplashStateUpdateAvailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashStateUpdateAvailable&&(identical(other.version, version) || other.version == version)&&(identical(other.forceUpdate, forceUpdate) || other.forceUpdate == forceUpdate));
}


@override
int get hashCode => Object.hash(runtimeType,version,forceUpdate);

@override
String toString() {
  return 'SplashState.updateAvailable(version: $version, forceUpdate: $forceUpdate)';
}


}

/// @nodoc
abstract mixin class $SplashStateUpdateAvailableCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashStateUpdateAvailableCopyWith(SplashStateUpdateAvailable value, $Res Function(SplashStateUpdateAvailable) _then) = _$SplashStateUpdateAvailableCopyWithImpl;
@useResult
$Res call({
 PlatformVersionEntity version, bool forceUpdate
});


$PlatformVersionEntityCopyWith<$Res> get version;

}
/// @nodoc
class _$SplashStateUpdateAvailableCopyWithImpl<$Res>
    implements $SplashStateUpdateAvailableCopyWith<$Res> {
  _$SplashStateUpdateAvailableCopyWithImpl(this._self, this._then);

  final SplashStateUpdateAvailable _self;
  final $Res Function(SplashStateUpdateAvailable) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? version = null,Object? forceUpdate = null,}) {
  return _then(SplashStateUpdateAvailable(
version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as PlatformVersionEntity,forceUpdate: null == forceUpdate ? _self.forceUpdate : forceUpdate // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlatformVersionEntityCopyWith<$Res> get version {
  
  return $PlatformVersionEntityCopyWith<$Res>(_self.version, (value) {
    return _then(_self.copyWith(version: value));
  });
}
}

/// @nodoc


class SplashStateMaintenance implements SplashState {
  const SplashStateMaintenance({required this.notice});
  

 final  String notice;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashStateMaintenanceCopyWith<SplashStateMaintenance> get copyWith => _$SplashStateMaintenanceCopyWithImpl<SplashStateMaintenance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashStateMaintenance&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,notice);

@override
String toString() {
  return 'SplashState.maintenance(notice: $notice)';
}


}

/// @nodoc
abstract mixin class $SplashStateMaintenanceCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashStateMaintenanceCopyWith(SplashStateMaintenance value, $Res Function(SplashStateMaintenance) _then) = _$SplashStateMaintenanceCopyWithImpl;
@useResult
$Res call({
 String notice
});




}
/// @nodoc
class _$SplashStateMaintenanceCopyWithImpl<$Res>
    implements $SplashStateMaintenanceCopyWith<$Res> {
  _$SplashStateMaintenanceCopyWithImpl(this._self, this._then);

  final SplashStateMaintenance _self;
  final $Res Function(SplashStateMaintenance) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notice = null,}) {
  return _then(SplashStateMaintenance(
notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SplashStateTerminated implements SplashState {
  const SplashStateTerminated({required this.notice});
  

 final  String notice;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashStateTerminatedCopyWith<SplashStateTerminated> get copyWith => _$SplashStateTerminatedCopyWithImpl<SplashStateTerminated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashStateTerminated&&(identical(other.notice, notice) || other.notice == notice));
}


@override
int get hashCode => Object.hash(runtimeType,notice);

@override
String toString() {
  return 'SplashState.terminated(notice: $notice)';
}


}

/// @nodoc
abstract mixin class $SplashStateTerminatedCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashStateTerminatedCopyWith(SplashStateTerminated value, $Res Function(SplashStateTerminated) _then) = _$SplashStateTerminatedCopyWithImpl;
@useResult
$Res call({
 String notice
});




}
/// @nodoc
class _$SplashStateTerminatedCopyWithImpl<$Res>
    implements $SplashStateTerminatedCopyWith<$Res> {
  _$SplashStateTerminatedCopyWithImpl(this._self, this._then);

  final SplashStateTerminated _self;
  final $Res Function(SplashStateTerminated) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? notice = null,}) {
  return _then(SplashStateTerminated(
notice: null == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SplashStateError implements SplashState {
  const SplashStateError({required this.message});
  

 final  String message;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SplashStateErrorCopyWith<SplashStateError> get copyWith => _$SplashStateErrorCopyWithImpl<SplashStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SplashStateError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'SplashState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $SplashStateErrorCopyWith<$Res> implements $SplashStateCopyWith<$Res> {
  factory $SplashStateErrorCopyWith(SplashStateError value, $Res Function(SplashStateError) _then) = _$SplashStateErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$SplashStateErrorCopyWithImpl<$Res>
    implements $SplashStateErrorCopyWith<$Res> {
  _$SplashStateErrorCopyWithImpl(this._self, this._then);

  final SplashStateError _self;
  final $Res Function(SplashStateError) _then;

/// Create a copy of SplashState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(SplashStateError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
