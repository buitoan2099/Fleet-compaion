// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_permission.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationPermission {

 LocationAccess get access;/// false: Android chỉ cấp vị trí gần đúng, iOS tắt "Vị trí chính xác".
 bool get precise;/// GPS / dịch vụ vị trí của máy đang bật.
 bool get serviceEnabled;
/// Create a copy of LocationPermission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationPermissionCopyWith<LocationPermission> get copyWith => _$LocationPermissionCopyWithImpl<LocationPermission>(this as LocationPermission, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocationPermission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPermission&&(identical(other.access, _this.access) || other.access == _this.access)&&(identical(other.precise, _this.precise) || other.precise == _this.precise)&&(identical(other.serviceEnabled, _this.serviceEnabled) || other.serviceEnabled == _this.serviceEnabled));
}


@override
int get hashCode {
  final _this = this as LocationPermission;
  return Object.hash(runtimeType,_this.access,_this.precise,_this.serviceEnabled);
}

@override
String toString() {
  final _this = this as LocationPermission;
  return 'LocationPermission(access: ${_this.access}, precise: ${_this.precise}, serviceEnabled: ${_this.serviceEnabled})';
}


}

/// @nodoc
abstract mixin class $LocationPermissionCopyWith<$Res>  {
  factory $LocationPermissionCopyWith(LocationPermission value, $Res Function(LocationPermission) _then) = _$LocationPermissionCopyWithImpl;
@useResult
$Res call({
 LocationAccess access, bool precise, bool serviceEnabled
});




}
/// @nodoc
class _$LocationPermissionCopyWithImpl<$Res>
    implements $LocationPermissionCopyWith<$Res> {
  _$LocationPermissionCopyWithImpl(this._self, this._then);

  final LocationPermission _self;
  final $Res Function(LocationPermission) _then;

/// Create a copy of LocationPermission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? access = null,Object? precise = null,Object? serviceEnabled = null,}) {
  return _then(LocationPermission(
access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as LocationAccess,precise: null == precise ? _self.precise : precise // ignore: cast_nullable_to_non_nullable
as bool,serviceEnabled: null == serviceEnabled ? _self.serviceEnabled : serviceEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LocationPermission].
extension LocationPermissionPatterns on LocationPermission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationPermission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationPermission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationPermission value)  $default,){
final _that = this;
switch (_that) {
case _LocationPermission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationPermission value)?  $default,){
final _that = this;
switch (_that) {
case _LocationPermission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocationAccess access,  bool precise,  bool serviceEnabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationPermission() when $default != null:
return $default(_that.access,_that.precise,_that.serviceEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocationAccess access,  bool precise,  bool serviceEnabled)  $default,) {final _that = this;
switch (_that) {
case _LocationPermission():
return $default(_that.access,_that.precise,_that.serviceEnabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocationAccess access,  bool precise,  bool serviceEnabled)?  $default,) {final _that = this;
switch (_that) {
case _LocationPermission() when $default != null:
return $default(_that.access,_that.precise,_that.serviceEnabled);case _:
  return null;

}
}

}

/// @nodoc


class _LocationPermission extends LocationPermission {
  const _LocationPermission({required this.access, required this.precise, required this.serviceEnabled}): super._();
  

@override final  LocationAccess access;
/// false: Android chỉ cấp vị trí gần đúng, iOS tắt "Vị trí chính xác".
@override final  bool precise;
/// GPS / dịch vụ vị trí của máy đang bật.
@override final  bool serviceEnabled;

/// Create a copy of LocationPermission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationPermissionCopyWith<_LocationPermission> get copyWith => __$LocationPermissionCopyWithImpl<_LocationPermission>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationPermission&&(identical(other.access, access) || other.access == access)&&(identical(other.precise, precise) || other.precise == precise)&&(identical(other.serviceEnabled, serviceEnabled) || other.serviceEnabled == serviceEnabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,access,precise,serviceEnabled);
}

@override
String toString() {
    return 'LocationPermission(access: $access, precise: $precise, serviceEnabled: $serviceEnabled)';
}


}

/// @nodoc
abstract mixin class _$LocationPermissionCopyWith<$Res> implements $LocationPermissionCopyWith<$Res> {
  factory _$LocationPermissionCopyWith(_LocationPermission value, $Res Function(_LocationPermission) _then) = __$LocationPermissionCopyWithImpl;
@override @useResult
$Res call({
 LocationAccess access, bool precise, bool serviceEnabled
});




}
/// @nodoc
class __$LocationPermissionCopyWithImpl<$Res>
    implements _$LocationPermissionCopyWith<$Res> {
  __$LocationPermissionCopyWithImpl(this._self, this._then);

  final _LocationPermission _self;
  final $Res Function(_LocationPermission) _then;

/// Create a copy of LocationPermission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? access = null,Object? precise = null,Object? serviceEnabled = null,}) {
  return _then(_LocationPermission(
access: null == access ? _self.access : access // ignore: cast_nullable_to_non_nullable
as LocationAccess,precise: null == precise ? _self.precise : precise // ignore: cast_nullable_to_non_nullable
as bool,serviceEnabled: null == serviceEnabled ? _self.serviceEnabled : serviceEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
