// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_metrics.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackMetrics {

 double get distanceM;/// Tốc độ GPS của điểm cuối; `null` khi máy không có giá trị.
 double? get currentSpeedKmh;/// Quãng đường / thời gian từ lúc bắt đầu; `null` khi chưa đủ dữ liệu.
 double? get avgSpeedKmh;
/// Create a copy of TrackMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackMetricsCopyWith<TrackMetrics> get copyWith => _$TrackMetricsCopyWithImpl<TrackMetrics>(this as TrackMetrics, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrackMetrics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackMetrics&&(identical(other.distanceM, _this.distanceM) || other.distanceM == _this.distanceM)&&(identical(other.currentSpeedKmh, _this.currentSpeedKmh) || other.currentSpeedKmh == _this.currentSpeedKmh)&&(identical(other.avgSpeedKmh, _this.avgSpeedKmh) || other.avgSpeedKmh == _this.avgSpeedKmh));
}


@override
int get hashCode {
  final _this = this as TrackMetrics;
  return Object.hash(runtimeType,_this.distanceM,_this.currentSpeedKmh,_this.avgSpeedKmh);
}

@override
String toString() {
  final _this = this as TrackMetrics;
  return 'TrackMetrics(distanceM: ${_this.distanceM}, currentSpeedKmh: ${_this.currentSpeedKmh}, avgSpeedKmh: ${_this.avgSpeedKmh})';
}


}

/// @nodoc
abstract mixin class $TrackMetricsCopyWith<$Res>  {
  factory $TrackMetricsCopyWith(TrackMetrics value, $Res Function(TrackMetrics) _then) = _$TrackMetricsCopyWithImpl;
@useResult
$Res call({
 double distanceM, double? currentSpeedKmh, double? avgSpeedKmh
});




}
/// @nodoc
class _$TrackMetricsCopyWithImpl<$Res>
    implements $TrackMetricsCopyWith<$Res> {
  _$TrackMetricsCopyWithImpl(this._self, this._then);

  final TrackMetrics _self;
  final $Res Function(TrackMetrics) _then;

/// Create a copy of TrackMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? distanceM = null,Object? currentSpeedKmh = freezed,Object? avgSpeedKmh = freezed,}) {
  return _then(TrackMetrics(
distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double,currentSpeedKmh: freezed == currentSpeedKmh ? _self.currentSpeedKmh : currentSpeedKmh // ignore: cast_nullable_to_non_nullable
as double?,avgSpeedKmh: freezed == avgSpeedKmh ? _self.avgSpeedKmh : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackMetrics].
extension TrackMetricsPatterns on TrackMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackMetrics value)  $default,){
final _that = this;
switch (_that) {
case _TrackMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _TrackMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double distanceM,  double? currentSpeedKmh,  double? avgSpeedKmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackMetrics() when $default != null:
return $default(_that.distanceM,_that.currentSpeedKmh,_that.avgSpeedKmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double distanceM,  double? currentSpeedKmh,  double? avgSpeedKmh)  $default,) {final _that = this;
switch (_that) {
case _TrackMetrics():
return $default(_that.distanceM,_that.currentSpeedKmh,_that.avgSpeedKmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double distanceM,  double? currentSpeedKmh,  double? avgSpeedKmh)?  $default,) {final _that = this;
switch (_that) {
case _TrackMetrics() when $default != null:
return $default(_that.distanceM,_that.currentSpeedKmh,_that.avgSpeedKmh);case _:
  return null;

}
}

}

/// @nodoc


class _TrackMetrics extends TrackMetrics {
  const _TrackMetrics({this.distanceM = 0, this.currentSpeedKmh, this.avgSpeedKmh}): super._();
  

@override@JsonKey() final  double distanceM;
/// Tốc độ GPS của điểm cuối; `null` khi máy không có giá trị.
@override final  double? currentSpeedKmh;
/// Quãng đường / thời gian từ lúc bắt đầu; `null` khi chưa đủ dữ liệu.
@override final  double? avgSpeedKmh;

/// Create a copy of TrackMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackMetricsCopyWith<_TrackMetrics> get copyWith => __$TrackMetricsCopyWithImpl<_TrackMetrics>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackMetrics&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.currentSpeedKmh, currentSpeedKmh) || other.currentSpeedKmh == currentSpeedKmh)&&(identical(other.avgSpeedKmh, avgSpeedKmh) || other.avgSpeedKmh == avgSpeedKmh));
}


@override
int get hashCode {
    return Object.hash(runtimeType,distanceM,currentSpeedKmh,avgSpeedKmh);
}

@override
String toString() {
    return 'TrackMetrics(distanceM: $distanceM, currentSpeedKmh: $currentSpeedKmh, avgSpeedKmh: $avgSpeedKmh)';
}


}

/// @nodoc
abstract mixin class _$TrackMetricsCopyWith<$Res> implements $TrackMetricsCopyWith<$Res> {
  factory _$TrackMetricsCopyWith(_TrackMetrics value, $Res Function(_TrackMetrics) _then) = __$TrackMetricsCopyWithImpl;
@override @useResult
$Res call({
 double distanceM, double? currentSpeedKmh, double? avgSpeedKmh
});




}
/// @nodoc
class __$TrackMetricsCopyWithImpl<$Res>
    implements _$TrackMetricsCopyWith<$Res> {
  __$TrackMetricsCopyWithImpl(this._self, this._then);

  final _TrackMetrics _self;
  final $Res Function(_TrackMetrics) _then;

/// Create a copy of TrackMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? distanceM = null,Object? currentSpeedKmh = freezed,Object? avgSpeedKmh = freezed,}) {
  return _then(_TrackMetrics(
distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double,currentSpeedKmh: freezed == currentSpeedKmh ? _self.currentSpeedKmh : currentSpeedKmh // ignore: cast_nullable_to_non_nullable
as double?,avgSpeedKmh: freezed == avgSpeedKmh ? _self.avgSpeedKmh : avgSpeedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
