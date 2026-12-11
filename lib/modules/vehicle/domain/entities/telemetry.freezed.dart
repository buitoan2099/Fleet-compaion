// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'telemetry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Telemetry {

 double? get speedKmh; int? get rpm;/// 0–100.
 double? get fuelPercent; double? get coolantC;/// Mã lỗi động cơ (SAE J2012), vd `P0301`. Rỗng = không có lỗi.
 List<String> get dtcCodes; DateTime get readAt;
/// Create a copy of Telemetry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TelemetryCopyWith<Telemetry> get copyWith => _$TelemetryCopyWithImpl<Telemetry>(this as Telemetry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Telemetry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Telemetry&&(identical(other.speedKmh, _this.speedKmh) || other.speedKmh == _this.speedKmh)&&(identical(other.rpm, _this.rpm) || other.rpm == _this.rpm)&&(identical(other.fuelPercent, _this.fuelPercent) || other.fuelPercent == _this.fuelPercent)&&(identical(other.coolantC, _this.coolantC) || other.coolantC == _this.coolantC)&&const DeepCollectionEquality().equals(other.dtcCodes, _this.dtcCodes)&&(identical(other.readAt, _this.readAt) || other.readAt == _this.readAt));
}


@override
int get hashCode {
  final _this = this as Telemetry;
  return Object.hash(runtimeType,_this.speedKmh,_this.rpm,_this.fuelPercent,_this.coolantC,const DeepCollectionEquality().hash(_this.dtcCodes),_this.readAt);
}

@override
String toString() {
  final _this = this as Telemetry;
  return 'Telemetry(speedKmh: ${_this.speedKmh}, rpm: ${_this.rpm}, fuelPercent: ${_this.fuelPercent}, coolantC: ${_this.coolantC}, dtcCodes: ${_this.dtcCodes}, readAt: ${_this.readAt})';
}


}

/// @nodoc
abstract mixin class $TelemetryCopyWith<$Res>  {
  factory $TelemetryCopyWith(Telemetry value, $Res Function(Telemetry) _then) = _$TelemetryCopyWithImpl;
@useResult
$Res call({
 double? speedKmh, int? rpm, double? fuelPercent, double? coolantC, List<String> dtcCodes, DateTime readAt
});




}
/// @nodoc
class _$TelemetryCopyWithImpl<$Res>
    implements $TelemetryCopyWith<$Res> {
  _$TelemetryCopyWithImpl(this._self, this._then);

  final Telemetry _self;
  final $Res Function(Telemetry) _then;

/// Create a copy of Telemetry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speedKmh = freezed,Object? rpm = freezed,Object? fuelPercent = freezed,Object? coolantC = freezed,Object? dtcCodes = null,Object? readAt = null,}) {
  return _then(Telemetry(
speedKmh: freezed == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double?,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as int?,fuelPercent: freezed == fuelPercent ? _self.fuelPercent : fuelPercent // ignore: cast_nullable_to_non_nullable
as double?,coolantC: freezed == coolantC ? _self.coolantC : coolantC // ignore: cast_nullable_to_non_nullable
as double?,dtcCodes: null == dtcCodes ? _self.dtcCodes : dtcCodes // ignore: cast_nullable_to_non_nullable
as List<String>,readAt: null == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Telemetry].
extension TelemetryPatterns on Telemetry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Telemetry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Telemetry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Telemetry value)  $default,){
final _that = this;
switch (_that) {
case _Telemetry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Telemetry value)?  $default,){
final _that = this;
switch (_that) {
case _Telemetry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? speedKmh,  int? rpm,  double? fuelPercent,  double? coolantC,  List<String> dtcCodes,  DateTime readAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Telemetry() when $default != null:
return $default(_that.speedKmh,_that.rpm,_that.fuelPercent,_that.coolantC,_that.dtcCodes,_that.readAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? speedKmh,  int? rpm,  double? fuelPercent,  double? coolantC,  List<String> dtcCodes,  DateTime readAt)  $default,) {final _that = this;
switch (_that) {
case _Telemetry():
return $default(_that.speedKmh,_that.rpm,_that.fuelPercent,_that.coolantC,_that.dtcCodes,_that.readAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? speedKmh,  int? rpm,  double? fuelPercent,  double? coolantC,  List<String> dtcCodes,  DateTime readAt)?  $default,) {final _that = this;
switch (_that) {
case _Telemetry() when $default != null:
return $default(_that.speedKmh,_that.rpm,_that.fuelPercent,_that.coolantC,_that.dtcCodes,_that.readAt);case _:
  return null;

}
}

}

/// @nodoc


class _Telemetry extends Telemetry {
  const _Telemetry({required this.speedKmh, required this.rpm, required this.fuelPercent, required this.coolantC, required  List<String> dtcCodes, required this.readAt}): _dtcCodes = dtcCodes,super._();
  

@override final  double? speedKmh;
@override final  int? rpm;
/// 0–100.
@override final  double? fuelPercent;
@override final  double? coolantC;
/// Mã lỗi động cơ (SAE J2012), vd `P0301`. Rỗng = không có lỗi.
 final  List<String> _dtcCodes;
/// Mã lỗi động cơ (SAE J2012), vd `P0301`. Rỗng = không có lỗi.
@override List<String> get dtcCodes {
  if (_dtcCodes is EqualUnmodifiableListView) return _dtcCodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dtcCodes);
}

@override final  DateTime readAt;

/// Create a copy of Telemetry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TelemetryCopyWith<_Telemetry> get copyWith => __$TelemetryCopyWithImpl<_Telemetry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Telemetry&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.fuelPercent, fuelPercent) || other.fuelPercent == fuelPercent)&&(identical(other.coolantC, coolantC) || other.coolantC == coolantC)&&const DeepCollectionEquality().equals(other.dtcCodes, _dtcCodes)&&(identical(other.readAt, readAt) || other.readAt == readAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,speedKmh,rpm,fuelPercent,coolantC,const DeepCollectionEquality().hash(_dtcCodes),readAt);
}

@override
String toString() {
    return 'Telemetry(speedKmh: $speedKmh, rpm: $rpm, fuelPercent: $fuelPercent, coolantC: $coolantC, dtcCodes: $dtcCodes, readAt: $readAt)';
}


}

/// @nodoc
abstract mixin class _$TelemetryCopyWith<$Res> implements $TelemetryCopyWith<$Res> {
  factory _$TelemetryCopyWith(_Telemetry value, $Res Function(_Telemetry) _then) = __$TelemetryCopyWithImpl;
@override @useResult
$Res call({
 double? speedKmh, int? rpm, double? fuelPercent, double? coolantC, List<String> dtcCodes, DateTime readAt
});




}
/// @nodoc
class __$TelemetryCopyWithImpl<$Res>
    implements _$TelemetryCopyWith<$Res> {
  __$TelemetryCopyWithImpl(this._self, this._then);

  final _Telemetry _self;
  final $Res Function(_Telemetry) _then;

/// Create a copy of Telemetry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speedKmh = freezed,Object? rpm = freezed,Object? fuelPercent = freezed,Object? coolantC = freezed,Object? dtcCodes = null,Object? readAt = null,}) {
  return _then(_Telemetry(
speedKmh: freezed == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double?,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as int?,fuelPercent: freezed == fuelPercent ? _self.fuelPercent : fuelPercent // ignore: cast_nullable_to_non_nullable
as double?,coolantC: freezed == coolantC ? _self.coolantC : coolantC // ignore: cast_nullable_to_non_nullable
as double?,dtcCodes: null == dtcCodes ? _self._dtcCodes : dtcCodes // ignore: cast_nullable_to_non_nullable
as List<String>,readAt: null == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
