// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TripSummary {

 String get id; DateTime get startedAt; DateTime? get endedAt;/// Thời gian không ghi (app bị tắt rồi ghi tiếp) – không tính vào [duration].
 Duration get paused;/// Tính lúc kết thúc chuyến (bỏ điểm sai số lớn / nhảy); `0` khi chưa có.
 double get distanceM;/// Khác `null` = chuyến từng bị gián đoạn rồi mới kết thúc.
 TripInterruptReason? get interruptReason;/// Số điểm đã ghi (seq cuối).
 int get pointCount;/// Server đã có đủ điểm và thông tin mới nhất.
 bool get synced;
/// Create a copy of TripSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripSummaryCopyWith<TripSummary> get copyWith => _$TripSummaryCopyWithImpl<TripSummary>(this as TripSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TripSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.paused, _this.paused) || other.paused == _this.paused)&&(identical(other.distanceM, _this.distanceM) || other.distanceM == _this.distanceM)&&(identical(other.interruptReason, _this.interruptReason) || other.interruptReason == _this.interruptReason)&&(identical(other.pointCount, _this.pointCount) || other.pointCount == _this.pointCount)&&(identical(other.synced, _this.synced) || other.synced == _this.synced));
}


@override
int get hashCode {
  final _this = this as TripSummary;
  return Object.hash(runtimeType,_this.id,_this.startedAt,_this.endedAt,_this.paused,_this.distanceM,_this.interruptReason,_this.pointCount,_this.synced);
}

@override
String toString() {
  final _this = this as TripSummary;
  return 'TripSummary(id: ${_this.id}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, paused: ${_this.paused}, distanceM: ${_this.distanceM}, interruptReason: ${_this.interruptReason}, pointCount: ${_this.pointCount}, synced: ${_this.synced})';
}


}

/// @nodoc
abstract mixin class $TripSummaryCopyWith<$Res>  {
  factory $TripSummaryCopyWith(TripSummary value, $Res Function(TripSummary) _then) = _$TripSummaryCopyWithImpl;
@useResult
$Res call({
 String id, DateTime startedAt, DateTime? endedAt, Duration paused, double distanceM, TripInterruptReason? interruptReason, int pointCount, bool synced
});




}
/// @nodoc
class _$TripSummaryCopyWithImpl<$Res>
    implements $TripSummaryCopyWith<$Res> {
  _$TripSummaryCopyWithImpl(this._self, this._then);

  final TripSummary _self;
  final $Res Function(TripSummary) _then;

/// Create a copy of TripSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startedAt = null,Object? endedAt = freezed,Object? paused = null,Object? distanceM = null,Object? interruptReason = freezed,Object? pointCount = null,Object? synced = null,}) {
  return _then(TripSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as Duration,distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double,interruptReason: freezed == interruptReason ? _self.interruptReason : interruptReason // ignore: cast_nullable_to_non_nullable
as TripInterruptReason?,pointCount: null == pointCount ? _self.pointCount : pointCount // ignore: cast_nullable_to_non_nullable
as int,synced: null == synced ? _self.synced : synced // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TripSummary].
extension TripSummaryPatterns on TripSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripSummary value)  $default,){
final _that = this;
switch (_that) {
case _TripSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripSummary value)?  $default,){
final _that = this;
switch (_that) {
case _TripSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime startedAt,  DateTime? endedAt,  Duration paused,  double distanceM,  TripInterruptReason? interruptReason,  int pointCount,  bool synced)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripSummary() when $default != null:
return $default(_that.id,_that.startedAt,_that.endedAt,_that.paused,_that.distanceM,_that.interruptReason,_that.pointCount,_that.synced);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime startedAt,  DateTime? endedAt,  Duration paused,  double distanceM,  TripInterruptReason? interruptReason,  int pointCount,  bool synced)  $default,) {final _that = this;
switch (_that) {
case _TripSummary():
return $default(_that.id,_that.startedAt,_that.endedAt,_that.paused,_that.distanceM,_that.interruptReason,_that.pointCount,_that.synced);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime startedAt,  DateTime? endedAt,  Duration paused,  double distanceM,  TripInterruptReason? interruptReason,  int pointCount,  bool synced)?  $default,) {final _that = this;
switch (_that) {
case _TripSummary() when $default != null:
return $default(_that.id,_that.startedAt,_that.endedAt,_that.paused,_that.distanceM,_that.interruptReason,_that.pointCount,_that.synced);case _:
  return null;

}
}

}

/// @nodoc


class _TripSummary extends TripSummary {
  const _TripSummary({required this.id, required this.startedAt, this.endedAt, this.paused = Duration.zero, this.distanceM = 0, this.interruptReason, this.pointCount = 0, this.synced = false}): super._();
  

@override final  String id;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;
/// Thời gian không ghi (app bị tắt rồi ghi tiếp) – không tính vào [duration].
@override@JsonKey() final  Duration paused;
/// Tính lúc kết thúc chuyến (bỏ điểm sai số lớn / nhảy); `0` khi chưa có.
@override@JsonKey() final  double distanceM;
/// Khác `null` = chuyến từng bị gián đoạn rồi mới kết thúc.
@override final  TripInterruptReason? interruptReason;
/// Số điểm đã ghi (seq cuối).
@override@JsonKey() final  int pointCount;
/// Server đã có đủ điểm và thông tin mới nhất.
@override@JsonKey() final  bool synced;

/// Create a copy of TripSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripSummaryCopyWith<_TripSummary> get copyWith => __$TripSummaryCopyWithImpl<_TripSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.paused, paused) || other.paused == paused)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.interruptReason, interruptReason) || other.interruptReason == interruptReason)&&(identical(other.pointCount, pointCount) || other.pointCount == pointCount)&&(identical(other.synced, synced) || other.synced == synced));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,startedAt,endedAt,paused,distanceM,interruptReason,pointCount,synced);
}

@override
String toString() {
    return 'TripSummary(id: $id, startedAt: $startedAt, endedAt: $endedAt, paused: $paused, distanceM: $distanceM, interruptReason: $interruptReason, pointCount: $pointCount, synced: $synced)';
}


}

/// @nodoc
abstract mixin class _$TripSummaryCopyWith<$Res> implements $TripSummaryCopyWith<$Res> {
  factory _$TripSummaryCopyWith(_TripSummary value, $Res Function(_TripSummary) _then) = __$TripSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime startedAt, DateTime? endedAt, Duration paused, double distanceM, TripInterruptReason? interruptReason, int pointCount, bool synced
});




}
/// @nodoc
class __$TripSummaryCopyWithImpl<$Res>
    implements _$TripSummaryCopyWith<$Res> {
  __$TripSummaryCopyWithImpl(this._self, this._then);

  final _TripSummary _self;
  final $Res Function(_TripSummary) _then;

/// Create a copy of TripSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startedAt = null,Object? endedAt = freezed,Object? paused = null,Object? distanceM = null,Object? interruptReason = freezed,Object? pointCount = null,Object? synced = null,}) {
  return _then(_TripSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,paused: null == paused ? _self.paused : paused // ignore: cast_nullable_to_non_nullable
as Duration,distanceM: null == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double,interruptReason: freezed == interruptReason ? _self.interruptReason : interruptReason // ignore: cast_nullable_to_non_nullable
as TripInterruptReason?,pointCount: null == pointCount ? _self.pointCount : pointCount // ignore: cast_nullable_to_non_nullable
as int,synced: null == synced ? _self.synced : synced // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
