// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'evidence.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Evidence {

 String get id; String get incidentId; String get fileName; EvidenceKind get kind; int get sizeBytes; EvidenceState get state; int get uploadedBytes; DateTime get createdAt; String? get sha256;/// Đường dẫn **tuyệt đối** đã resolve (để UI hiện ảnh) – repository tính
/// khi đọc, không lưu (Drift chỉ giữ đường dẫn tương đối).
 String? get localPath;
/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EvidenceCopyWith<Evidence> get copyWith => _$EvidenceCopyWithImpl<Evidence>(this as Evidence, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Evidence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Evidence&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.incidentId, _this.incidentId) || other.incidentId == _this.incidentId)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.uploadedBytes, _this.uploadedBytes) || other.uploadedBytes == _this.uploadedBytes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.sha256, _this.sha256) || other.sha256 == _this.sha256)&&(identical(other.localPath, _this.localPath) || other.localPath == _this.localPath));
}


@override
int get hashCode {
  final _this = this as Evidence;
  return Object.hash(runtimeType,_this.id,_this.incidentId,_this.fileName,_this.kind,_this.sizeBytes,_this.state,_this.uploadedBytes,_this.createdAt,_this.sha256,_this.localPath);
}

@override
String toString() {
  final _this = this as Evidence;
  return 'Evidence(id: ${_this.id}, incidentId: ${_this.incidentId}, fileName: ${_this.fileName}, kind: ${_this.kind}, sizeBytes: ${_this.sizeBytes}, state: ${_this.state}, uploadedBytes: ${_this.uploadedBytes}, createdAt: ${_this.createdAt}, sha256: ${_this.sha256}, localPath: ${_this.localPath})';
}


}

/// @nodoc
abstract mixin class $EvidenceCopyWith<$Res>  {
  factory $EvidenceCopyWith(Evidence value, $Res Function(Evidence) _then) = _$EvidenceCopyWithImpl;
@useResult
$Res call({
 String id, String incidentId, String fileName, EvidenceKind kind, int sizeBytes, EvidenceState state, int uploadedBytes, DateTime createdAt, String? sha256, String? localPath
});




}
/// @nodoc
class _$EvidenceCopyWithImpl<$Res>
    implements $EvidenceCopyWith<$Res> {
  _$EvidenceCopyWithImpl(this._self, this._then);

  final Evidence _self;
  final $Res Function(Evidence) _then;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? incidentId = null,Object? fileName = null,Object? kind = null,Object? sizeBytes = null,Object? state = null,Object? uploadedBytes = null,Object? createdAt = null,Object? sha256 = freezed,Object? localPath = freezed,}) {
  return _then(Evidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,incidentId: null == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EvidenceKind,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as EvidenceState,uploadedBytes: null == uploadedBytes ? _self.uploadedBytes : uploadedBytes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,sha256: freezed == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String?,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Evidence].
extension EvidencePatterns on Evidence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Evidence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Evidence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Evidence value)  $default,){
final _that = this;
switch (_that) {
case _Evidence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Evidence value)?  $default,){
final _that = this;
switch (_that) {
case _Evidence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String incidentId,  String fileName,  EvidenceKind kind,  int sizeBytes,  EvidenceState state,  int uploadedBytes,  DateTime createdAt,  String? sha256,  String? localPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Evidence() when $default != null:
return $default(_that.id,_that.incidentId,_that.fileName,_that.kind,_that.sizeBytes,_that.state,_that.uploadedBytes,_that.createdAt,_that.sha256,_that.localPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String incidentId,  String fileName,  EvidenceKind kind,  int sizeBytes,  EvidenceState state,  int uploadedBytes,  DateTime createdAt,  String? sha256,  String? localPath)  $default,) {final _that = this;
switch (_that) {
case _Evidence():
return $default(_that.id,_that.incidentId,_that.fileName,_that.kind,_that.sizeBytes,_that.state,_that.uploadedBytes,_that.createdAt,_that.sha256,_that.localPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String incidentId,  String fileName,  EvidenceKind kind,  int sizeBytes,  EvidenceState state,  int uploadedBytes,  DateTime createdAt,  String? sha256,  String? localPath)?  $default,) {final _that = this;
switch (_that) {
case _Evidence() when $default != null:
return $default(_that.id,_that.incidentId,_that.fileName,_that.kind,_that.sizeBytes,_that.state,_that.uploadedBytes,_that.createdAt,_that.sha256,_that.localPath);case _:
  return null;

}
}

}

/// @nodoc


class _Evidence extends Evidence {
  const _Evidence({required this.id, required this.incidentId, required this.fileName, required this.kind, required this.sizeBytes, required this.state, required this.uploadedBytes, required this.createdAt, this.sha256, this.localPath}): super._();
  

@override final  String id;
@override final  String incidentId;
@override final  String fileName;
@override final  EvidenceKind kind;
@override final  int sizeBytes;
@override final  EvidenceState state;
@override final  int uploadedBytes;
@override final  DateTime createdAt;
@override final  String? sha256;
/// Đường dẫn **tuyệt đối** đã resolve (để UI hiện ảnh) – repository tính
/// khi đọc, không lưu (Drift chỉ giữ đường dẫn tương đối).
@override final  String? localPath;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EvidenceCopyWith<_Evidence> get copyWith => __$EvidenceCopyWithImpl<_Evidence>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Evidence&&(identical(other.id, id) || other.id == id)&&(identical(other.incidentId, incidentId) || other.incidentId == incidentId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.state, state) || other.state == state)&&(identical(other.uploadedBytes, uploadedBytes) || other.uploadedBytes == uploadedBytes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.sha256, sha256) || other.sha256 == sha256)&&(identical(other.localPath, localPath) || other.localPath == localPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,incidentId,fileName,kind,sizeBytes,state,uploadedBytes,createdAt,sha256,localPath);
}

@override
String toString() {
    return 'Evidence(id: $id, incidentId: $incidentId, fileName: $fileName, kind: $kind, sizeBytes: $sizeBytes, state: $state, uploadedBytes: $uploadedBytes, createdAt: $createdAt, sha256: $sha256, localPath: $localPath)';
}


}

/// @nodoc
abstract mixin class _$EvidenceCopyWith<$Res> implements $EvidenceCopyWith<$Res> {
  factory _$EvidenceCopyWith(_Evidence value, $Res Function(_Evidence) _then) = __$EvidenceCopyWithImpl;
@override @useResult
$Res call({
 String id, String incidentId, String fileName, EvidenceKind kind, int sizeBytes, EvidenceState state, int uploadedBytes, DateTime createdAt, String? sha256, String? localPath
});




}
/// @nodoc
class __$EvidenceCopyWithImpl<$Res>
    implements _$EvidenceCopyWith<$Res> {
  __$EvidenceCopyWithImpl(this._self, this._then);

  final _Evidence _self;
  final $Res Function(_Evidence) _then;

/// Create a copy of Evidence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? incidentId = null,Object? fileName = null,Object? kind = null,Object? sizeBytes = null,Object? state = null,Object? uploadedBytes = null,Object? createdAt = null,Object? sha256 = freezed,Object? localPath = freezed,}) {
  return _then(_Evidence(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,incidentId: null == incidentId ? _self.incidentId : incidentId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as EvidenceKind,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as EvidenceState,uploadedBytes: null == uploadedBytes ? _self.uploadedBytes : uploadedBytes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,sha256: freezed == sha256 ? _self.sha256 : sha256 // ignore: cast_nullable_to_non_nullable
as String?,localPath: freezed == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$UploadSummary {

/// `hashing` / `hashed` / `uploading`.
 int get activeCount;/// `mismatch` / `missingFile`.
 int get errorCount; int get uploadedBytes; int get totalBytes;/// Sự cố có file đang tải (hoặc lỗi) gần nhất – nút nổi mở màn Ghi nhận sự cố của nó.
 String? get latestIncidentId;
/// Create a copy of UploadSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UploadSummaryCopyWith<UploadSummary> get copyWith => _$UploadSummaryCopyWithImpl<UploadSummary>(this as UploadSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UploadSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UploadSummary&&(identical(other.activeCount, _this.activeCount) || other.activeCount == _this.activeCount)&&(identical(other.errorCount, _this.errorCount) || other.errorCount == _this.errorCount)&&(identical(other.uploadedBytes, _this.uploadedBytes) || other.uploadedBytes == _this.uploadedBytes)&&(identical(other.totalBytes, _this.totalBytes) || other.totalBytes == _this.totalBytes)&&(identical(other.latestIncidentId, _this.latestIncidentId) || other.latestIncidentId == _this.latestIncidentId));
}


@override
int get hashCode {
  final _this = this as UploadSummary;
  return Object.hash(runtimeType,_this.activeCount,_this.errorCount,_this.uploadedBytes,_this.totalBytes,_this.latestIncidentId);
}

@override
String toString() {
  final _this = this as UploadSummary;
  return 'UploadSummary(activeCount: ${_this.activeCount}, errorCount: ${_this.errorCount}, uploadedBytes: ${_this.uploadedBytes}, totalBytes: ${_this.totalBytes}, latestIncidentId: ${_this.latestIncidentId})';
}


}

/// @nodoc
abstract mixin class $UploadSummaryCopyWith<$Res>  {
  factory $UploadSummaryCopyWith(UploadSummary value, $Res Function(UploadSummary) _then) = _$UploadSummaryCopyWithImpl;
@useResult
$Res call({
 int activeCount, int errorCount, int uploadedBytes, int totalBytes, String? latestIncidentId
});




}
/// @nodoc
class _$UploadSummaryCopyWithImpl<$Res>
    implements $UploadSummaryCopyWith<$Res> {
  _$UploadSummaryCopyWithImpl(this._self, this._then);

  final UploadSummary _self;
  final $Res Function(UploadSummary) _then;

/// Create a copy of UploadSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? activeCount = null,Object? errorCount = null,Object? uploadedBytes = null,Object? totalBytes = null,Object? latestIncidentId = freezed,}) {
  return _then(UploadSummary(
activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,errorCount: null == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as int,uploadedBytes: null == uploadedBytes ? _self.uploadedBytes : uploadedBytes // ignore: cast_nullable_to_non_nullable
as int,totalBytes: null == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int,latestIncidentId: freezed == latestIncidentId ? _self.latestIncidentId : latestIncidentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UploadSummary].
extension UploadSummaryPatterns on UploadSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UploadSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UploadSummary value)  $default,){
final _that = this;
switch (_that) {
case _UploadSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UploadSummary value)?  $default,){
final _that = this;
switch (_that) {
case _UploadSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int activeCount,  int errorCount,  int uploadedBytes,  int totalBytes,  String? latestIncidentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadSummary() when $default != null:
return $default(_that.activeCount,_that.errorCount,_that.uploadedBytes,_that.totalBytes,_that.latestIncidentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int activeCount,  int errorCount,  int uploadedBytes,  int totalBytes,  String? latestIncidentId)  $default,) {final _that = this;
switch (_that) {
case _UploadSummary():
return $default(_that.activeCount,_that.errorCount,_that.uploadedBytes,_that.totalBytes,_that.latestIncidentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int activeCount,  int errorCount,  int uploadedBytes,  int totalBytes,  String? latestIncidentId)?  $default,) {final _that = this;
switch (_that) {
case _UploadSummary() when $default != null:
return $default(_that.activeCount,_that.errorCount,_that.uploadedBytes,_that.totalBytes,_that.latestIncidentId);case _:
  return null;

}
}

}

/// @nodoc


class _UploadSummary extends UploadSummary {
  const _UploadSummary({this.activeCount = 0, this.errorCount = 0, this.uploadedBytes = 0, this.totalBytes = 0, this.latestIncidentId}): super._();
  

/// `hashing` / `hashed` / `uploading`.
@override@JsonKey() final  int activeCount;
/// `mismatch` / `missingFile`.
@override@JsonKey() final  int errorCount;
@override@JsonKey() final  int uploadedBytes;
@override@JsonKey() final  int totalBytes;
/// Sự cố có file đang tải (hoặc lỗi) gần nhất – nút nổi mở màn Ghi nhận sự cố của nó.
@override final  String? latestIncidentId;

/// Create a copy of UploadSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadSummaryCopyWith<_UploadSummary> get copyWith => __$UploadSummaryCopyWithImpl<_UploadSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadSummary&&(identical(other.activeCount, activeCount) || other.activeCount == activeCount)&&(identical(other.errorCount, errorCount) || other.errorCount == errorCount)&&(identical(other.uploadedBytes, uploadedBytes) || other.uploadedBytes == uploadedBytes)&&(identical(other.totalBytes, totalBytes) || other.totalBytes == totalBytes)&&(identical(other.latestIncidentId, latestIncidentId) || other.latestIncidentId == latestIncidentId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,activeCount,errorCount,uploadedBytes,totalBytes,latestIncidentId);
}

@override
String toString() {
    return 'UploadSummary(activeCount: $activeCount, errorCount: $errorCount, uploadedBytes: $uploadedBytes, totalBytes: $totalBytes, latestIncidentId: $latestIncidentId)';
}


}

/// @nodoc
abstract mixin class _$UploadSummaryCopyWith<$Res> implements $UploadSummaryCopyWith<$Res> {
  factory _$UploadSummaryCopyWith(_UploadSummary value, $Res Function(_UploadSummary) _then) = __$UploadSummaryCopyWithImpl;
@override @useResult
$Res call({
 int activeCount, int errorCount, int uploadedBytes, int totalBytes, String? latestIncidentId
});




}
/// @nodoc
class __$UploadSummaryCopyWithImpl<$Res>
    implements _$UploadSummaryCopyWith<$Res> {
  __$UploadSummaryCopyWithImpl(this._self, this._then);

  final _UploadSummary _self;
  final $Res Function(_UploadSummary) _then;

/// Create a copy of UploadSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? activeCount = null,Object? errorCount = null,Object? uploadedBytes = null,Object? totalBytes = null,Object? latestIncidentId = freezed,}) {
  return _then(_UploadSummary(
activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,errorCount: null == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as int,uploadedBytes: null == uploadedBytes ? _self.uploadedBytes : uploadedBytes // ignore: cast_nullable_to_non_nullable
as int,totalBytes: null == totalBytes ? _self.totalBytes : totalBytes // ignore: cast_nullable_to_non_nullable
as int,latestIncidentId: freezed == latestIncidentId ? _self.latestIncidentId : latestIncidentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
