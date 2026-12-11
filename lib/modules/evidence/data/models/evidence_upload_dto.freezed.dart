// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evidence_upload_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateUploadDto {

 String get incidentId; String get fileName; int get size;/// Hex thường, 64 ký tự – server so khi `complete`.
 String get sha256; String get mime;
/// Create a copy of CreateUploadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateUploadDtoCopyWith<CreateUploadDto> get copyWith => _$CreateUploadDtoCopyWithImpl<CreateUploadDto>(this as CreateUploadDto, _$identity);

  /// Serializes this CreateUploadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateUploadDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateUploadDto&&(identical(other.incidentId, _this.incidentId) || other.incidentId == _this.incidentId)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.sha256, _this.sha256) || other.sha256 == _this.sha256)&&(identical(other.mime, _this.mime) || other.mime == _this.mime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateUploadDto;
  return Object.hash(runtimeType,_this.incidentId,_this.fileName,_this.size,_this.sha256,_this.mime);
}

@override
String toString() {
  final _this = this as CreateUploadDto;
  return 'CreateUploadDto(incidentId: ${_this.incidentId}, fileName: ${_this.fileName}, size: ${_this.size}, sha256: ${_this.sha256}, mime: ${_this.mime})';
}


}

/// @nodoc
abstract mixin class $CreateUploadDtoCopyWith<$Res>  {
  factory $CreateUploadDtoCopyWith(CreateUploadDto value, $Res Function(CreateUploadDto) _then) = _$CreateUploadDtoCopyWithImpl;
@useResult
$Res call({
 String incidentId, String fileName, int size, String sha256, String mime
});




}
/// @nodoc
class _$CreateUploadDtoCopyWithImpl<$Res>
    implements $CreateUploadDtoCopyWith<$Res> {
  _$CreateUploadDtoCopyWithImpl(this._self, this._then);

  final CreateUploadDto _self;
  final $Res Function(CreateUploadDto) _then;

/// Create a copy of CreateUploadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? incidentId = null,Object? fileName = null,Object? size = null,Object? sha256 = null,Object? mime = null,}) {
  return _then(CreateUploadDto(
incidentId: null == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,mime: null == mime ? _self.mime : mime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateUploadDto].
extension CreateUploadDtoPatterns on CreateUploadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateUploadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateUploadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateUploadDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateUploadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateUploadDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateUploadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String incidentId,  String fileName,  int size,  String sha256,  String mime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateUploadDto() when $default != null:
return $default(_that.incidentId,_that.fileName,_that.size,_that.sha256,_that.mime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String incidentId,  String fileName,  int size,  String sha256,  String mime)  $default,) {final _that = this;
switch (_that) {
case _CreateUploadDto():
return $default(_that.incidentId,_that.fileName,_that.size,_that.sha256,_that.mime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String incidentId,  String fileName,  int size,  String sha256,  String mime)?  $default,) {final _that = this;
switch (_that) {
case _CreateUploadDto() when $default != null:
return $default(_that.incidentId,_that.fileName,_that.size,_that.sha256,_that.mime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateUploadDto implements CreateUploadDto {
  const _CreateUploadDto({required this.incidentId, required this.fileName, required this.size, required this.sha256, required this.mime});
  factory _CreateUploadDto.fromJson(Map<String, dynamic> json) => _$CreateUploadDtoFromJson(json);

@override final  String incidentId;
@override final  String fileName;
@override final  int size;
/// Hex thường, 64 ký tự – server so khi `complete`.
@override final  String sha256;
@override final  String mime;

/// Create a copy of CreateUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateUploadDtoCopyWith<_CreateUploadDto> get copyWith => __$CreateUploadDtoCopyWithImpl<_CreateUploadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateUploadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateUploadDto&&(identical(other.incidentId, incidentId) || other.incidentId == incidentId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.size, size) || other.size == size)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.mime, mime) || other.mime == mime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,incidentId,fileName,size,sha256,mime);
}

@override
String toString() {
    return 'CreateUploadDto(incidentId: $incidentId, fileName: $fileName, size: $size, sha256: $sha256, mime: $mime)';
}


}

/// @nodoc
abstract mixin class _$CreateUploadDtoCopyWith<$Res> implements $CreateUploadDtoCopyWith<$Res> {
  factory _$CreateUploadDtoCopyWith(_CreateUploadDto value, $Res Function(_CreateUploadDto) _then) = __$CreateUploadDtoCopyWithImpl;
@override @useResult
$Res call({
 String incidentId, String fileName, int size, String sha256, String mime
});




}
/// @nodoc
class __$CreateUploadDtoCopyWithImpl<$Res>
    implements _$CreateUploadDtoCopyWith<$Res> {
  __$CreateUploadDtoCopyWithImpl(this._self, this._then);

  final _CreateUploadDto _self;
  final $Res Function(_CreateUploadDto) _then;

/// Create a copy of CreateUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? incidentId = null,Object? fileName = null,Object? size = null,Object? sha256 = null,Object? mime = null,}) {
  return _then(_CreateUploadDto(
incidentId: null == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,mime: null == mime ? _self.mime : mime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$UploadSessionDto {

 String get uploadId;/// Số byte server đã có – bước sau gửi tiếp từ đây.
 int get offset;/// Kích thước chunk server đề xuất.
 int get chunkSize;/// `uploading` / `verified`.
 String get state;
/// Create a copy of UploadSessionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadSessionDtoCopyWith<UploadSessionDto> get copyWith => _$UploadSessionDtoCopyWithImpl<UploadSessionDto>(this as UploadSessionDto, _$identity);

  /// Serializes this UploadSessionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UploadSessionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadSessionDto&&(identical(other.uploadId, _this.uploadId) || other.uploadId == _this.uploadId)&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.chunkSize, _this.chunkSize) || other.chunkSize == _this.chunkSize)&&(identical(other.state, _this.state) || other.state == _this.state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UploadSessionDto;
  return Object.hash(runtimeType,_this.uploadId,_this.offset,_this.chunkSize,_this.state);
}

@override
String toString() {
  final _this = this as UploadSessionDto;
  return 'UploadSessionDto(uploadId: ${_this.uploadId}, offset: ${_this.offset}, chunkSize: ${_this.chunkSize}, state: ${_this.state})';
}


}

/// @nodoc
abstract mixin class $UploadSessionDtoCopyWith<$Res>  {
  factory $UploadSessionDtoCopyWith(UploadSessionDto value, $Res Function(UploadSessionDto) _then) = _$UploadSessionDtoCopyWithImpl;
@useResult
$Res call({
 String uploadId, int offset, int chunkSize, String state
});




}
/// @nodoc
class _$UploadSessionDtoCopyWithImpl<$Res>
    implements $UploadSessionDtoCopyWith<$Res> {
  _$UploadSessionDtoCopyWithImpl(this._self, this._then);

  final UploadSessionDto _self;
  final $Res Function(UploadSessionDto) _then;

/// Create a copy of UploadSessionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadId = null,Object? offset = null,Object? chunkSize = null,Object? state = null,}) {
  return _then(UploadSessionDto(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,chunkSize: null == chunkSize ? _self.chunkSize : chunkSize // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadSessionDto].
extension UploadSessionDtoPatterns on UploadSessionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadSessionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadSessionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadSessionDto value)  $default,){
final _that = this;
switch (_that) {
case _UploadSessionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadSessionDto value)?  $default,){
final _that = this;
switch (_that) {
case _UploadSessionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uploadId,  int offset,  int chunkSize,  String state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadSessionDto() when $default != null:
return $default(_that.uploadId,_that.offset,_that.chunkSize,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uploadId,  int offset,  int chunkSize,  String state)  $default,) {final _that = this;
switch (_that) {
case _UploadSessionDto():
return $default(_that.uploadId,_that.offset,_that.chunkSize,_that.state);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uploadId,  int offset,  int chunkSize,  String state)?  $default,) {final _that = this;
switch (_that) {
case _UploadSessionDto() when $default != null:
return $default(_that.uploadId,_that.offset,_that.chunkSize,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UploadSessionDto implements UploadSessionDto {
  const _UploadSessionDto({required this.uploadId, required this.offset, required this.chunkSize, required this.state});
  factory _UploadSessionDto.fromJson(Map<String, dynamic> json) => _$UploadSessionDtoFromJson(json);

@override final  String uploadId;
/// Số byte server đã có – bước sau gửi tiếp từ đây.
@override final  int offset;
/// Kích thước chunk server đề xuất.
@override final  int chunkSize;
/// `uploading` / `verified`.
@override final  String state;

/// Create a copy of UploadSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadSessionDtoCopyWith<_UploadSessionDto> get copyWith => __$UploadSessionDtoCopyWithImpl<_UploadSessionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UploadSessionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadSessionDto&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.chunkSize, chunkSize) || other.chunkSize == chunkSize)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uploadId,offset,chunkSize,state);
}

@override
String toString() {
    return 'UploadSessionDto(uploadId: $uploadId, offset: $offset, chunkSize: $chunkSize, state: $state)';
}


}

/// @nodoc
abstract mixin class _$UploadSessionDtoCopyWith<$Res> implements $UploadSessionDtoCopyWith<$Res> {
  factory _$UploadSessionDtoCopyWith(_UploadSessionDto value, $Res Function(_UploadSessionDto) _then) = __$UploadSessionDtoCopyWithImpl;
@override @useResult
$Res call({
 String uploadId, int offset, int chunkSize, String state
});




}
/// @nodoc
class __$UploadSessionDtoCopyWithImpl<$Res>
    implements _$UploadSessionDtoCopyWith<$Res> {
  __$UploadSessionDtoCopyWithImpl(this._self, this._then);

  final _UploadSessionDto _self;
  final $Res Function(_UploadSessionDto) _then;

/// Create a copy of UploadSessionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadId = null,Object? offset = null,Object? chunkSize = null,Object? state = null,}) {
  return _then(_UploadSessionDto(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,chunkSize: null == chunkSize ? _self.chunkSize : chunkSize // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$IncidentUploadDto {

/// `dtc` / `lowFuel` / `other`.
 String get type; DateTime get occurredAt; String? get tripId; String get note; double? get lat; double? get lng;
/// Create a copy of IncidentUploadDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncidentUploadDtoCopyWith<IncidentUploadDto> get copyWith => _$IncidentUploadDtoCopyWithImpl<IncidentUploadDto>(this as IncidentUploadDto, _$identity);

  /// Serializes this IncidentUploadDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IncidentUploadDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncidentUploadDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IncidentUploadDto;
  return Object.hash(runtimeType,_this.type,_this.occurredAt,_this.tripId,_this.note,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as IncidentUploadDto;
  return 'IncidentUploadDto(type: ${_this.type}, occurredAt: ${_this.occurredAt}, tripId: ${_this.tripId}, note: ${_this.note}, lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $IncidentUploadDtoCopyWith<$Res>  {
  factory $IncidentUploadDtoCopyWith(IncidentUploadDto value, $Res Function(IncidentUploadDto) _then) = _$IncidentUploadDtoCopyWithImpl;
@useResult
$Res call({
 String type, DateTime occurredAt, String? tripId, String note, double? lat, double? lng
});




}
/// @nodoc
class _$IncidentUploadDtoCopyWithImpl<$Res>
    implements $IncidentUploadDtoCopyWith<$Res> {
  _$IncidentUploadDtoCopyWithImpl(this._self, this._then);

  final IncidentUploadDto _self;
  final $Res Function(IncidentUploadDto) _then;

/// Create a copy of IncidentUploadDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? occurredAt = null,Object? tripId = freezed,Object? note = null,Object? lat = freezed,Object? lng = freezed,}) {
  return _then(IncidentUploadDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [IncidentUploadDto].
extension IncidentUploadDtoPatterns on IncidentUploadDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncidentUploadDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncidentUploadDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncidentUploadDto value)  $default,){
final _that = this;
switch (_that) {
case _IncidentUploadDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncidentUploadDto value)?  $default,){
final _that = this;
switch (_that) {
case _IncidentUploadDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  DateTime occurredAt,  String? tripId,  String note,  double? lat,  double? lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncidentUploadDto() when $default != null:
return $default(_that.type,_that.occurredAt,_that.tripId,_that.note,_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  DateTime occurredAt,  String? tripId,  String note,  double? lat,  double? lng)  $default,) {final _that = this;
switch (_that) {
case _IncidentUploadDto():
return $default(_that.type,_that.occurredAt,_that.tripId,_that.note,_that.lat,_that.lng);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  DateTime occurredAt,  String? tripId,  String note,  double? lat,  double? lng)?  $default,) {final _that = this;
switch (_that) {
case _IncidentUploadDto() when $default != null:
return $default(_that.type,_that.occurredAt,_that.tripId,_that.note,_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IncidentUploadDto implements IncidentUploadDto {
  const _IncidentUploadDto({required this.type, required this.occurredAt, this.tripId, this.note = '', this.lat, this.lng});
  factory _IncidentUploadDto.fromJson(Map<String, dynamic> json) => _$IncidentUploadDtoFromJson(json);

/// `dtc` / `lowFuel` / `other`.
@override final  String type;
@override final  DateTime occurredAt;
@override final  String? tripId;
@override@JsonKey() final  String note;
@override final  double? lat;
@override final  double? lng;

/// Create a copy of IncidentUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncidentUploadDtoCopyWith<_IncidentUploadDto> get copyWith => __$IncidentUploadDtoCopyWithImpl<_IncidentUploadDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IncidentUploadDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncidentUploadDto&&(identical(other.type, type) || other.type == type)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.note, note) || other.note == note)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,occurredAt,tripId,note,lat,lng);
}

@override
String toString() {
    return 'IncidentUploadDto(type: $type, occurredAt: $occurredAt, tripId: $tripId, note: $note, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$IncidentUploadDtoCopyWith<$Res> implements $IncidentUploadDtoCopyWith<$Res> {
  factory _$IncidentUploadDtoCopyWith(_IncidentUploadDto value, $Res Function(_IncidentUploadDto) _then) = __$IncidentUploadDtoCopyWithImpl;
@override @useResult
$Res call({
 String type, DateTime occurredAt, String? tripId, String note, double? lat, double? lng
});




}
/// @nodoc
class __$IncidentUploadDtoCopyWithImpl<$Res>
    implements _$IncidentUploadDtoCopyWith<$Res> {
  __$IncidentUploadDtoCopyWithImpl(this._self, this._then);

  final _IncidentUploadDto _self;
  final $Res Function(_IncidentUploadDto) _then;

/// Create a copy of IncidentUploadDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? occurredAt = null,Object? tripId = freezed,Object? note = null,Object? lat = freezed,Object? lng = freezed,}) {
  return _then(_IncidentUploadDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$ServerEvidenceDto {

 String get uploadId; String get sha256; int get size;
/// Create a copy of ServerEvidenceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerEvidenceDtoCopyWith<ServerEvidenceDto> get copyWith => _$ServerEvidenceDtoCopyWithImpl<ServerEvidenceDto>(this as ServerEvidenceDto, _$identity);

  /// Serializes this ServerEvidenceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerEvidenceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerEvidenceDto&&(identical(other.uploadId, _this.uploadId) || other.uploadId == _this.uploadId)&&(identical(other.sha256, _this.sha256) || other.sha256 == _this.sha256)&&(identical(other.size, _this.size) || other.size == _this.size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerEvidenceDto;
  return Object.hash(runtimeType,_this.uploadId,_this.sha256,_this.size);
}

@override
String toString() {
  final _this = this as ServerEvidenceDto;
  return 'ServerEvidenceDto(uploadId: ${_this.uploadId}, sha256: ${_this.sha256}, size: ${_this.size})';
}


}

/// @nodoc
abstract mixin class $ServerEvidenceDtoCopyWith<$Res>  {
  factory $ServerEvidenceDtoCopyWith(ServerEvidenceDto value, $Res Function(ServerEvidenceDto) _then) = _$ServerEvidenceDtoCopyWithImpl;
@useResult
$Res call({
 String uploadId, String sha256, int size
});




}
/// @nodoc
class _$ServerEvidenceDtoCopyWithImpl<$Res>
    implements $ServerEvidenceDtoCopyWith<$Res> {
  _$ServerEvidenceDtoCopyWithImpl(this._self, this._then);

  final ServerEvidenceDto _self;
  final $Res Function(ServerEvidenceDto) _then;

/// Create a copy of ServerEvidenceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uploadId = null,Object? sha256 = null,Object? size = null,}) {
  return _then(ServerEvidenceDto(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerEvidenceDto].
extension ServerEvidenceDtoPatterns on ServerEvidenceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerEvidenceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerEvidenceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerEvidenceDto value)  $default,){
final _that = this;
switch (_that) {
case _ServerEvidenceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerEvidenceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ServerEvidenceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String uploadId,  String sha256,  int size)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerEvidenceDto() when $default != null:
return $default(_that.uploadId,_that.sha256,_that.size);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String uploadId,  String sha256,  int size)  $default,) {final _that = this;
switch (_that) {
case _ServerEvidenceDto():
return $default(_that.uploadId,_that.sha256,_that.size);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String uploadId,  String sha256,  int size)?  $default,) {final _that = this;
switch (_that) {
case _ServerEvidenceDto() when $default != null:
return $default(_that.uploadId,_that.sha256,_that.size);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerEvidenceDto implements ServerEvidenceDto {
  const _ServerEvidenceDto({required this.uploadId, required this.sha256, required this.size});
  factory _ServerEvidenceDto.fromJson(Map<String, dynamic> json) => _$ServerEvidenceDtoFromJson(json);

@override final  String uploadId;
@override final  String sha256;
@override final  int size;

/// Create a copy of ServerEvidenceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerEvidenceDtoCopyWith<_ServerEvidenceDto> get copyWith => __$ServerEvidenceDtoCopyWithImpl<_ServerEvidenceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerEvidenceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerEvidenceDto&&(identical(other.uploadId, uploadId) || other.uploadId == uploadId)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.size, size) || other.size == size));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,uploadId,sha256,size);
}

@override
String toString() {
    return 'ServerEvidenceDto(uploadId: $uploadId, sha256: $sha256, size: $size)';
}


}

/// @nodoc
abstract mixin class _$ServerEvidenceDtoCopyWith<$Res> implements $ServerEvidenceDtoCopyWith<$Res> {
  factory _$ServerEvidenceDtoCopyWith(_ServerEvidenceDto value, $Res Function(_ServerEvidenceDto) _then) = __$ServerEvidenceDtoCopyWithImpl;
@override @useResult
$Res call({
 String uploadId, String sha256, int size
});




}
/// @nodoc
class __$ServerEvidenceDtoCopyWithImpl<$Res>
    implements _$ServerEvidenceDtoCopyWith<$Res> {
  __$ServerEvidenceDtoCopyWithImpl(this._self, this._then);

  final _ServerEvidenceDto _self;
  final $Res Function(_ServerEvidenceDto) _then;

/// Create a copy of ServerEvidenceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uploadId = null,Object? sha256 = null,Object? size = null,}) {
  return _then(_ServerEvidenceDto(
uploadId: null == uploadId ? _self.uploadId : uploadId // ignore: cast_nullable_to_non_nullable
as String,sha256: null == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ServerIncidentDto {

 String get id; List<ServerEvidenceDto> get evidence;
/// Create a copy of ServerIncidentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerIncidentDtoCopyWith<ServerIncidentDto> get copyWith => _$ServerIncidentDtoCopyWithImpl<ServerIncidentDto>(this as ServerIncidentDto, _$identity);

  /// Serializes this ServerIncidentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerIncidentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerIncidentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.evidence, _this.evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerIncidentDto;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.evidence));
}

@override
String toString() {
  final _this = this as ServerIncidentDto;
  return 'ServerIncidentDto(id: ${_this.id}, evidence: ${_this.evidence})';
}


}

/// @nodoc
abstract mixin class $ServerIncidentDtoCopyWith<$Res>  {
  factory $ServerIncidentDtoCopyWith(ServerIncidentDto value, $Res Function(ServerIncidentDto) _then) = _$ServerIncidentDtoCopyWithImpl;
@useResult
$Res call({
 String id, List<ServerEvidenceDto> evidence
});




}
/// @nodoc
class _$ServerIncidentDtoCopyWithImpl<$Res>
    implements $ServerIncidentDtoCopyWith<$Res> {
  _$ServerIncidentDtoCopyWithImpl(this._self, this._then);

  final ServerIncidentDto _self;
  final $Res Function(ServerIncidentDto) _then;

/// Create a copy of ServerIncidentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? evidence = null,}) {
  return _then(ServerIncidentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as List<ServerEvidenceDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerIncidentDto].
extension ServerIncidentDtoPatterns on ServerIncidentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerIncidentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerIncidentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerIncidentDto value)  $default,){
final _that = this;
switch (_that) {
case _ServerIncidentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerIncidentDto value)?  $default,){
final _that = this;
switch (_that) {
case _ServerIncidentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<ServerEvidenceDto> evidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerIncidentDto() when $default != null:
return $default(_that.id,_that.evidence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<ServerEvidenceDto> evidence)  $default,) {final _that = this;
switch (_that) {
case _ServerIncidentDto():
return $default(_that.id,_that.evidence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<ServerEvidenceDto> evidence)?  $default,) {final _that = this;
switch (_that) {
case _ServerIncidentDto() when $default != null:
return $default(_that.id,_that.evidence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerIncidentDto implements ServerIncidentDto {
  const _ServerIncidentDto({required this.id,  List<ServerEvidenceDto> evidence = const <ServerEvidenceDto>[]}): _evidence = evidence;
  factory _ServerIncidentDto.fromJson(Map<String, dynamic> json) => _$ServerIncidentDtoFromJson(json);

@override final  String id;
 final  List<ServerEvidenceDto> _evidence;
@override@JsonKey() List<ServerEvidenceDto> get evidence {
  if (_evidence is EqualUnmodifiableListView) return _evidence;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_evidence);
}


/// Create a copy of ServerIncidentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerIncidentDtoCopyWith<_ServerIncidentDto> get copyWith => __$ServerIncidentDtoCopyWithImpl<_ServerIncidentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerIncidentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerIncidentDto&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.evidence, _evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_evidence));
}

@override
String toString() {
    return 'ServerIncidentDto(id: $id, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class _$ServerIncidentDtoCopyWith<$Res> implements $ServerIncidentDtoCopyWith<$Res> {
  factory _$ServerIncidentDtoCopyWith(_ServerIncidentDto value, $Res Function(_ServerIncidentDto) _then) = __$ServerIncidentDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, List<ServerEvidenceDto> evidence
});




}
/// @nodoc
class __$ServerIncidentDtoCopyWithImpl<$Res>
    implements _$ServerIncidentDtoCopyWith<$Res> {
  __$ServerIncidentDtoCopyWithImpl(this._self, this._then);

  final _ServerIncidentDto _self;
  final $Res Function(_ServerIncidentDto) _then;

/// Create a copy of ServerIncidentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? evidence = null,}) {
  return _then(_ServerIncidentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,evidence: null == evidence ? _self._evidence : evidence // ignore: cast_nullable_to_non_nullable
as List<ServerEvidenceDto>,
  ));
}


}

// dart format on
