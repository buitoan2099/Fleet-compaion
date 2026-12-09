// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_permission_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationPermissionState {

/// `null` = chưa đọc xong lần đầu.
 LocationPermission? get permission;/// Đã xin "Luôn cho phép" một lần (người dùng có thể chọn "Giữ khi dùng app").
 bool get backgroundAsked;/// Có bước 3 (quyền thông báo) không – chỉ Android cần cho ghi chuyến.
 bool get notificationStepEnabled;/// `null` = chưa đọc xong.
 NotificationAccess? get notification;/// Đã hỏi quyền thông báo một lần trên màn này (từ chối → không hỏi lại).
 bool get notificationAsked; Failure? get failure;
/// Create a copy of LocationPermissionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocationPermissionStateCopyWith<LocationPermissionState> get copyWith => _$LocationPermissionStateCopyWithImpl<LocationPermissionState>(this as LocationPermissionState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocationPermissionState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationPermissionState&&(identical(other.permission, _this.permission) || other.permission == _this.permission)&&(identical(other.backgroundAsked, _this.backgroundAsked) || other.backgroundAsked == _this.backgroundAsked)&&(identical(other.notificationStepEnabled, _this.notificationStepEnabled) || other.notificationStepEnabled == _this.notificationStepEnabled)&&(identical(other.notification, _this.notification) || other.notification == _this.notification)&&(identical(other.notificationAsked, _this.notificationAsked) || other.notificationAsked == _this.notificationAsked)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as LocationPermissionState;
  return Object.hash(runtimeType,_this.permission,_this.backgroundAsked,_this.notificationStepEnabled,_this.notification,_this.notificationAsked,_this.failure);
}

@override
String toString() {
  final _this = this as LocationPermissionState;
  return 'LocationPermissionState(permission: ${_this.permission}, backgroundAsked: ${_this.backgroundAsked}, notificationStepEnabled: ${_this.notificationStepEnabled}, notification: ${_this.notification}, notificationAsked: ${_this.notificationAsked}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $LocationPermissionStateCopyWith<$Res>  {
  factory $LocationPermissionStateCopyWith(LocationPermissionState value, $Res Function(LocationPermissionState) _then) = _$LocationPermissionStateCopyWithImpl;
@useResult
$Res call({
 LocationPermission? permission, bool backgroundAsked, bool notificationStepEnabled, NotificationAccess? notification, bool notificationAsked, Failure? failure
});


$LocationPermissionCopyWith<$Res>? get permission;

}
/// @nodoc
class _$LocationPermissionStateCopyWithImpl<$Res>
    implements $LocationPermissionStateCopyWith<$Res> {
  _$LocationPermissionStateCopyWithImpl(this._self, this._then);

  final LocationPermissionState _self;
  final $Res Function(LocationPermissionState) _then;

/// Create a copy of LocationPermissionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? permission = freezed,Object? backgroundAsked = null,Object? notificationStepEnabled = null,Object? notification = freezed,Object? notificationAsked = null,Object? failure = freezed,}) {
  return _then(LocationPermissionState(
permission: freezed == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as LocationPermission?,backgroundAsked: null == backgroundAsked ? _self.backgroundAsked : backgroundAsked // ignore: cast_nullable_to_non_nullable
as bool,notificationStepEnabled: null == notificationStepEnabled ? _self.notificationStepEnabled : notificationStepEnabled // ignore: cast_nullable_to_non_nullable
as bool,notification: freezed == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as NotificationAccess?,notificationAsked: null == notificationAsked ? _self.notificationAsked : notificationAsked // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of LocationPermissionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationPermissionCopyWith<$Res>? get permission {
    if (_self.permission == null) {
    return null;
  }

  return $LocationPermissionCopyWith<$Res>(_self.permission!, (value) {
    return _then(_self.copyWith(permission: value));
  });
}
}


/// Adds pattern-matching-related methods to [LocationPermissionState].
extension LocationPermissionStatePatterns on LocationPermissionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocationPermissionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocationPermissionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocationPermissionState value)  $default,){
final _that = this;
switch (_that) {
case _LocationPermissionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocationPermissionState value)?  $default,){
final _that = this;
switch (_that) {
case _LocationPermissionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocationPermission? permission,  bool backgroundAsked,  bool notificationStepEnabled,  NotificationAccess? notification,  bool notificationAsked,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocationPermissionState() when $default != null:
return $default(_that.permission,_that.backgroundAsked,_that.notificationStepEnabled,_that.notification,_that.notificationAsked,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocationPermission? permission,  bool backgroundAsked,  bool notificationStepEnabled,  NotificationAccess? notification,  bool notificationAsked,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _LocationPermissionState():
return $default(_that.permission,_that.backgroundAsked,_that.notificationStepEnabled,_that.notification,_that.notificationAsked,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocationPermission? permission,  bool backgroundAsked,  bool notificationStepEnabled,  NotificationAccess? notification,  bool notificationAsked,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _LocationPermissionState() when $default != null:
return $default(_that.permission,_that.backgroundAsked,_that.notificationStepEnabled,_that.notification,_that.notificationAsked,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _LocationPermissionState extends LocationPermissionState {
  const _LocationPermissionState({this.permission, this.backgroundAsked = false, this.notificationStepEnabled = true, this.notification, this.notificationAsked = false, this.failure}): super._();
  

/// `null` = chưa đọc xong lần đầu.
@override final  LocationPermission? permission;
/// Đã xin "Luôn cho phép" một lần (người dùng có thể chọn "Giữ khi dùng app").
@override@JsonKey() final  bool backgroundAsked;
/// Có bước 3 (quyền thông báo) không – chỉ Android cần cho ghi chuyến.
@override@JsonKey() final  bool notificationStepEnabled;
/// `null` = chưa đọc xong.
@override final  NotificationAccess? notification;
/// Đã hỏi quyền thông báo một lần trên màn này (từ chối → không hỏi lại).
@override@JsonKey() final  bool notificationAsked;
@override final  Failure? failure;

/// Create a copy of LocationPermissionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationPermissionStateCopyWith<_LocationPermissionState> get copyWith => __$LocationPermissionStateCopyWithImpl<_LocationPermissionState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationPermissionState&&(identical(other.permission, permission) || other.permission == permission)&&(identical(other.backgroundAsked, backgroundAsked) || other.backgroundAsked == backgroundAsked)&&(identical(other.notificationStepEnabled, notificationStepEnabled) || other.notificationStepEnabled == notificationStepEnabled)&&(identical(other.notification, notification) || other.notification == notification)&&(identical(other.notificationAsked, notificationAsked) || other.notificationAsked == notificationAsked)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,permission,backgroundAsked,notificationStepEnabled,notification,notificationAsked,failure);
}

@override
String toString() {
    return 'LocationPermissionState(permission: $permission, backgroundAsked: $backgroundAsked, notificationStepEnabled: $notificationStepEnabled, notification: $notification, notificationAsked: $notificationAsked, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$LocationPermissionStateCopyWith<$Res> implements $LocationPermissionStateCopyWith<$Res> {
  factory _$LocationPermissionStateCopyWith(_LocationPermissionState value, $Res Function(_LocationPermissionState) _then) = __$LocationPermissionStateCopyWithImpl;
@override @useResult
$Res call({
 LocationPermission? permission, bool backgroundAsked, bool notificationStepEnabled, NotificationAccess? notification, bool notificationAsked, Failure? failure
});


@override $LocationPermissionCopyWith<$Res>? get permission;

}
/// @nodoc
class __$LocationPermissionStateCopyWithImpl<$Res>
    implements _$LocationPermissionStateCopyWith<$Res> {
  __$LocationPermissionStateCopyWithImpl(this._self, this._then);

  final _LocationPermissionState _self;
  final $Res Function(_LocationPermissionState) _then;

/// Create a copy of LocationPermissionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? permission = freezed,Object? backgroundAsked = null,Object? notificationStepEnabled = null,Object? notification = freezed,Object? notificationAsked = null,Object? failure = freezed,}) {
  return _then(_LocationPermissionState(
permission: freezed == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as LocationPermission?,backgroundAsked: null == backgroundAsked ? _self.backgroundAsked : backgroundAsked // ignore: cast_nullable_to_non_nullable
as bool,notificationStepEnabled: null == notificationStepEnabled ? _self.notificationStepEnabled : notificationStepEnabled // ignore: cast_nullable_to_non_nullable
as bool,notification: freezed == notification ? _self.notification : notification // ignore: cast_nullable_to_non_nullable
as NotificationAccess?,notificationAsked: null == notificationAsked ? _self.notificationAsked : notificationAsked // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of LocationPermissionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocationPermissionCopyWith<$Res>? get permission {
    if (_self.permission == null) {
    return null;
  }

  return $LocationPermissionCopyWith<$Res>(_self.permission!, (value) {
    return _then(_self.copyWith(permission: value));
  });
}
}

// dart format on
