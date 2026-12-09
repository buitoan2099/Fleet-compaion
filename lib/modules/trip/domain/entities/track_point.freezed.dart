// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_point.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrackPoint {

/// Tăng dần từ 1 trong chuyến, không lặp – khoá để ghép live + đọc bù và
/// nhập DB không trùng.
 int get seq; double get lat; double get lng;/// Giờ GPS của điểm (UTC).
 DateTime get recordedAt; double? get speedMps; double? get headingDeg;/// Bán kính sai số (m). Điểm sai số lớn bị bỏ khi tính quãng đường, không bỏ khi ghi.
 double? get accuracyM;
/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackPointCopyWith<TrackPoint> get copyWith => _$TrackPointCopyWithImpl<TrackPoint>(this as TrackPoint, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrackPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackPoint&&(identical(other.seq, _this.seq) || other.seq == _this.seq)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.recordedAt, _this.recordedAt) || other.recordedAt == _this.recordedAt)&&(identical(other.speedMps, _this.speedMps) || other.speedMps == _this.speedMps)&&(identical(other.headingDeg, _this.headingDeg) || other.headingDeg == _this.headingDeg)&&(identical(other.accuracyM, _this.accuracyM) || other.accuracyM == _this.accuracyM));
}


@override
int get hashCode {
  final _this = this as TrackPoint;
  return Object.hash(runtimeType,_this.seq,_this.lat,_this.lng,_this.recordedAt,_this.speedMps,_this.headingDeg,_this.accuracyM);
}

@override
String toString() {
  final _this = this as TrackPoint;
  return 'TrackPoint(seq: ${_this.seq}, lat: ${_this.lat}, lng: ${_this.lng}, recordedAt: ${_this.recordedAt}, speedMps: ${_this.speedMps}, headingDeg: ${_this.headingDeg}, accuracyM: ${_this.accuracyM})';
}


}

/// @nodoc
abstract mixin class $TrackPointCopyWith<$Res>  {
  factory $TrackPointCopyWith(TrackPoint value, $Res Function(TrackPoint) _then) = _$TrackPointCopyWithImpl;
@useResult
$Res call({
 int seq, double lat, double lng, DateTime recordedAt, double? speedMps, double? headingDeg, double? accuracyM
});




}
/// @nodoc
class _$TrackPointCopyWithImpl<$Res>
    implements $TrackPointCopyWith<$Res> {
  _$TrackPointCopyWithImpl(this._self, this._then);

  final TrackPoint _self;
  final $Res Function(TrackPoint) _then;

/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seq = null,Object? lat = null,Object? lng = null,Object? recordedAt = null,Object? speedMps = freezed,Object? headingDeg = freezed,Object? accuracyM = freezed,}) {
  return _then(TrackPoint(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,speedMps: freezed == speedMps ? _self.speedMps : speedMps // ignore: cast_nullable_to_non_nullable
as double?,headingDeg: freezed == headingDeg ? _self.headingDeg : headingDeg // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackPoint].
extension TrackPointPatterns on TrackPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackPoint value)  $default,){
final _that = this;
switch (_that) {
case _TrackPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int seq,  double lat,  double lng,  DateTime recordedAt,  double? speedMps,  double? headingDeg,  double? accuracyM)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
return $default(_that.seq,_that.lat,_that.lng,_that.recordedAt,_that.speedMps,_that.headingDeg,_that.accuracyM);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int seq,  double lat,  double lng,  DateTime recordedAt,  double? speedMps,  double? headingDeg,  double? accuracyM)  $default,) {final _that = this;
switch (_that) {
case _TrackPoint():
return $default(_that.seq,_that.lat,_that.lng,_that.recordedAt,_that.speedMps,_that.headingDeg,_that.accuracyM);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int seq,  double lat,  double lng,  DateTime recordedAt,  double? speedMps,  double? headingDeg,  double? accuracyM)?  $default,) {final _that = this;
switch (_that) {
case _TrackPoint() when $default != null:
return $default(_that.seq,_that.lat,_that.lng,_that.recordedAt,_that.speedMps,_that.headingDeg,_that.accuracyM);case _:
  return null;

}
}

}

/// @nodoc


class _TrackPoint implements TrackPoint {
  const _TrackPoint({required this.seq, required this.lat, required this.lng, required this.recordedAt, this.speedMps, this.headingDeg, this.accuracyM});
  

/// Tăng dần từ 1 trong chuyến, không lặp – khoá để ghép live + đọc bù và
/// nhập DB không trùng.
@override final  int seq;
@override final  double lat;
@override final  double lng;
/// Giờ GPS của điểm (UTC).
@override final  DateTime recordedAt;
@override final  double? speedMps;
@override final  double? headingDeg;
/// Bán kính sai số (m). Điểm sai số lớn bị bỏ khi tính quãng đường, không bỏ khi ghi.
@override final  double? accuracyM;

/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackPointCopyWith<_TrackPoint> get copyWith => __$TrackPointCopyWithImpl<_TrackPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackPoint&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt)&&(identical(other.speedMps, speedMps) || other.speedMps == speedMps)&&(identical(other.headingDeg, headingDeg) || other.headingDeg == headingDeg)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seq,lat,lng,recordedAt,speedMps,headingDeg,accuracyM);
}

@override
String toString() {
    return 'TrackPoint(seq: $seq, lat: $lat, lng: $lng, recordedAt: $recordedAt, speedMps: $speedMps, headingDeg: $headingDeg, accuracyM: $accuracyM)';
}


}

/// @nodoc
abstract mixin class _$TrackPointCopyWith<$Res> implements $TrackPointCopyWith<$Res> {
  factory _$TrackPointCopyWith(_TrackPoint value, $Res Function(_TrackPoint) _then) = __$TrackPointCopyWithImpl;
@override @useResult
$Res call({
 int seq, double lat, double lng, DateTime recordedAt, double? speedMps, double? headingDeg, double? accuracyM
});




}
/// @nodoc
class __$TrackPointCopyWithImpl<$Res>
    implements _$TrackPointCopyWith<$Res> {
  __$TrackPointCopyWithImpl(this._self, this._then);

  final _TrackPoint _self;
  final $Res Function(_TrackPoint) _then;

/// Create a copy of TrackPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,Object? lat = null,Object? lng = null,Object? recordedAt = null,Object? speedMps = freezed,Object? headingDeg = freezed,Object? accuracyM = freezed,}) {
  return _then(_TrackPoint(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,speedMps: freezed == speedMps ? _self.speedMps : speedMps // ignore: cast_nullable_to_non_nullable
as double?,headingDeg: freezed == headingDeg ? _self.headingDeg : headingDeg // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
