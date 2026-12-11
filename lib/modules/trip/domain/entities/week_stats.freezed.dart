// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'week_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeekStats {

/// Thứ Hai của tuần lịch chứa hôm nay (00:00 giờ máy).
 DateTime get firstDay;/// 7 phần tử, km mỗi ngày Thứ Hai → Chủ nhật. Ngày chưa tới = 0.
 List<double> get dayKm;/// Vị trí hôm nay trong [dayKm] (0 = Thứ Hai … 6 = Chủ nhật); sau nó là
/// ngày chưa tới.
 int get todayIndex; int get tripCount; Duration get drivingTime;
/// Create a copy of WeekStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeekStatsCopyWith<WeekStats> get copyWith => _$WeekStatsCopyWithImpl<WeekStats>(this as WeekStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WeekStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeekStats&&(identical(other.firstDay, _this.firstDay) || other.firstDay == _this.firstDay)&&const DeepCollectionEquality().equals(other.dayKm, _this.dayKm)&&(identical(other.todayIndex, _this.todayIndex) || other.todayIndex == _this.todayIndex)&&(identical(other.tripCount, _this.tripCount) || other.tripCount == _this.tripCount)&&(identical(other.drivingTime, _this.drivingTime) || other.drivingTime == _this.drivingTime));
}


@override
int get hashCode {
  final _this = this as WeekStats;
  return Object.hash(runtimeType,_this.firstDay,const DeepCollectionEquality().hash(_this.dayKm),_this.todayIndex,_this.tripCount,_this.drivingTime);
}

@override
String toString() {
  final _this = this as WeekStats;
  return 'WeekStats(firstDay: ${_this.firstDay}, dayKm: ${_this.dayKm}, todayIndex: ${_this.todayIndex}, tripCount: ${_this.tripCount}, drivingTime: ${_this.drivingTime})';
}


}

/// @nodoc
abstract mixin class $WeekStatsCopyWith<$Res>  {
  factory $WeekStatsCopyWith(WeekStats value, $Res Function(WeekStats) _then) = _$WeekStatsCopyWithImpl;
@useResult
$Res call({
 DateTime firstDay, List<double> dayKm, int todayIndex, int tripCount, Duration drivingTime
});




}
/// @nodoc
class _$WeekStatsCopyWithImpl<$Res>
    implements $WeekStatsCopyWith<$Res> {
  _$WeekStatsCopyWithImpl(this._self, this._then);

  final WeekStats _self;
  final $Res Function(WeekStats) _then;

/// Create a copy of WeekStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstDay = null,Object? dayKm = null,Object? todayIndex = null,Object? tripCount = null,Object? drivingTime = null,}) {
  return _then(WeekStats(
firstDay: null == firstDay ? _self.firstDay : firstDay // ignore: cast_nullable_to_non_nullable
as DateTime,dayKm: null == dayKm ? _self.dayKm : dayKm // ignore: cast_nullable_to_non_nullable
as List<double>,todayIndex: null == todayIndex ? _self.todayIndex : todayIndex // ignore: cast_nullable_to_non_nullable
as int,tripCount: null == tripCount ? _self.tripCount : tripCount // ignore: cast_nullable_to_non_nullable
as int,drivingTime: null == drivingTime ? _self.drivingTime : drivingTime // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [WeekStats].
extension WeekStatsPatterns on WeekStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeekStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeekStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeekStats value)  $default,){
final _that = this;
switch (_that) {
case _WeekStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeekStats value)?  $default,){
final _that = this;
switch (_that) {
case _WeekStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime firstDay,  List<double> dayKm,  int todayIndex,  int tripCount,  Duration drivingTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeekStats() when $default != null:
return $default(_that.firstDay,_that.dayKm,_that.todayIndex,_that.tripCount,_that.drivingTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime firstDay,  List<double> dayKm,  int todayIndex,  int tripCount,  Duration drivingTime)  $default,) {final _that = this;
switch (_that) {
case _WeekStats():
return $default(_that.firstDay,_that.dayKm,_that.todayIndex,_that.tripCount,_that.drivingTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime firstDay,  List<double> dayKm,  int todayIndex,  int tripCount,  Duration drivingTime)?  $default,) {final _that = this;
switch (_that) {
case _WeekStats() when $default != null:
return $default(_that.firstDay,_that.dayKm,_that.todayIndex,_that.tripCount,_that.drivingTime);case _:
  return null;

}
}

}

/// @nodoc


class _WeekStats extends WeekStats {
  const _WeekStats({required this.firstDay, required  List<double> dayKm, required this.todayIndex, this.tripCount = 0, this.drivingTime = Duration.zero}): _dayKm = dayKm,super._();
  

/// Thứ Hai của tuần lịch chứa hôm nay (00:00 giờ máy).
@override final  DateTime firstDay;
/// 7 phần tử, km mỗi ngày Thứ Hai → Chủ nhật. Ngày chưa tới = 0.
 final  List<double> _dayKm;
/// 7 phần tử, km mỗi ngày Thứ Hai → Chủ nhật. Ngày chưa tới = 0.
@override List<double> get dayKm {
  if (_dayKm is EqualUnmodifiableListView) return _dayKm;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dayKm);
}

/// Vị trí hôm nay trong [dayKm] (0 = Thứ Hai … 6 = Chủ nhật); sau nó là
/// ngày chưa tới.
@override final  int todayIndex;
@override@JsonKey() final  int tripCount;
@override@JsonKey() final  Duration drivingTime;

/// Create a copy of WeekStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeekStatsCopyWith<_WeekStats> get copyWith => __$WeekStatsCopyWithImpl<_WeekStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeekStats&&(identical(other.firstDay, firstDay) || other.firstDay == firstDay)&&const DeepCollectionEquality().equals(other.dayKm, _dayKm)&&(identical(other.todayIndex, todayIndex) || other.todayIndex == todayIndex)&&(identical(other.tripCount, tripCount) || other.tripCount == tripCount)&&(identical(other.drivingTime, drivingTime) || other.drivingTime == drivingTime));
}


@override
int get hashCode {
    return Object.hash(runtimeType,firstDay,const DeepCollectionEquality().hash(_dayKm),todayIndex,tripCount,drivingTime);
}

@override
String toString() {
    return 'WeekStats(firstDay: $firstDay, dayKm: $dayKm, todayIndex: $todayIndex, tripCount: $tripCount, drivingTime: $drivingTime)';
}


}

/// @nodoc
abstract mixin class _$WeekStatsCopyWith<$Res> implements $WeekStatsCopyWith<$Res> {
  factory _$WeekStatsCopyWith(_WeekStats value, $Res Function(_WeekStats) _then) = __$WeekStatsCopyWithImpl;
@override @useResult
$Res call({
 DateTime firstDay, List<double> dayKm, int todayIndex, int tripCount, Duration drivingTime
});




}
/// @nodoc
class __$WeekStatsCopyWithImpl<$Res>
    implements _$WeekStatsCopyWith<$Res> {
  __$WeekStatsCopyWithImpl(this._self, this._then);

  final _WeekStats _self;
  final $Res Function(_WeekStats) _then;

/// Create a copy of WeekStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstDay = null,Object? dayKm = null,Object? todayIndex = null,Object? tripCount = null,Object? drivingTime = null,}) {
  return _then(_WeekStats(
firstDay: null == firstDay ? _self.firstDay : firstDay // ignore: cast_nullable_to_non_nullable
as DateTime,dayKm: null == dayKm ? _self._dayKm : dayKm // ignore: cast_nullable_to_non_nullable
as List<double>,todayIndex: null == todayIndex ? _self.todayIndex : todayIndex // ignore: cast_nullable_to_non_nullable
as int,tripCount: null == tripCount ? _self.tripCount : tripCount // ignore: cast_nullable_to_non_nullable
as int,drivingTime: null == drivingTime ? _self.drivingTime : drivingTime // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
