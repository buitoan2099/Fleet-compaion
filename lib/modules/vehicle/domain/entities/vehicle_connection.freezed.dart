// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle_connection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VehicleConnection {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleConnection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VehicleConnection()';
}


}

/// @nodoc
class $VehicleConnectionCopyWith<$Res>  {
$VehicleConnectionCopyWith(VehicleConnection _, $Res Function(VehicleConnection) __);
}


/// Adds pattern-matching-related methods to [VehicleConnection].
extension VehicleConnectionPatterns on VehicleConnection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VehicleDisconnected value)?  disconnected,TResult Function( VehicleConnecting value)?  connecting,TResult Function( VehicleConnected value)?  connected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VehicleDisconnected() when disconnected != null:
return disconnected(_that);case VehicleConnecting() when connecting != null:
return connecting(_that);case VehicleConnected() when connected != null:
return connected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VehicleDisconnected value)  disconnected,required TResult Function( VehicleConnecting value)  connecting,required TResult Function( VehicleConnected value)  connected,}){
final _that = this;
switch (_that) {
case VehicleDisconnected():
return disconnected(_that);case VehicleConnecting():
return connecting(_that);case VehicleConnected():
return connected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VehicleDisconnected value)?  disconnected,TResult? Function( VehicleConnecting value)?  connecting,TResult? Function( VehicleConnected value)?  connected,}){
final _that = this;
switch (_that) {
case VehicleDisconnected() when disconnected != null:
return disconnected(_that);case VehicleConnecting() when connecting != null:
return connecting(_that);case VehicleConnected() when connected != null:
return connected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool lost,  Failure? failure)?  disconnected,TResult Function( VehicleSourceType source,  DrivingScenario scenario)?  connecting,TResult Function( VehicleSourceType source,  DrivingScenario scenario,  VehicleInfo info)?  connected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VehicleDisconnected() when disconnected != null:
return disconnected(_that.lost,_that.failure);case VehicleConnecting() when connecting != null:
return connecting(_that.source,_that.scenario);case VehicleConnected() when connected != null:
return connected(_that.source,_that.scenario,_that.info);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool lost,  Failure? failure)  disconnected,required TResult Function( VehicleSourceType source,  DrivingScenario scenario)  connecting,required TResult Function( VehicleSourceType source,  DrivingScenario scenario,  VehicleInfo info)  connected,}) {final _that = this;
switch (_that) {
case VehicleDisconnected():
return disconnected(_that.lost,_that.failure);case VehicleConnecting():
return connecting(_that.source,_that.scenario);case VehicleConnected():
return connected(_that.source,_that.scenario,_that.info);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool lost,  Failure? failure)?  disconnected,TResult? Function( VehicleSourceType source,  DrivingScenario scenario)?  connecting,TResult? Function( VehicleSourceType source,  DrivingScenario scenario,  VehicleInfo info)?  connected,}) {final _that = this;
switch (_that) {
case VehicleDisconnected() when disconnected != null:
return disconnected(_that.lost,_that.failure);case VehicleConnecting() when connecting != null:
return connecting(_that.source,_that.scenario);case VehicleConnected() when connected != null:
return connected(_that.source,_that.scenario,_that.info);case _:
  return null;

}
}

}

/// @nodoc


class VehicleDisconnected implements VehicleConnection {
  const VehicleDisconnected({this.lost = false, this.failure});
  

@JsonKey() final  bool lost;
 final  Failure? failure;

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleDisconnectedCopyWith<VehicleDisconnected> get copyWith => _$VehicleDisconnectedCopyWithImpl<VehicleDisconnected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleDisconnected&&(identical(other.lost, lost) || other.lost == lost)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lost,failure);
}

@override
String toString() {
    return 'VehicleConnection.disconnected(lost: $lost, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $VehicleDisconnectedCopyWith<$Res> implements $VehicleConnectionCopyWith<$Res> {
  factory $VehicleDisconnectedCopyWith(VehicleDisconnected value, $Res Function(VehicleDisconnected) _then) = _$VehicleDisconnectedCopyWithImpl;
@useResult
$Res call({
 bool lost, Failure? failure
});




}
/// @nodoc
class _$VehicleDisconnectedCopyWithImpl<$Res>
    implements $VehicleDisconnectedCopyWith<$Res> {
  _$VehicleDisconnectedCopyWithImpl(this._self, this._then);

  final VehicleDisconnected _self;
  final $Res Function(VehicleDisconnected) _then;

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lost = null,Object? failure = freezed,}) {
  return _then(VehicleDisconnected(
lost: null == lost ? _self.lost : lost // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc


class VehicleConnecting implements VehicleConnection {
  const VehicleConnecting({required this.source, required this.scenario});
  

 final  VehicleSourceType source;
 final  DrivingScenario scenario;

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleConnectingCopyWith<VehicleConnecting> get copyWith => _$VehicleConnectingCopyWithImpl<VehicleConnecting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleConnecting&&(identical(other.source, source) || other.source == source)&&(identical(other.scenario, scenario) || other.scenario == scenario));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,scenario);
}

@override
String toString() {
    return 'VehicleConnection.connecting(source: $source, scenario: $scenario)';
}


}

/// @nodoc
abstract mixin class $VehicleConnectingCopyWith<$Res> implements $VehicleConnectionCopyWith<$Res> {
  factory $VehicleConnectingCopyWith(VehicleConnecting value, $Res Function(VehicleConnecting) _then) = _$VehicleConnectingCopyWithImpl;
@useResult
$Res call({
 VehicleSourceType source, DrivingScenario scenario
});




}
/// @nodoc
class _$VehicleConnectingCopyWithImpl<$Res>
    implements $VehicleConnectingCopyWith<$Res> {
  _$VehicleConnectingCopyWithImpl(this._self, this._then);

  final VehicleConnecting _self;
  final $Res Function(VehicleConnecting) _then;

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? scenario = null,}) {
  return _then(VehicleConnecting(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VehicleSourceType,scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,
  ));
}


}

/// @nodoc


class VehicleConnected implements VehicleConnection {
  const VehicleConnected({required this.source, required this.scenario, required this.info});
  

 final  VehicleSourceType source;
 final  DrivingScenario scenario;
 final  VehicleInfo info;

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleConnectedCopyWith<VehicleConnected> get copyWith => _$VehicleConnectedCopyWithImpl<VehicleConnected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleConnected&&(identical(other.source, source) || other.source == source)&&(identical(other.scenario, scenario) || other.scenario == scenario)&&(identical(other.info, info) || other.info == info));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,scenario,info);
}

@override
String toString() {
    return 'VehicleConnection.connected(source: $source, scenario: $scenario, info: $info)';
}


}

/// @nodoc
abstract mixin class $VehicleConnectedCopyWith<$Res> implements $VehicleConnectionCopyWith<$Res> {
  factory $VehicleConnectedCopyWith(VehicleConnected value, $Res Function(VehicleConnected) _then) = _$VehicleConnectedCopyWithImpl;
@useResult
$Res call({
 VehicleSourceType source, DrivingScenario scenario, VehicleInfo info
});


$VehicleInfoCopyWith<$Res> get info;

}
/// @nodoc
class _$VehicleConnectedCopyWithImpl<$Res>
    implements $VehicleConnectedCopyWith<$Res> {
  _$VehicleConnectedCopyWithImpl(this._self, this._then);

  final VehicleConnected _self;
  final $Res Function(VehicleConnected) _then;

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? scenario = null,Object? info = null,}) {
  return _then(VehicleConnected(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as VehicleSourceType,scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as VehicleInfo,
  ));
}

/// Create a copy of VehicleConnection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleInfoCopyWith<$Res> get info {
  
  return $VehicleInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}
}

// dart format on
