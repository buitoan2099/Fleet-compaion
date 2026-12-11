// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Alert {

 String get id; AlertType get type; DateTime get occurredAt; bool get read;/// Người dùng bấm "Đã xử lý" lúc nào; `null` = chưa.
 DateTime? get handledAt;/// Chuyến đang ghi lúc phát hiện (để vẽ đoạn lộ trình quanh thời điểm).
 String? get tripId;/// Sự cố đã ghi nhận từ cảnh báo này (màn Ghi nhận sự cố).
 String? get incidentId;/// Mã lỗi (SAE J2012) với [AlertType.dtc].
 String? get code; double? get fuelPercent; double? get speedKmh;
/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertCopyWith<Alert> get copyWith => _$AlertCopyWithImpl<Alert>(this as Alert, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Alert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Alert&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.read, _this.read) || other.read == _this.read)&&(identical(other.handledAt, _this.handledAt) || other.handledAt == _this.handledAt)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.incidentId, _this.incidentId) || other.incidentId == _this.incidentId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.fuelPercent, _this.fuelPercent) || other.fuelPercent == _this.fuelPercent)&&(identical(other.speedKmh, _this.speedKmh) || other.speedKmh == _this.speedKmh));
}


@override
int get hashCode {
  final _this = this as Alert;
  return Object.hash(runtimeType,_this.id,_this.type,_this.occurredAt,_this.read,_this.handledAt,_this.tripId,_this.incidentId,_this.code,_this.fuelPercent,_this.speedKmh);
}

@override
String toString() {
  final _this = this as Alert;
  return 'Alert(id: ${_this.id}, type: ${_this.type}, occurredAt: ${_this.occurredAt}, read: ${_this.read}, handledAt: ${_this.handledAt}, tripId: ${_this.tripId}, incidentId: ${_this.incidentId}, code: ${_this.code}, fuelPercent: ${_this.fuelPercent}, speedKmh: ${_this.speedKmh})';
}


}

/// @nodoc
abstract mixin class $AlertCopyWith<$Res>  {
  factory $AlertCopyWith(Alert value, $Res Function(Alert) _then) = _$AlertCopyWithImpl;
@useResult
$Res call({
 String id, AlertType type, DateTime occurredAt, bool read, DateTime? handledAt, String? tripId, String? incidentId, String? code, double? fuelPercent, double? speedKmh
});




}
/// @nodoc
class _$AlertCopyWithImpl<$Res>
    implements $AlertCopyWith<$Res> {
  _$AlertCopyWithImpl(this._self, this._then);

  final Alert _self;
  final $Res Function(Alert) _then;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? occurredAt = null,Object? read = null,Object? handledAt = freezed,Object? tripId = freezed,Object? incidentId = freezed,Object? code = freezed,Object? fuelPercent = freezed,Object? speedKmh = freezed,}) {
  return _then(Alert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,handledAt: freezed == handledAt ? _self.handledAt : handledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,incidentId: freezed == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fuelPercent: freezed == fuelPercent ? _self.fuelPercent : fuelPercent // ignore: cast_nullable_to_non_nullable
as double?,speedKmh: freezed == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [Alert].
extension AlertPatterns on Alert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Alert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Alert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Alert value)  $default,){
final _that = this;
switch (_that) {
case _Alert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Alert value)?  $default,){
final _that = this;
switch (_that) {
case _Alert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  AlertType type,  DateTime occurredAt,  bool read,  DateTime? handledAt,  String? tripId,  String? incidentId,  String? code,  double? fuelPercent,  double? speedKmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that.id,_that.type,_that.occurredAt,_that.read,_that.handledAt,_that.tripId,_that.incidentId,_that.code,_that.fuelPercent,_that.speedKmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  AlertType type,  DateTime occurredAt,  bool read,  DateTime? handledAt,  String? tripId,  String? incidentId,  String? code,  double? fuelPercent,  double? speedKmh)  $default,) {final _that = this;
switch (_that) {
case _Alert():
return $default(_that.id,_that.type,_that.occurredAt,_that.read,_that.handledAt,_that.tripId,_that.incidentId,_that.code,_that.fuelPercent,_that.speedKmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  AlertType type,  DateTime occurredAt,  bool read,  DateTime? handledAt,  String? tripId,  String? incidentId,  String? code,  double? fuelPercent,  double? speedKmh)?  $default,) {final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that.id,_that.type,_that.occurredAt,_that.read,_that.handledAt,_that.tripId,_that.incidentId,_that.code,_that.fuelPercent,_that.speedKmh);case _:
  return null;

}
}

}

/// @nodoc


class _Alert implements Alert {
  const _Alert({required this.id, required this.type, required this.occurredAt, this.read = false, this.handledAt, this.tripId, this.incidentId, this.code, this.fuelPercent, this.speedKmh});
  

@override final  String id;
@override final  AlertType type;
@override final  DateTime occurredAt;
@override@JsonKey() final  bool read;
/// Người dùng bấm "Đã xử lý" lúc nào; `null` = chưa.
@override final  DateTime? handledAt;
/// Chuyến đang ghi lúc phát hiện (để vẽ đoạn lộ trình quanh thời điểm).
@override final  String? tripId;
/// Sự cố đã ghi nhận từ cảnh báo này (màn Ghi nhận sự cố).
@override final  String? incidentId;
/// Mã lỗi (SAE J2012) với [AlertType.dtc].
@override final  String? code;
@override final  double? fuelPercent;
@override final  double? speedKmh;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertCopyWith<_Alert> get copyWith => __$AlertCopyWithImpl<_Alert>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Alert&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.read, read) || other.read == read)&&(identical(other.handledAt, handledAt) || other.handledAt == handledAt)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.incidentId, incidentId) || other.incidentId == incidentId)&&(identical(other.code, code) || other.code == code)&&(identical(other.fuelPercent, fuelPercent) || other.fuelPercent == fuelPercent)&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,occurredAt,read,handledAt,tripId,incidentId,code,fuelPercent,speedKmh);
}

@override
String toString() {
    return 'Alert(id: $id, type: $type, occurredAt: $occurredAt, read: $read, handledAt: $handledAt, tripId: $tripId, incidentId: $incidentId, code: $code, fuelPercent: $fuelPercent, speedKmh: $speedKmh)';
}


}

/// @nodoc
abstract mixin class _$AlertCopyWith<$Res> implements $AlertCopyWith<$Res> {
  factory _$AlertCopyWith(_Alert value, $Res Function(_Alert) _then) = __$AlertCopyWithImpl;
@override @useResult
$Res call({
 String id, AlertType type, DateTime occurredAt, bool read, DateTime? handledAt, String? tripId, String? incidentId, String? code, double? fuelPercent, double? speedKmh
});




}
/// @nodoc
class __$AlertCopyWithImpl<$Res>
    implements _$AlertCopyWith<$Res> {
  __$AlertCopyWithImpl(this._self, this._then);

  final _Alert _self;
  final $Res Function(_Alert) _then;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? occurredAt = null,Object? read = null,Object? handledAt = freezed,Object? tripId = freezed,Object? incidentId = freezed,Object? code = freezed,Object? fuelPercent = freezed,Object? speedKmh = freezed,}) {
  return _then(_Alert(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,read: null == read ? _self.read : read // ignore: cast_nullable_to_non_nullable
as bool,handledAt: freezed == handledAt ? _self.handledAt : handledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,incidentId: freezed == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fuelPercent: freezed == fuelPercent ? _self.fuelPercent : fuelPercent // ignore: cast_nullable_to_non_nullable
as double?,speedKmh: freezed == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$AlertDraft {

 AlertType get type;/// Khoá chống lặp: cùng khoá trong cửa sổ chống lặp → không tạo thêm
/// (vd `dtc:P0301`, `lowFuel`).
 String get key; DateTime get occurredAt; String? get tripId; String? get code; double? get fuelPercent; double? get speedKmh;
/// Create a copy of AlertDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertDraftCopyWith<AlertDraft> get copyWith => _$AlertDraftCopyWithImpl<AlertDraft>(this as AlertDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AlertDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlertDraft&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.fuelPercent, _this.fuelPercent) || other.fuelPercent == _this.fuelPercent)&&(identical(other.speedKmh, _this.speedKmh) || other.speedKmh == _this.speedKmh));
}


@override
int get hashCode {
  final _this = this as AlertDraft;
  return Object.hash(runtimeType,_this.type,_this.key,_this.occurredAt,_this.tripId,_this.code,_this.fuelPercent,_this.speedKmh);
}

@override
String toString() {
  final _this = this as AlertDraft;
  return 'AlertDraft(type: ${_this.type}, key: ${_this.key}, occurredAt: ${_this.occurredAt}, tripId: ${_this.tripId}, code: ${_this.code}, fuelPercent: ${_this.fuelPercent}, speedKmh: ${_this.speedKmh})';
}


}

/// @nodoc
abstract mixin class $AlertDraftCopyWith<$Res>  {
  factory $AlertDraftCopyWith(AlertDraft value, $Res Function(AlertDraft) _then) = _$AlertDraftCopyWithImpl;
@useResult
$Res call({
 AlertType type, String key, DateTime occurredAt, String? tripId, String? code, double? fuelPercent, double? speedKmh
});




}
/// @nodoc
class _$AlertDraftCopyWithImpl<$Res>
    implements $AlertDraftCopyWith<$Res> {
  _$AlertDraftCopyWithImpl(this._self, this._then);

  final AlertDraft _self;
  final $Res Function(AlertDraft) _then;

/// Create a copy of AlertDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? key = null,Object? occurredAt = null,Object? tripId = freezed,Object? code = freezed,Object? fuelPercent = freezed,Object? speedKmh = freezed,}) {
  return _then(AlertDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fuelPercent: freezed == fuelPercent ? _self.fuelPercent : fuelPercent // ignore: cast_nullable_to_non_nullable
as double?,speedKmh: freezed == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlertDraft].
extension AlertDraftPatterns on AlertDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlertDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlertDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlertDraft value)  $default,){
final _that = this;
switch (_that) {
case _AlertDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlertDraft value)?  $default,){
final _that = this;
switch (_that) {
case _AlertDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AlertType type,  String key,  DateTime occurredAt,  String? tripId,  String? code,  double? fuelPercent,  double? speedKmh)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlertDraft() when $default != null:
return $default(_that.type,_that.key,_that.occurredAt,_that.tripId,_that.code,_that.fuelPercent,_that.speedKmh);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AlertType type,  String key,  DateTime occurredAt,  String? tripId,  String? code,  double? fuelPercent,  double? speedKmh)  $default,) {final _that = this;
switch (_that) {
case _AlertDraft():
return $default(_that.type,_that.key,_that.occurredAt,_that.tripId,_that.code,_that.fuelPercent,_that.speedKmh);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AlertType type,  String key,  DateTime occurredAt,  String? tripId,  String? code,  double? fuelPercent,  double? speedKmh)?  $default,) {final _that = this;
switch (_that) {
case _AlertDraft() when $default != null:
return $default(_that.type,_that.key,_that.occurredAt,_that.tripId,_that.code,_that.fuelPercent,_that.speedKmh);case _:
  return null;

}
}

}

/// @nodoc


class _AlertDraft implements AlertDraft {
  const _AlertDraft({required this.type, required this.key, required this.occurredAt, this.tripId, this.code, this.fuelPercent, this.speedKmh});
  

@override final  AlertType type;
/// Khoá chống lặp: cùng khoá trong cửa sổ chống lặp → không tạo thêm
/// (vd `dtc:P0301`, `lowFuel`).
@override final  String key;
@override final  DateTime occurredAt;
@override final  String? tripId;
@override final  String? code;
@override final  double? fuelPercent;
@override final  double? speedKmh;

/// Create a copy of AlertDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertDraftCopyWith<_AlertDraft> get copyWith => __$AlertDraftCopyWithImpl<_AlertDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlertDraft&&(identical(other.type, type) || other.type == type)&&(identical(other.key, key) || other.key == key)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.code, code) || other.code == code)&&(identical(other.fuelPercent, fuelPercent) || other.fuelPercent == fuelPercent)&&(identical(other.speedKmh, speedKmh) || other.speedKmh == speedKmh));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,key,occurredAt,tripId,code,fuelPercent,speedKmh);
}

@override
String toString() {
    return 'AlertDraft(type: $type, key: $key, occurredAt: $occurredAt, tripId: $tripId, code: $code, fuelPercent: $fuelPercent, speedKmh: $speedKmh)';
}


}

/// @nodoc
abstract mixin class _$AlertDraftCopyWith<$Res> implements $AlertDraftCopyWith<$Res> {
  factory _$AlertDraftCopyWith(_AlertDraft value, $Res Function(_AlertDraft) _then) = __$AlertDraftCopyWithImpl;
@override @useResult
$Res call({
 AlertType type, String key, DateTime occurredAt, String? tripId, String? code, double? fuelPercent, double? speedKmh
});




}
/// @nodoc
class __$AlertDraftCopyWithImpl<$Res>
    implements _$AlertDraftCopyWith<$Res> {
  __$AlertDraftCopyWithImpl(this._self, this._then);

  final _AlertDraft _self;
  final $Res Function(_AlertDraft) _then;

/// Create a copy of AlertDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? key = null,Object? occurredAt = null,Object? tripId = freezed,Object? code = freezed,Object? fuelPercent = freezed,Object? speedKmh = freezed,}) {
  return _then(_AlertDraft(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fuelPercent: freezed == fuelPercent ? _self.fuelPercent : fuelPercent // ignore: cast_nullable_to_non_nullable
as double?,speedKmh: freezed == speedKmh ? _self.speedKmh : speedKmh // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
