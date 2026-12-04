// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardState {

 DrivingScenario get scenario;
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateCopyWith<DashboardState> get copyWith => _$DashboardStateCopyWithImpl<DashboardState>(this as DashboardState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DashboardState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&(identical(other.scenario, _this.scenario) || other.scenario == _this.scenario));
}


@override
int get hashCode {
  final _this = this as DashboardState;
  return Object.hash(runtimeType,_this.scenario);
}

@override
String toString() {
  final _this = this as DashboardState;
  return 'DashboardState(scenario: ${_this.scenario})';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 DrivingScenario scenario
});




}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scenario = null,}) {
  return _then(_self.copyWith(
scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,
  ));
}

}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DashboardDisconnected value)?  disconnected,TResult Function( DashboardConnecting value)?  connecting,TResult Function( DashboardConnected value)?  connected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DashboardDisconnected() when disconnected != null:
return disconnected(_that);case DashboardConnecting() when connecting != null:
return connecting(_that);case DashboardConnected() when connected != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DashboardDisconnected value)  disconnected,required TResult Function( DashboardConnecting value)  connecting,required TResult Function( DashboardConnected value)  connected,}){
final _that = this;
switch (_that) {
case DashboardDisconnected():
return disconnected(_that);case DashboardConnecting():
return connecting(_that);case DashboardConnected():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DashboardDisconnected value)?  disconnected,TResult? Function( DashboardConnecting value)?  connecting,TResult? Function( DashboardConnected value)?  connected,}){
final _that = this;
switch (_that) {
case DashboardDisconnected() when disconnected != null:
return disconnected(_that);case DashboardConnecting() when connecting != null:
return connecting(_that);case DashboardConnected() when connected != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DrivingScenario scenario,  Failure? failure)?  disconnected,TResult Function( DrivingScenario scenario)?  connecting,TResult Function( DrivingScenario scenario,  VehicleInfo info,  Telemetry? telemetry,  Failure? readFailure)?  connected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DashboardDisconnected() when disconnected != null:
return disconnected(_that.scenario,_that.failure);case DashboardConnecting() when connecting != null:
return connecting(_that.scenario);case DashboardConnected() when connected != null:
return connected(_that.scenario,_that.info,_that.telemetry,_that.readFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DrivingScenario scenario,  Failure? failure)  disconnected,required TResult Function( DrivingScenario scenario)  connecting,required TResult Function( DrivingScenario scenario,  VehicleInfo info,  Telemetry? telemetry,  Failure? readFailure)  connected,}) {final _that = this;
switch (_that) {
case DashboardDisconnected():
return disconnected(_that.scenario,_that.failure);case DashboardConnecting():
return connecting(_that.scenario);case DashboardConnected():
return connected(_that.scenario,_that.info,_that.telemetry,_that.readFailure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DrivingScenario scenario,  Failure? failure)?  disconnected,TResult? Function( DrivingScenario scenario)?  connecting,TResult? Function( DrivingScenario scenario,  VehicleInfo info,  Telemetry? telemetry,  Failure? readFailure)?  connected,}) {final _that = this;
switch (_that) {
case DashboardDisconnected() when disconnected != null:
return disconnected(_that.scenario,_that.failure);case DashboardConnecting() when connecting != null:
return connecting(_that.scenario);case DashboardConnected() when connected != null:
return connected(_that.scenario,_that.info,_that.telemetry,_that.readFailure);case _:
  return null;

}
}

}

/// @nodoc


class DashboardDisconnected implements DashboardState {
  const DashboardDisconnected({required this.scenario, this.failure});
  

@override final  DrivingScenario scenario;
 final  Failure? failure;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardDisconnectedCopyWith<DashboardDisconnected> get copyWith => _$DashboardDisconnectedCopyWithImpl<DashboardDisconnected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardDisconnected&&(identical(other.scenario, scenario) || other.scenario == scenario)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scenario,failure);
}

@override
String toString() {
    return 'DashboardState.disconnected(scenario: $scenario, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $DashboardDisconnectedCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $DashboardDisconnectedCopyWith(DashboardDisconnected value, $Res Function(DashboardDisconnected) _then) = _$DashboardDisconnectedCopyWithImpl;
@override @useResult
$Res call({
 DrivingScenario scenario, Failure? failure
});




}
/// @nodoc
class _$DashboardDisconnectedCopyWithImpl<$Res>
    implements $DashboardDisconnectedCopyWith<$Res> {
  _$DashboardDisconnectedCopyWithImpl(this._self, this._then);

  final DashboardDisconnected _self;
  final $Res Function(DashboardDisconnected) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenario = null,Object? failure = freezed,}) {
  return _then(DashboardDisconnected(
scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc


class DashboardConnecting implements DashboardState {
  const DashboardConnecting({required this.scenario});
  

@override final  DrivingScenario scenario;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardConnectingCopyWith<DashboardConnecting> get copyWith => _$DashboardConnectingCopyWithImpl<DashboardConnecting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardConnecting&&(identical(other.scenario, scenario) || other.scenario == scenario));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scenario);
}

@override
String toString() {
    return 'DashboardState.connecting(scenario: $scenario)';
}


}

/// @nodoc
abstract mixin class $DashboardConnectingCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $DashboardConnectingCopyWith(DashboardConnecting value, $Res Function(DashboardConnecting) _then) = _$DashboardConnectingCopyWithImpl;
@override @useResult
$Res call({
 DrivingScenario scenario
});




}
/// @nodoc
class _$DashboardConnectingCopyWithImpl<$Res>
    implements $DashboardConnectingCopyWith<$Res> {
  _$DashboardConnectingCopyWithImpl(this._self, this._then);

  final DashboardConnecting _self;
  final $Res Function(DashboardConnecting) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenario = null,}) {
  return _then(DashboardConnecting(
scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,
  ));
}


}

/// @nodoc


class DashboardConnected implements DashboardState {
  const DashboardConnected({required this.scenario, required this.info, this.telemetry, this.readFailure});
  

@override final  DrivingScenario scenario;
 final  VehicleInfo info;
 final  Telemetry? telemetry;
 final  Failure? readFailure;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardConnectedCopyWith<DashboardConnected> get copyWith => _$DashboardConnectedCopyWithImpl<DashboardConnected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardConnected&&(identical(other.scenario, scenario) || other.scenario == scenario)&&(identical(other.info, info) || other.info == info)&&(identical(other.telemetry, telemetry) || other.telemetry == telemetry)&&(identical(other.readFailure, readFailure) || other.readFailure == readFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scenario,info,telemetry,readFailure);
}

@override
String toString() {
    return 'DashboardState.connected(scenario: $scenario, info: $info, telemetry: $telemetry, readFailure: $readFailure)';
}


}

/// @nodoc
abstract mixin class $DashboardConnectedCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory $DashboardConnectedCopyWith(DashboardConnected value, $Res Function(DashboardConnected) _then) = _$DashboardConnectedCopyWithImpl;
@override @useResult
$Res call({
 DrivingScenario scenario, VehicleInfo info, Telemetry? telemetry, Failure? readFailure
});


$VehicleInfoCopyWith<$Res> get info;$TelemetryCopyWith<$Res>? get telemetry;

}
/// @nodoc
class _$DashboardConnectedCopyWithImpl<$Res>
    implements $DashboardConnectedCopyWith<$Res> {
  _$DashboardConnectedCopyWithImpl(this._self, this._then);

  final DashboardConnected _self;
  final $Res Function(DashboardConnected) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scenario = null,Object? info = null,Object? telemetry = freezed,Object? readFailure = freezed,}) {
  return _then(DashboardConnected(
scenario: null == scenario ? _self.scenario : scenario // ignore: cast_nullable_to_non_nullable
as DrivingScenario,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as VehicleInfo,telemetry: freezed == telemetry ? _self.telemetry : telemetry // ignore: cast_nullable_to_non_nullable
as Telemetry?,readFailure: freezed == readFailure ? _self.readFailure : readFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleInfoCopyWith<$Res> get info {
  
  return $VehicleInfoCopyWith<$Res>(_self.info, (value) {
    return _then(_self.copyWith(info: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TelemetryCopyWith<$Res>? get telemetry {
    if (_self.telemetry == null) {
    return null;
  }

  return $TelemetryCopyWith<$Res>(_self.telemetry!, (value) {
    return _then(_self.copyWith(telemetry: value));
  });
}
}

// dart format on
