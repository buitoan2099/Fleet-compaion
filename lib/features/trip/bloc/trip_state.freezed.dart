// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TripScreenState {

/// `null` = không có chuyến.
 TripStatus? get status; List<TrackPoint> get points; TrackMetrics get metrics;/// Đọc journal lỗi (lần điểm sau tự thử lại).
 Failure? get trackFailure;
/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripScreenStateCopyWith<TripScreenState> get copyWith => _$TripScreenStateCopyWithImpl<TripScreenState>(this as TripScreenState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TripScreenState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripScreenState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.points, _this.points)&&(identical(other.metrics, _this.metrics) || other.metrics == _this.metrics)&&(identical(other.trackFailure, _this.trackFailure) || other.trackFailure == _this.trackFailure));
}


@override
int get hashCode {
  final _this = this as TripScreenState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.points),_this.metrics,_this.trackFailure);
}

@override
String toString() {
  final _this = this as TripScreenState;
  return 'TripScreenState(status: ${_this.status}, points: ${_this.points}, metrics: ${_this.metrics}, trackFailure: ${_this.trackFailure})';
}


}

/// @nodoc
abstract mixin class $TripScreenStateCopyWith<$Res>  {
  factory $TripScreenStateCopyWith(TripScreenState value, $Res Function(TripScreenState) _then) = _$TripScreenStateCopyWithImpl;
@useResult
$Res call({
 TripStatus? status, List<TrackPoint> points, TrackMetrics metrics, Failure? trackFailure
});


$TripStatusCopyWith<$Res>? get status;$TrackMetricsCopyWith<$Res> get metrics;

}
/// @nodoc
class _$TripScreenStateCopyWithImpl<$Res>
    implements $TripScreenStateCopyWith<$Res> {
  _$TripScreenStateCopyWithImpl(this._self, this._then);

  final TripScreenState _self;
  final $Res Function(TripScreenState) _then;

/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = freezed,Object? points = null,Object? metrics = null,Object? trackFailure = freezed,}) {
  return _then(TripScreenState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus?,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<TrackPoint>,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as TrackMetrics,trackFailure: freezed == trackFailure ? _self.trackFailure : trackFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}
/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripStatusCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $TripStatusCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackMetricsCopyWith<$Res> get metrics {
  
  return $TrackMetricsCopyWith<$Res>(_self.metrics, (value) {
    return _then(_self.copyWith(metrics: value));
  });
}
}


/// Adds pattern-matching-related methods to [TripScreenState].
extension TripScreenStatePatterns on TripScreenState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripScreenState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripScreenState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripScreenState value)  $default,){
final _that = this;
switch (_that) {
case _TripScreenState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripScreenState value)?  $default,){
final _that = this;
switch (_that) {
case _TripScreenState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TripStatus? status,  List<TrackPoint> points,  TrackMetrics metrics,  Failure? trackFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripScreenState() when $default != null:
return $default(_that.status,_that.points,_that.metrics,_that.trackFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TripStatus? status,  List<TrackPoint> points,  TrackMetrics metrics,  Failure? trackFailure)  $default,) {final _that = this;
switch (_that) {
case _TripScreenState():
return $default(_that.status,_that.points,_that.metrics,_that.trackFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TripStatus? status,  List<TrackPoint> points,  TrackMetrics metrics,  Failure? trackFailure)?  $default,) {final _that = this;
switch (_that) {
case _TripScreenState() when $default != null:
return $default(_that.status,_that.points,_that.metrics,_that.trackFailure);case _:
  return null;

}
}

}

/// @nodoc


class _TripScreenState implements TripScreenState {
  const _TripScreenState({this.status,  List<TrackPoint> points = const <TrackPoint>[], this.metrics = const TrackMetrics(), this.trackFailure}): _points = points;
  

/// `null` = không có chuyến.
@override final  TripStatus? status;
 final  List<TrackPoint> _points;
@override@JsonKey() List<TrackPoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

@override@JsonKey() final  TrackMetrics metrics;
/// Đọc journal lỗi (lần điểm sau tự thử lại).
@override final  Failure? trackFailure;

/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripScreenStateCopyWith<_TripScreenState> get copyWith => __$TripScreenStateCopyWithImpl<_TripScreenState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripScreenState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.points, _points)&&(identical(other.metrics, metrics) || other.metrics == metrics)&&(identical(other.trackFailure, trackFailure) || other.trackFailure == trackFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_points),metrics,trackFailure);
}

@override
String toString() {
    return 'TripScreenState(status: $status, points: $points, metrics: $metrics, trackFailure: $trackFailure)';
}


}

/// @nodoc
abstract mixin class _$TripScreenStateCopyWith<$Res> implements $TripScreenStateCopyWith<$Res> {
  factory _$TripScreenStateCopyWith(_TripScreenState value, $Res Function(_TripScreenState) _then) = __$TripScreenStateCopyWithImpl;
@override @useResult
$Res call({
 TripStatus? status, List<TrackPoint> points, TrackMetrics metrics, Failure? trackFailure
});


@override $TripStatusCopyWith<$Res>? get status;@override $TrackMetricsCopyWith<$Res> get metrics;

}
/// @nodoc
class __$TripScreenStateCopyWithImpl<$Res>
    implements _$TripScreenStateCopyWith<$Res> {
  __$TripScreenStateCopyWithImpl(this._self, this._then);

  final _TripScreenState _self;
  final $Res Function(_TripScreenState) _then;

/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? points = null,Object? metrics = null,Object? trackFailure = freezed,}) {
  return _then(_TripScreenState(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus?,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<TrackPoint>,metrics: null == metrics ? _self.metrics : metrics // ignore: cast_nullable_to_non_nullable
as TrackMetrics,trackFailure: freezed == trackFailure ? _self.trackFailure : trackFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripStatusCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $TripStatusCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of TripScreenState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrackMetricsCopyWith<$Res> get metrics {
  
  return $TrackMetricsCopyWith<$Res>(_self.metrics, (value) {
    return _then(_self.copyWith(metrics: value));
  });
}
}

// dart format on
