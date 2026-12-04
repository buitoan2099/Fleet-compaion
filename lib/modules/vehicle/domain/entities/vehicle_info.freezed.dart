// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vehicle_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VehicleInfo {

/// Số khung 17 ký tự (ISO 3779).
 String get vin; String get model; String get plate;/// Dung tích bình nhiên liệu (lít).
 double get fuelCapacityL;
/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VehicleInfoCopyWith<VehicleInfo> get copyWith => _$VehicleInfoCopyWithImpl<VehicleInfo>(this as VehicleInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VehicleInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VehicleInfo&&(identical(other.vin, _this.vin) || other.vin == _this.vin)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.plate, _this.plate) || other.plate == _this.plate)&&(identical(other.fuelCapacityL, _this.fuelCapacityL) || other.fuelCapacityL == _this.fuelCapacityL));
}


@override
int get hashCode {
  final _this = this as VehicleInfo;
  return Object.hash(runtimeType,_this.vin,_this.model,_this.plate,_this.fuelCapacityL);
}

@override
String toString() {
  final _this = this as VehicleInfo;
  return 'VehicleInfo(vin: ${_this.vin}, model: ${_this.model}, plate: ${_this.plate}, fuelCapacityL: ${_this.fuelCapacityL})';
}


}

/// @nodoc
abstract mixin class $VehicleInfoCopyWith<$Res>  {
  factory $VehicleInfoCopyWith(VehicleInfo value, $Res Function(VehicleInfo) _then) = _$VehicleInfoCopyWithImpl;
@useResult
$Res call({
 String vin, String model, String plate, double fuelCapacityL
});




}
/// @nodoc
class _$VehicleInfoCopyWithImpl<$Res>
    implements $VehicleInfoCopyWith<$Res> {
  _$VehicleInfoCopyWithImpl(this._self, this._then);

  final VehicleInfo _self;
  final $Res Function(VehicleInfo) _then;

/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vin = null,Object? model = null,Object? plate = null,Object? fuelCapacityL = null,}) {
  return _then(VehicleInfo(
vin: null == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,plate: null == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String,fuelCapacityL: null == fuelCapacityL ? _self.fuelCapacityL : fuelCapacityL // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [VehicleInfo].
extension VehicleInfoPatterns on VehicleInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VehicleInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VehicleInfo value)  $default,){
final _that = this;
switch (_that) {
case _VehicleInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VehicleInfo value)?  $default,){
final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String vin,  String model,  String plate,  double fuelCapacityL)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
return $default(_that.vin,_that.model,_that.plate,_that.fuelCapacityL);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String vin,  String model,  String plate,  double fuelCapacityL)  $default,) {final _that = this;
switch (_that) {
case _VehicleInfo():
return $default(_that.vin,_that.model,_that.plate,_that.fuelCapacityL);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String vin,  String model,  String plate,  double fuelCapacityL)?  $default,) {final _that = this;
switch (_that) {
case _VehicleInfo() when $default != null:
return $default(_that.vin,_that.model,_that.plate,_that.fuelCapacityL);case _:
  return null;

}
}

}

/// @nodoc


class _VehicleInfo implements VehicleInfo {
  const _VehicleInfo({required this.vin, required this.model, required this.plate, required this.fuelCapacityL});
  

/// Số khung 17 ký tự (ISO 3779).
@override final  String vin;
@override final  String model;
@override final  String plate;
/// Dung tích bình nhiên liệu (lít).
@override final  double fuelCapacityL;

/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VehicleInfoCopyWith<_VehicleInfo> get copyWith => __$VehicleInfoCopyWithImpl<_VehicleInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VehicleInfo&&(identical(other.vin, vin) || other.vin == vin)&&(identical(other.model, model) || other.model == model)&&(identical(other.plate, plate) || other.plate == plate)&&(identical(other.fuelCapacityL, fuelCapacityL) || other.fuelCapacityL == fuelCapacityL));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vin,model,plate,fuelCapacityL);
}

@override
String toString() {
    return 'VehicleInfo(vin: $vin, model: $model, plate: $plate, fuelCapacityL: $fuelCapacityL)';
}


}

/// @nodoc
abstract mixin class _$VehicleInfoCopyWith<$Res> implements $VehicleInfoCopyWith<$Res> {
  factory _$VehicleInfoCopyWith(_VehicleInfo value, $Res Function(_VehicleInfo) _then) = __$VehicleInfoCopyWithImpl;
@override @useResult
$Res call({
 String vin, String model, String plate, double fuelCapacityL
});




}
/// @nodoc
class __$VehicleInfoCopyWithImpl<$Res>
    implements _$VehicleInfoCopyWith<$Res> {
  __$VehicleInfoCopyWithImpl(this._self, this._then);

  final _VehicleInfo _self;
  final $Res Function(_VehicleInfo) _then;

/// Create a copy of VehicleInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vin = null,Object? model = null,Object? plate = null,Object? fuelCapacityL = null,}) {
  return _then(_VehicleInfo(
vin: null == vin ? _self.vin : vin // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,plate: null == plate ? _self.plate : plate // ignore: cast_nullable_to_non_nullable
as String,fuelCapacityL: null == fuelCapacityL ? _self.fuelCapacityL : fuelCapacityL // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
