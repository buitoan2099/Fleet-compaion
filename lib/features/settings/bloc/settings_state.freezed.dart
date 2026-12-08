// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsState {

/// Nguồn xe đang kết nối / đang nối; `null` = chưa kết nối.
 VehicleSourceType? get vehicleSource;/// `null` → máy không có sinh trắc học → ẩn công tắc.
 BiometricKind? get biometricKind; bool get biometricEnabled;/// Đang hiện hộp thoại quét → khoá công tắc.
 bool get busy;/// Lỗi lần bật gần nhất → toast.
 Failure? get failure;
/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsStateCopyWith<SettingsState> get copyWith => _$SettingsStateCopyWithImpl<SettingsState>(this as SettingsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SettingsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsState&&(identical(other.vehicleSource, _this.vehicleSource) || other.vehicleSource == _this.vehicleSource)&&(identical(other.biometricKind, _this.biometricKind) || other.biometricKind == _this.biometricKind)&&(identical(other.biometricEnabled, _this.biometricEnabled) || other.biometricEnabled == _this.biometricEnabled)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as SettingsState;
  return Object.hash(runtimeType,_this.vehicleSource,_this.biometricKind,_this.biometricEnabled,_this.busy,_this.failure);
}

@override
String toString() {
  final _this = this as SettingsState;
  return 'SettingsState(vehicleSource: ${_this.vehicleSource}, biometricKind: ${_this.biometricKind}, biometricEnabled: ${_this.biometricEnabled}, busy: ${_this.busy}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $SettingsStateCopyWith<$Res>  {
  factory $SettingsStateCopyWith(SettingsState value, $Res Function(SettingsState) _then) = _$SettingsStateCopyWithImpl;
@useResult
$Res call({
 VehicleSourceType? vehicleSource, BiometricKind? biometricKind, bool biometricEnabled, bool busy, Failure? failure
});




}
/// @nodoc
class _$SettingsStateCopyWithImpl<$Res>
    implements $SettingsStateCopyWith<$Res> {
  _$SettingsStateCopyWithImpl(this._self, this._then);

  final SettingsState _self;
  final $Res Function(SettingsState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vehicleSource = freezed,Object? biometricKind = freezed,Object? biometricEnabled = null,Object? busy = null,Object? failure = freezed,}) {
  return _then(SettingsState(
vehicleSource: freezed == vehicleSource ? _self.vehicleSource : vehicleSource // ignore: cast_nullable_to_non_nullable
as VehicleSourceType?,biometricKind: freezed == biometricKind ? _self.biometricKind : biometricKind // ignore: cast_nullable_to_non_nullable
as BiometricKind?,biometricEnabled: null == biometricEnabled ? _self.biometricEnabled : biometricEnabled // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [SettingsState].
extension SettingsStatePatterns on SettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsState value)  $default,){
final _that = this;
switch (_that) {
case _SettingsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VehicleSourceType? vehicleSource,  BiometricKind? biometricKind,  bool biometricEnabled,  bool busy,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
return $default(_that.vehicleSource,_that.biometricKind,_that.biometricEnabled,_that.busy,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VehicleSourceType? vehicleSource,  BiometricKind? biometricKind,  bool biometricEnabled,  bool busy,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _SettingsState():
return $default(_that.vehicleSource,_that.biometricKind,_that.biometricEnabled,_that.busy,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VehicleSourceType? vehicleSource,  BiometricKind? biometricKind,  bool biometricEnabled,  bool busy,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _SettingsState() when $default != null:
return $default(_that.vehicleSource,_that.biometricKind,_that.biometricEnabled,_that.busy,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _SettingsState implements SettingsState {
  const _SettingsState({this.vehicleSource, this.biometricKind, this.biometricEnabled = false, this.busy = false, this.failure});
  

/// Nguồn xe đang kết nối / đang nối; `null` = chưa kết nối.
@override final  VehicleSourceType? vehicleSource;
/// `null` → máy không có sinh trắc học → ẩn công tắc.
@override final  BiometricKind? biometricKind;
@override@JsonKey() final  bool biometricEnabled;
/// Đang hiện hộp thoại quét → khoá công tắc.
@override@JsonKey() final  bool busy;
/// Lỗi lần bật gần nhất → toast.
@override final  Failure? failure;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsStateCopyWith<_SettingsState> get copyWith => __$SettingsStateCopyWithImpl<_SettingsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsState&&(identical(other.vehicleSource, vehicleSource) || other.vehicleSource == vehicleSource)&&(identical(other.biometricKind, biometricKind) || other.biometricKind == biometricKind)&&(identical(other.biometricEnabled, biometricEnabled) || other.biometricEnabled == biometricEnabled)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vehicleSource,biometricKind,biometricEnabled,busy,failure);
}

@override
String toString() {
    return 'SettingsState(vehicleSource: $vehicleSource, biometricKind: $biometricKind, biometricEnabled: $biometricEnabled, busy: $busy, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$SettingsStateCopyWith<$Res> implements $SettingsStateCopyWith<$Res> {
  factory _$SettingsStateCopyWith(_SettingsState value, $Res Function(_SettingsState) _then) = __$SettingsStateCopyWithImpl;
@override @useResult
$Res call({
 VehicleSourceType? vehicleSource, BiometricKind? biometricKind, bool biometricEnabled, bool busy, Failure? failure
});




}
/// @nodoc
class __$SettingsStateCopyWithImpl<$Res>
    implements _$SettingsStateCopyWith<$Res> {
  __$SettingsStateCopyWithImpl(this._self, this._then);

  final _SettingsState _self;
  final $Res Function(_SettingsState) _then;

/// Create a copy of SettingsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vehicleSource = freezed,Object? biometricKind = freezed,Object? biometricEnabled = null,Object? busy = null,Object? failure = freezed,}) {
  return _then(_SettingsState(
vehicleSource: freezed == vehicleSource ? _self.vehicleSource : vehicleSource // ignore: cast_nullable_to_non_nullable
as VehicleSourceType?,biometricKind: freezed == biometricKind ? _self.biometricKind : biometricKind // ignore: cast_nullable_to_non_nullable
as BiometricKind?,biometricEnabled: null == biometricEnabled ? _self.biometricEnabled : biometricEnabled // ignore: cast_nullable_to_non_nullable
as bool,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
