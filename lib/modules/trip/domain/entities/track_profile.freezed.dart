// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'track_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpeedSample {

 DateTime get at; double get kmh;
/// Create a copy of SpeedSample
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpeedSampleCopyWith<SpeedSample> get copyWith => _$SpeedSampleCopyWithImpl<SpeedSample>(this as SpeedSample, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpeedSample;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpeedSample&&(identical(other.at, _this.at) || other.at == _this.at)&&(identical(other.kmh, _this.kmh) || other.kmh == _this.kmh));
}


@override
int get hashCode {
  final _this = this as SpeedSample;
  return Object.hash(runtimeType,_this.at,_this.kmh);
}

@override
String toString() {
  final _this = this as SpeedSample;
  return 'SpeedSample(at: ${_this.at}, kmh: ${_this.kmh})';
}


}

/// @nodoc
abstract mixin class $SpeedSampleCopyWith<$Res>  {
  factory $SpeedSampleCopyWith(SpeedSample value, $Res Function(SpeedSample) _then) = _$SpeedSampleCopyWithImpl;
@useResult
$Res call({
 DateTime at, double kmh
});




}
/// @nodoc
class _$SpeedSampleCopyWithImpl<$Res>
    implements $SpeedSampleCopyWith<$Res> {
  _$SpeedSampleCopyWithImpl(this._self, this._then);

  final SpeedSample _self;
  final $Res Function(SpeedSample) _then;

/// Create a copy of SpeedSample
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = null,Object? kmh = null,}) {
  return _then(SpeedSample(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,kmh: null == kmh ? _self.kmh : kmh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SpeedSample].
extension SpeedSamplePatterns on SpeedSample {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpeedSample value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpeedSample() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpeedSample value)  $default,){
final _that = this;
switch (_that) {
case _SpeedSample():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpeedSample value)?  $default,){
final _that = this;
switch (_that) {
case _SpeedSample() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime at,  double kmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpeedSample() when $default != null:
return $default(_that.at,_that.kmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime at,  double kmh)  $default,) {final _that = this;
switch (_that) {
case _SpeedSample():
return $default(_that.at,_that.kmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime at,  double kmh)?  $default,) {final _that = this;
switch (_that) {
case _SpeedSample() when $default != null:
return $default(_that.at,_that.kmh);case _:
  return null;

}
}

}

/// @nodoc


class _SpeedSample implements SpeedSample {
  const _SpeedSample({required this.at, required this.kmh});
  

@override final  DateTime at;
@override final  double kmh;

/// Create a copy of SpeedSample
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpeedSampleCopyWith<_SpeedSample> get copyWith => __$SpeedSampleCopyWithImpl<_SpeedSample>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpeedSample&&(identical(other.at, at) || other.at == at)&&(identical(other.kmh, kmh) || other.kmh == kmh));
}


@override
int get hashCode {
    return Object.hash(runtimeType,at,kmh);
}

@override
String toString() {
    return 'SpeedSample(at: $at, kmh: $kmh)';
}


}

/// @nodoc
abstract mixin class _$SpeedSampleCopyWith<$Res> implements $SpeedSampleCopyWith<$Res> {
  factory _$SpeedSampleCopyWith(_SpeedSample value, $Res Function(_SpeedSample) _then) = __$SpeedSampleCopyWithImpl;
@override @useResult
$Res call({
 DateTime at, double kmh
});




}
/// @nodoc
class __$SpeedSampleCopyWithImpl<$Res>
    implements _$SpeedSampleCopyWith<$Res> {
  __$SpeedSampleCopyWithImpl(this._self, this._then);

  final _SpeedSample _self;
  final $Res Function(_SpeedSample) _then;

/// Create a copy of SpeedSample
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = null,Object? kmh = null,}) {
  return _then(_SpeedSample(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,kmh: null == kmh ? _self.kmh : kmh // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$TrackProfile {

 List<TrackPoint> get route; List<SpeedSample> get speeds;/// Số điểm trước khi rút gọn (gồm cả điểm bị bỏ vì sai số).
 int get originalCount;/// Lớn nhất trong các điểm có tốc độ GPS; `null` khi không có điểm nào.
 double? get maxSpeedKmh;
/// Create a copy of TrackProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackProfileCopyWith<TrackProfile> get copyWith => _$TrackProfileCopyWithImpl<TrackProfile>(this as TrackProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TrackProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackProfile&&const DeepCollectionEquality().equals(other.route, _this.route)&&const DeepCollectionEquality().equals(other.speeds, _this.speeds)&&(identical(other.originalCount, _this.originalCount) || other.originalCount == _this.originalCount)&&(identical(other.maxSpeedKmh, _this.maxSpeedKmh) || other.maxSpeedKmh == _this.maxSpeedKmh));
}


@override
int get hashCode {
  final _this = this as TrackProfile;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.route),const DeepCollectionEquality().hash(_this.speeds),_this.originalCount,_this.maxSpeedKmh);
}

@override
String toString() {
  final _this = this as TrackProfile;
  return 'TrackProfile(route: ${_this.route}, speeds: ${_this.speeds}, originalCount: ${_this.originalCount}, maxSpeedKmh: ${_this.maxSpeedKmh})';
}


}

/// @nodoc
abstract mixin class $TrackProfileCopyWith<$Res>  {
  factory $TrackProfileCopyWith(TrackProfile value, $Res Function(TrackProfile) _then) = _$TrackProfileCopyWithImpl;
@useResult
$Res call({
 List<TrackPoint> route, List<SpeedSample> speeds, int originalCount, double? maxSpeedKmh
});




}
/// @nodoc
class _$TrackProfileCopyWithImpl<$Res>
    implements $TrackProfileCopyWith<$Res> {
  _$TrackProfileCopyWithImpl(this._self, this._then);

  final TrackProfile _self;
  final $Res Function(TrackProfile) _then;

/// Create a copy of TrackProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? route = null,Object? speeds = null,Object? originalCount = null,Object? maxSpeedKmh = freezed,}) {
  return _then(TrackProfile(
route: null == route ? _self.route : route // ignore: cast_nullable_to_non_nullable
as List<TrackPoint>,speeds: null == speeds ? _self.speeds : speeds // ignore: cast_nullable_to_non_nullable
as List<SpeedSample>,originalCount: null == originalCount ? _self.originalCount : originalCount // ignore: cast_nullable_to_non_nullable
as int,maxSpeedKmh: freezed == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackProfile].
extension TrackProfilePatterns on TrackProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackProfile value)  $default,){
final _that = this;
switch (_that) {
case _TrackProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackProfile value)?  $default,){
final _that = this;
switch (_that) {
case _TrackProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TrackPoint> route,  List<SpeedSample> speeds,  int originalCount,  double? maxSpeedKmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackProfile() when $default != null:
return $default(_that.route,_that.speeds,_that.originalCount,_that.maxSpeedKmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TrackPoint> route,  List<SpeedSample> speeds,  int originalCount,  double? maxSpeedKmh)  $default,) {final _that = this;
switch (_that) {
case _TrackProfile():
return $default(_that.route,_that.speeds,_that.originalCount,_that.maxSpeedKmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TrackPoint> route,  List<SpeedSample> speeds,  int originalCount,  double? maxSpeedKmh)?  $default,) {final _that = this;
switch (_that) {
case _TrackProfile() when $default != null:
return $default(_that.route,_that.speeds,_that.originalCount,_that.maxSpeedKmh);case _:
  return null;

}
}

}

/// @nodoc


class _TrackProfile implements TrackProfile {
  const _TrackProfile({required  List<TrackPoint> route, required  List<SpeedSample> speeds, required this.originalCount, this.maxSpeedKmh}): _route = route,_speeds = speeds;
  

 final  List<TrackPoint> _route;
@override List<TrackPoint> get route {
  if (_route is EqualUnmodifiableListView) return _route;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_route);
}

 final  List<SpeedSample> _speeds;
@override List<SpeedSample> get speeds {
  if (_speeds is EqualUnmodifiableListView) return _speeds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_speeds);
}

/// Số điểm trước khi rút gọn (gồm cả điểm bị bỏ vì sai số).
@override final  int originalCount;
/// Lớn nhất trong các điểm có tốc độ GPS; `null` khi không có điểm nào.
@override final  double? maxSpeedKmh;

/// Create a copy of TrackProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackProfileCopyWith<_TrackProfile> get copyWith => __$TrackProfileCopyWithImpl<_TrackProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackProfile&&const DeepCollectionEquality().equals(other.route, _route)&&const DeepCollectionEquality().equals(other.speeds, _speeds)&&(identical(other.originalCount, originalCount) || other.originalCount == originalCount)&&(identical(other.maxSpeedKmh, maxSpeedKmh) || other.maxSpeedKmh == maxSpeedKmh));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_route),const DeepCollectionEquality().hash(_speeds),originalCount,maxSpeedKmh);
}

@override
String toString() {
    return 'TrackProfile(route: $route, speeds: $speeds, originalCount: $originalCount, maxSpeedKmh: $maxSpeedKmh)';
}


}

/// @nodoc
abstract mixin class _$TrackProfileCopyWith<$Res> implements $TrackProfileCopyWith<$Res> {
  factory _$TrackProfileCopyWith(_TrackProfile value, $Res Function(_TrackProfile) _then) = __$TrackProfileCopyWithImpl;
@override @useResult
$Res call({
 List<TrackPoint> route, List<SpeedSample> speeds, int originalCount, double? maxSpeedKmh
});




}
/// @nodoc
class __$TrackProfileCopyWithImpl<$Res>
    implements _$TrackProfileCopyWith<$Res> {
  __$TrackProfileCopyWithImpl(this._self, this._then);

  final _TrackProfile _self;
  final $Res Function(_TrackProfile) _then;

/// Create a copy of TrackProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? route = null,Object? speeds = null,Object? originalCount = null,Object? maxSpeedKmh = freezed,}) {
  return _then(_TrackProfile(
route: null == route ? _self._route : route // ignore: cast_nullable_to_non_nullable
as List<TrackPoint>,speeds: null == speeds ? _self._speeds : speeds // ignore: cast_nullable_to_non_nullable
as List<SpeedSample>,originalCount: null == originalCount ? _self.originalCount : originalCount // ignore: cast_nullable_to_non_nullable
as int,maxSpeedKmh: freezed == maxSpeedKmh ? _self.maxSpeedKmh : maxSpeedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
