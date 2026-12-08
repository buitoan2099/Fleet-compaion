// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectionScreenState {

/// Lựa chọn trên màn (chỉ đổi được khi chưa kết nối).
 VehicleSourceType get source; DrivingScenario get scenario;/// Trạng thái thật – lấy từ repository, không tự đặt.
 VehicleConnection get connection;
/// Create a copy of ConnectionScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionScreenStateCopyWith<ConnectionScreenState> get copyWith => _$ConnectionScreenStateCopyWithImpl<ConnectionScreenState>(this as ConnectionScreenState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConnectionScreenState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionScreenState&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.scenario, _this.scenario) || other.scenario == _this.scenario)&&(identical(other.connection, _this.connection) || other.connection == _this.connection));
}


@override
int get hashCode {
  final _this = this as ConnectionScreenState;
  return Object.hash(runtimeType,_this.source,_this.scenario,_this.connection);
}

@override
String toString() {
  final _this = this as ConnectionScreenState;
  return 'ConnectionScreenState(source: ${_this.source}, scenario: ${_this.scenario}, connection: ${_this.connection})';
}


}

/// @nodoc
abstract mixin class $ConnectionScreenStateCopyWith<$Res>  {
  factory $ConnectionScreenStateCopyWith(ConnectionScreenState value, $Res Function(ConnectionScreenState) _then) = _$ConnectionScreenStateCopyWithImpl;
@useResult
$Res call({
 VehicleSourceType source, DrivingScenario scenario, VehicleConnection connection
});


$VehicleConnectionCopyWith<$Res> get connection;

}
/// @nodoc
class _$ConnectionScreenStateCopyWithImpl<$Res>
    implements $ConnectionScreenStateCopyWith<$Res> {
  _$ConnectionScreenStateCopyWithImpl(this._self, this._then);

  final ConnectionScreenState _self;
  final $Res Function(ConnectionScreenState) _then;

/// Create a copy of ConnectionScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? scenario = null,Object? connection = null,}) {
  return _then(ConnectionScreenState(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VehicleSourceType,scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as VehicleConnection,
  ));
}
/// Create a copy of ConnectionScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleConnectionCopyWith<$Res> get connection {
  
  return $VehicleConnectionCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConnectionScreenState].
extension ConnectionScreenStatePatterns on ConnectionScreenState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectionScreenState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectionScreenState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectionScreenState value)  $default,){
final _that = this;
switch (_that) {
case _ConnectionScreenState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectionScreenState value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectionScreenState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VehicleSourceType source,  DrivingScenario scenario,  VehicleConnection connection)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectionScreenState() when $default != null:
return $default(_that.source,_that.scenario,_that.connection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VehicleSourceType source,  DrivingScenario scenario,  VehicleConnection connection)  $default,) {final _that = this;
switch (_that) {
case _ConnectionScreenState():
return $default(_that.source,_that.scenario,_that.connection);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VehicleSourceType source,  DrivingScenario scenario,  VehicleConnection connection)?  $default,) {final _that = this;
switch (_that) {
case _ConnectionScreenState() when $default != null:
return $default(_that.source,_that.scenario,_that.connection);case _:
  return null;

}
}

}

/// @nodoc


class _ConnectionScreenState implements ConnectionScreenState {
  const _ConnectionScreenState({this.source = VehicleSourceType.simulator, this.scenario = DrivingScenario.city, this.connection = const VehicleConnection.disconnected()});
  

/// Lựa chọn trên màn (chỉ đổi được khi chưa kết nối).
@override@JsonKey() final  VehicleSourceType source;
@override@JsonKey() final  DrivingScenario scenario;
/// Trạng thái thật – lấy từ repository, không tự đặt.
@override@JsonKey() final  VehicleConnection connection;

/// Create a copy of ConnectionScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectionScreenStateCopyWith<_ConnectionScreenState> get copyWith => __$ConnectionScreenStateCopyWithImpl<_ConnectionScreenState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectionScreenState&&(identical(other.source, source) || other.source == source)&&(identical(other.scenario, scenario) || other.scenario == scenario)&&(identical(other.connection, connection) || other.connection == connection));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,scenario,connection);
}

@override
String toString() {
    return 'ConnectionScreenState(source: $source, scenario: $scenario, connection: $connection)';
}


}

/// @nodoc
abstract mixin class _$ConnectionScreenStateCopyWith<$Res> implements $ConnectionScreenStateCopyWith<$Res> {
  factory _$ConnectionScreenStateCopyWith(_ConnectionScreenState value, $Res Function(_ConnectionScreenState) _then) = __$ConnectionScreenStateCopyWithImpl;
@override @useResult
$Res call({
 VehicleSourceType source, DrivingScenario scenario, VehicleConnection connection
});


@override $VehicleConnectionCopyWith<$Res> get connection;

}
/// @nodoc
class __$ConnectionScreenStateCopyWithImpl<$Res>
    implements _$ConnectionScreenStateCopyWith<$Res> {
  __$ConnectionScreenStateCopyWithImpl(this._self, this._then);

  final _ConnectionScreenState _self;
  final $Res Function(_ConnectionScreenState) _then;

/// Create a copy of ConnectionScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? scenario = null,Object? connection = null,}) {
  return _then(_ConnectionScreenState(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VehicleSourceType,scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as VehicleConnection,
  ));
}

/// Create a copy of ConnectionScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleConnectionCopyWith<$Res> get connection {
  
  return $VehicleConnectionCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}

// dart format on
