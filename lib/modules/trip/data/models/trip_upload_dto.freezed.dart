// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_upload_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripUploadDto {

 DateTime get startedAt; String get status; DateTime? get endedAt; String? get interruptReason; double? get distanceM;/// Tổng thời gian không ghi (ms) – trừ khỏi `endedAt − startedAt`.
 int get pausedMs;
/// Create a copy of TripUploadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripUploadDtoCopyWith<TripUploadDto> get copyWith => _$TripUploadDtoCopyWithImpl<TripUploadDto>(this as TripUploadDto, _$identity);

  /// Serializes this TripUploadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripUploadDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripUploadDto&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.interruptReason, _this.interruptReason) || other.interruptReason == _this.interruptReason)&&(identical(other.distanceM, _this.distanceM) || other.distanceM == _this.distanceM)&&(identical(other.pausedMs, _this.pausedMs) || other.pausedMs == _this.pausedMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripUploadDto;
  return Object.hash(runtimeType,_this.startedAt,_this.status,_this.endedAt,_this.interruptReason,_this.distanceM,_this.pausedMs);
}

@override
String toString() {
  final _this = this as TripUploadDto;
  return 'TripUploadDto(startedAt: ${_this.startedAt}, status: ${_this.status}, endedAt: ${_this.endedAt}, interruptReason: ${_this.interruptReason}, distanceM: ${_this.distanceM}, pausedMs: ${_this.pausedMs})';
}


}

/// @nodoc
abstract mixin class $TripUploadDtoCopyWith<$Res>  {
  factory $TripUploadDtoCopyWith(TripUploadDto value, $Res Function(TripUploadDto) _then) = _$TripUploadDtoCopyWithImpl;
@useResult
$Res call({
 DateTime startedAt, String status, DateTime? endedAt, String? interruptReason, double? distanceM, int pausedMs
});




}
/// @nodoc
class _$TripUploadDtoCopyWithImpl<$Res>
    implements $TripUploadDtoCopyWith<$Res> {
  _$TripUploadDtoCopyWithImpl(this._self, this._then);

  final TripUploadDto _self;
  final $Res Function(TripUploadDto) _then;

/// Create a copy of TripUploadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startedAt = null,Object? status = null,Object? endedAt = freezed,Object? interruptReason = freezed,Object? distanceM = freezed,Object? pausedMs = null,}) {
  return _then(TripUploadDto(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,interruptReason: freezed == interruptReason ? _self.interruptReason : interruptReason // ignore: cast_nullable_to_non_nullable
as String?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,pausedMs: null == pausedMs ? _self.pausedMs : pausedMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TripUploadDto].
extension TripUploadDtoPatterns on TripUploadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripUploadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripUploadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripUploadDto value)  $default,){
final _that = this;
switch (_that) {
case _TripUploadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripUploadDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripUploadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime startedAt,  String status,  DateTime? endedAt,  String? interruptReason,  double? distanceM,  int pausedMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripUploadDto() when $default != null:
return $default(_that.startedAt,_that.status,_that.endedAt,_that.interruptReason,_that.distanceM,_that.pausedMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime startedAt,  String status,  DateTime? endedAt,  String? interruptReason,  double? distanceM,  int pausedMs)  $default,) {final _that = this;
switch (_that) {
case _TripUploadDto():
return $default(_that.startedAt,_that.status,_that.endedAt,_that.interruptReason,_that.distanceM,_that.pausedMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime startedAt,  String status,  DateTime? endedAt,  String? interruptReason,  double? distanceM,  int pausedMs)?  $default,) {final _that = this;
switch (_that) {
case _TripUploadDto() when $default != null:
return $default(_that.startedAt,_that.status,_that.endedAt,_that.interruptReason,_that.distanceM,_that.pausedMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripUploadDto implements TripUploadDto {
  const _TripUploadDto({required this.startedAt, required this.status, this.endedAt, this.interruptReason, this.distanceM, this.pausedMs = 0});
  factory _TripUploadDto.fromJson(Map<String, dynamic> json) => _$TripUploadDtoFromJson(json);

@override final  DateTime startedAt;
@override final  String status;
@override final  DateTime? endedAt;
@override final  String? interruptReason;
@override final  double? distanceM;
/// Tổng thời gian không ghi (ms) – trừ khỏi `endedAt − startedAt`.
@override@JsonKey() final  int pausedMs;

/// Create a copy of TripUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripUploadDtoCopyWith<_TripUploadDto> get copyWith => __$TripUploadDtoCopyWithImpl<_TripUploadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripUploadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripUploadDto&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.interruptReason, interruptReason) || other.interruptReason == interruptReason)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.pausedMs, pausedMs) || other.pausedMs == pausedMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startedAt,status,endedAt,interruptReason,distanceM,pausedMs);
}

@override
String toString() {
    return 'TripUploadDto(startedAt: $startedAt, status: $status, endedAt: $endedAt, interruptReason: $interruptReason, distanceM: $distanceM, pausedMs: $pausedMs)';
}


}

/// @nodoc
abstract mixin class _$TripUploadDtoCopyWith<$Res> implements $TripUploadDtoCopyWith<$Res> {
  factory _$TripUploadDtoCopyWith(_TripUploadDto value, $Res Function(_TripUploadDto) _then) = __$TripUploadDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime startedAt, String status, DateTime? endedAt, String? interruptReason, double? distanceM, int pausedMs
});




}
/// @nodoc
class __$TripUploadDtoCopyWithImpl<$Res>
    implements _$TripUploadDtoCopyWith<$Res> {
  __$TripUploadDtoCopyWithImpl(this._self, this._then);

  final _TripUploadDto _self;
  final $Res Function(_TripUploadDto) _then;

/// Create a copy of TripUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startedAt = null,Object? status = null,Object? endedAt = freezed,Object? interruptReason = freezed,Object? distanceM = freezed,Object? pausedMs = null,}) {
  return _then(_TripUploadDto(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,interruptReason: freezed == interruptReason ? _self.interruptReason : interruptReason // ignore: cast_nullable_to_non_nullable
as String?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,pausedMs: null == pausedMs ? _self.pausedMs : pausedMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TrackPointUploadDto {

 int get seq; double get lat; double get lng; int get recordedAtMs; double? get speedMps; double? get headingDeg; double? get accuracyM;
/// Create a copy of TrackPointUploadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackPointUploadDtoCopyWith<TrackPointUploadDto> get copyWith => _$TrackPointUploadDtoCopyWithImpl<TrackPointUploadDto>(this as TrackPointUploadDto, _$identity);

  /// Serializes this TrackPointUploadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackPointUploadDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackPointUploadDto&&(identical(other.seq, _this.seq) || other.seq == _this.seq)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.recordedAtMs, _this.recordedAtMs) || other.recordedAtMs == _this.recordedAtMs)&&(identical(other.speedMps, _this.speedMps) || other.speedMps == _this.speedMps)&&(identical(other.headingDeg, _this.headingDeg) || other.headingDeg == _this.headingDeg)&&(identical(other.accuracyM, _this.accuracyM) || other.accuracyM == _this.accuracyM));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackPointUploadDto;
  return Object.hash(runtimeType,_this.seq,_this.lat,_this.lng,_this.recordedAtMs,_this.speedMps,_this.headingDeg,_this.accuracyM);
}

@override
String toString() {
  final _this = this as TrackPointUploadDto;
  return 'TrackPointUploadDto(seq: ${_this.seq}, lat: ${_this.lat}, lng: ${_this.lng}, recordedAtMs: ${_this.recordedAtMs}, speedMps: ${_this.speedMps}, headingDeg: ${_this.headingDeg}, accuracyM: ${_this.accuracyM})';
}


}

/// @nodoc
abstract mixin class $TrackPointUploadDtoCopyWith<$Res>  {
  factory $TrackPointUploadDtoCopyWith(TrackPointUploadDto value, $Res Function(TrackPointUploadDto) _then) = _$TrackPointUploadDtoCopyWithImpl;
@useResult
$Res call({
 int seq, double lat, double lng, int recordedAtMs, double? speedMps, double? headingDeg, double? accuracyM
});




}
/// @nodoc
class _$TrackPointUploadDtoCopyWithImpl<$Res>
    implements $TrackPointUploadDtoCopyWith<$Res> {
  _$TrackPointUploadDtoCopyWithImpl(this._self, this._then);

  final TrackPointUploadDto _self;
  final $Res Function(TrackPointUploadDto) _then;

/// Create a copy of TrackPointUploadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seq = null,Object? lat = null,Object? lng = null,Object? recordedAtMs = null,Object? speedMps = freezed,Object? headingDeg = freezed,Object? accuracyM = freezed,}) {
  return _then(TrackPointUploadDto(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,recordedAtMs: null == recordedAtMs ? _self.recordedAtMs : recordedAtMs // ignore: cast_nullable_to_non_nullable
as int,speedMps: freezed == speedMps ? _self.speedMps : speedMps // ignore: cast_nullable_to_non_nullable
as double?,headingDeg: freezed == headingDeg ? _self.headingDeg : headingDeg // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackPointUploadDto].
extension TrackPointUploadDtoPatterns on TrackPointUploadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackPointUploadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackPointUploadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackPointUploadDto value)  $default,){
final _that = this;
switch (_that) {
case _TrackPointUploadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackPointUploadDto value)?  $default,){
final _that = this;
switch (_that) {
case _TrackPointUploadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int seq,  double lat,  double lng,  int recordedAtMs,  double? speedMps,  double? headingDeg,  double? accuracyM)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackPointUploadDto() when $default != null:
return $default(_that.seq,_that.lat,_that.lng,_that.recordedAtMs,_that.speedMps,_that.headingDeg,_that.accuracyM);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int seq,  double lat,  double lng,  int recordedAtMs,  double? speedMps,  double? headingDeg,  double? accuracyM)  $default,) {final _that = this;
switch (_that) {
case _TrackPointUploadDto():
return $default(_that.seq,_that.lat,_that.lng,_that.recordedAtMs,_that.speedMps,_that.headingDeg,_that.accuracyM);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int seq,  double lat,  double lng,  int recordedAtMs,  double? speedMps,  double? headingDeg,  double? accuracyM)?  $default,) {final _that = this;
switch (_that) {
case _TrackPointUploadDto() when $default != null:
return $default(_that.seq,_that.lat,_that.lng,_that.recordedAtMs,_that.speedMps,_that.headingDeg,_that.accuracyM);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackPointUploadDto implements TrackPointUploadDto {
  const _TrackPointUploadDto({required this.seq, required this.lat, required this.lng, required this.recordedAtMs, this.speedMps, this.headingDeg, this.accuracyM});
  factory _TrackPointUploadDto.fromJson(Map<String, dynamic> json) => _$TrackPointUploadDtoFromJson(json);

@override final  int seq;
@override final  double lat;
@override final  double lng;
@override final  int recordedAtMs;
@override final  double? speedMps;
@override final  double? headingDeg;
@override final  double? accuracyM;

/// Create a copy of TrackPointUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackPointUploadDtoCopyWith<_TrackPointUploadDto> get copyWith => __$TrackPointUploadDtoCopyWithImpl<_TrackPointUploadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackPointUploadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackPointUploadDto&&(identical(other.seq, seq) || other.seq == seq)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.recordedAtMs, recordedAtMs) || other.recordedAtMs == recordedAtMs)&&(identical(other.speedMps, speedMps) || other.speedMps == speedMps)&&(identical(other.headingDeg, headingDeg) || other.headingDeg == headingDeg)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,seq,lat,lng,recordedAtMs,speedMps,headingDeg,accuracyM);
}

@override
String toString() {
    return 'TrackPointUploadDto(seq: $seq, lat: $lat, lng: $lng, recordedAtMs: $recordedAtMs, speedMps: $speedMps, headingDeg: $headingDeg, accuracyM: $accuracyM)';
}


}

/// @nodoc
abstract mixin class _$TrackPointUploadDtoCopyWith<$Res> implements $TrackPointUploadDtoCopyWith<$Res> {
  factory _$TrackPointUploadDtoCopyWith(_TrackPointUploadDto value, $Res Function(_TrackPointUploadDto) _then) = __$TrackPointUploadDtoCopyWithImpl;
@override @useResult
$Res call({
 int seq, double lat, double lng, int recordedAtMs, double? speedMps, double? headingDeg, double? accuracyM
});




}
/// @nodoc
class __$TrackPointUploadDtoCopyWithImpl<$Res>
    implements _$TrackPointUploadDtoCopyWith<$Res> {
  __$TrackPointUploadDtoCopyWithImpl(this._self, this._then);

  final _TrackPointUploadDto _self;
  final $Res Function(_TrackPointUploadDto) _then;

/// Create a copy of TrackPointUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,Object? lat = null,Object? lng = null,Object? recordedAtMs = null,Object? speedMps = freezed,Object? headingDeg = freezed,Object? accuracyM = freezed,}) {
  return _then(_TrackPointUploadDto(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,recordedAtMs: null == recordedAtMs ? _self.recordedAtMs : recordedAtMs // ignore: cast_nullable_to_non_nullable
as int,speedMps: freezed == speedMps ? _self.speedMps : speedMps // ignore: cast_nullable_to_non_nullable
as double?,headingDeg: freezed == headingDeg ? _self.headingDeg : headingDeg // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$PointsAckDto {

/// seq lớn nhất server có đủ, liền mạch từ 1.
 int get ackSeq;
/// Create a copy of PointsAckDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PointsAckDtoCopyWith<PointsAckDto> get copyWith => _$PointsAckDtoCopyWithImpl<PointsAckDto>(this as PointsAckDto, _$identity);

  /// Serializes this PointsAckDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PointsAckDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PointsAckDto&&(identical(other.ackSeq, _this.ackSeq) || other.ackSeq == _this.ackSeq));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PointsAckDto;
  return Object.hash(runtimeType,_this.ackSeq);
}

@override
String toString() {
  final _this = this as PointsAckDto;
  return 'PointsAckDto(ackSeq: ${_this.ackSeq})';
}


}

/// @nodoc
abstract mixin class $PointsAckDtoCopyWith<$Res>  {
  factory $PointsAckDtoCopyWith(PointsAckDto value, $Res Function(PointsAckDto) _then) = _$PointsAckDtoCopyWithImpl;
@useResult
$Res call({
 int ackSeq
});




}
/// @nodoc
class _$PointsAckDtoCopyWithImpl<$Res>
    implements $PointsAckDtoCopyWith<$Res> {
  _$PointsAckDtoCopyWithImpl(this._self, this._then);

  final PointsAckDto _self;
  final $Res Function(PointsAckDto) _then;

/// Create a copy of PointsAckDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ackSeq = null,}) {
  return _then(PointsAckDto(
ackSeq: null == ackSeq ? _self.ackSeq : ackSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PointsAckDto].
extension PointsAckDtoPatterns on PointsAckDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PointsAckDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PointsAckDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PointsAckDto value)  $default,){
final _that = this;
switch (_that) {
case _PointsAckDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PointsAckDto value)?  $default,){
final _that = this;
switch (_that) {
case _PointsAckDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int ackSeq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PointsAckDto() when $default != null:
return $default(_that.ackSeq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int ackSeq)  $default,) {final _that = this;
switch (_that) {
case _PointsAckDto():
return $default(_that.ackSeq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int ackSeq)?  $default,) {final _that = this;
switch (_that) {
case _PointsAckDto() when $default != null:
return $default(_that.ackSeq);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PointsAckDto implements PointsAckDto {
  const _PointsAckDto({required this.ackSeq});
  factory _PointsAckDto.fromJson(Map<String, dynamic> json) => _$PointsAckDtoFromJson(json);

/// seq lớn nhất server có đủ, liền mạch từ 1.
@override final  int ackSeq;

/// Create a copy of PointsAckDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PointsAckDtoCopyWith<_PointsAckDto> get copyWith => __$PointsAckDtoCopyWithImpl<_PointsAckDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PointsAckDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PointsAckDto&&(identical(other.ackSeq, ackSeq) || other.ackSeq == ackSeq));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ackSeq);
}

@override
String toString() {
    return 'PointsAckDto(ackSeq: $ackSeq)';
}


}

/// @nodoc
abstract mixin class _$PointsAckDtoCopyWith<$Res> implements $PointsAckDtoCopyWith<$Res> {
  factory _$PointsAckDtoCopyWith(_PointsAckDto value, $Res Function(_PointsAckDto) _then) = __$PointsAckDtoCopyWithImpl;
@override @useResult
$Res call({
 int ackSeq
});




}
/// @nodoc
class __$PointsAckDtoCopyWithImpl<$Res>
    implements _$PointsAckDtoCopyWith<$Res> {
  __$PointsAckDtoCopyWithImpl(this._self, this._then);

  final _PointsAckDto _self;
  final $Res Function(_PointsAckDto) _then;

/// Create a copy of PointsAckDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ackSeq = null,}) {
  return _then(_PointsAckDto(
ackSeq: null == ackSeq ? _self.ackSeq : ackSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$TripPointsDto {

 List<TrackPointUploadDto> get points;
/// Create a copy of TripPointsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripPointsDtoCopyWith<TripPointsDto> get copyWith => _$TripPointsDtoCopyWithImpl<TripPointsDto>(this as TripPointsDto, _$identity);

  /// Serializes this TripPointsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TripPointsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripPointsDto&&const DeepCollectionEquality().equals(other.points, _this.points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TripPointsDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.points));
}

@override
String toString() {
  final _this = this as TripPointsDto;
  return 'TripPointsDto(points: ${_this.points})';
}


}

/// @nodoc
abstract mixin class $TripPointsDtoCopyWith<$Res>  {
  factory $TripPointsDtoCopyWith(TripPointsDto value, $Res Function(TripPointsDto) _then) = _$TripPointsDtoCopyWithImpl;
@useResult
$Res call({
 List<TrackPointUploadDto> points
});




}
/// @nodoc
class _$TripPointsDtoCopyWithImpl<$Res>
    implements $TripPointsDtoCopyWith<$Res> {
  _$TripPointsDtoCopyWithImpl(this._self, this._then);

  final TripPointsDto _self;
  final $Res Function(TripPointsDto) _then;

/// Create a copy of TripPointsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? points = null,}) {
  return _then(TripPointsDto(
points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<TrackPointUploadDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [TripPointsDto].
extension TripPointsDtoPatterns on TripPointsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripPointsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripPointsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripPointsDto value)  $default,){
final _that = this;
switch (_that) {
case _TripPointsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripPointsDto value)?  $default,){
final _that = this;
switch (_that) {
case _TripPointsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TrackPointUploadDto> points)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripPointsDto() when $default != null:
return $default(_that.points);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TrackPointUploadDto> points)  $default,) {final _that = this;
switch (_that) {
case _TripPointsDto():
return $default(_that.points);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TrackPointUploadDto> points)?  $default,) {final _that = this;
switch (_that) {
case _TripPointsDto() when $default != null:
return $default(_that.points);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripPointsDto implements TripPointsDto {
  const _TripPointsDto({required  List<TrackPointUploadDto> points}): _points = points;
  factory _TripPointsDto.fromJson(Map<String, dynamic> json) => _$TripPointsDtoFromJson(json);

 final  List<TrackPointUploadDto> _points;
@override List<TrackPointUploadDto> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}


/// Create a copy of TripPointsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripPointsDtoCopyWith<_TripPointsDto> get copyWith => __$TripPointsDtoCopyWithImpl<_TripPointsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripPointsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripPointsDto&&const DeepCollectionEquality().equals(other.points, _points));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_points));
}

@override
String toString() {
    return 'TripPointsDto(points: $points)';
}


}

/// @nodoc
abstract mixin class _$TripPointsDtoCopyWith<$Res> implements $TripPointsDtoCopyWith<$Res> {
  factory _$TripPointsDtoCopyWith(_TripPointsDto value, $Res Function(_TripPointsDto) _then) = __$TripPointsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<TrackPointUploadDto> points
});




}
/// @nodoc
class __$TripPointsDtoCopyWithImpl<$Res>
    implements _$TripPointsDtoCopyWith<$Res> {
  __$TripPointsDtoCopyWithImpl(this._self, this._then);

  final _TripPointsDto _self;
  final $Res Function(_TripPointsDto) _then;

/// Create a copy of TripPointsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? points = null,}) {
  return _then(_TripPointsDto(
points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<TrackPointUploadDto>,
  ));
}


}

// dart format on
