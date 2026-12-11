// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'incident.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Incident {

 String get id; IncidentType get type; DateTime get occurredAt; String get note; String? get tripId; double? get lat; double? get lng;/// `null` = **nháp**: file chỉ ở trên máy, chưa gửi gì lên server. Bấm
/// "Gửi sự cố" → có giá trị, hàng đợi đồng bộ mới gửi sự cố + file.
 DateTime? get submittedAt;
/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncidentCopyWith<Incident> get copyWith => _$IncidentCopyWithImpl<Incident>(this as Incident, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Incident;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Incident&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.tripId, _this.tripId) || other.tripId == _this.tripId)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng)&&(identical(other.submittedAt, _this.submittedAt) || other.submittedAt == _this.submittedAt));
}


@override
int get hashCode {
  final _this = this as Incident;
  return Object.hash(runtimeType,_this.id,_this.type,_this.occurredAt,_this.note,_this.tripId,_this.lat,_this.lng,_this.submittedAt);
}

@override
String toString() {
  final _this = this as Incident;
  return 'Incident(id: ${_this.id}, type: ${_this.type}, occurredAt: ${_this.occurredAt}, note: ${_this.note}, tripId: ${_this.tripId}, lat: ${_this.lat}, lng: ${_this.lng}, submittedAt: ${_this.submittedAt})';
}


}

/// @nodoc
abstract mixin class $IncidentCopyWith<$Res>  {
  factory $IncidentCopyWith(Incident value, $Res Function(Incident) _then) = _$IncidentCopyWithImpl;
@useResult
$Res call({
 String id, IncidentType type, DateTime occurredAt, String note, String? tripId, double? lat, double? lng, DateTime? submittedAt
});




}
/// @nodoc
class _$IncidentCopyWithImpl<$Res>
    implements $IncidentCopyWith<$Res> {
  _$IncidentCopyWithImpl(this._self, this._then);

  final Incident _self;
  final $Res Function(Incident) _then;

/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? occurredAt = null,Object? note = null,Object? tripId = freezed,Object? lat = freezed,Object? lng = freezed,Object? submittedAt = freezed,}) {
  return _then(Incident(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as IncidentType,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Incident].
extension IncidentPatterns on Incident {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Incident value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Incident() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Incident value)  $default,){
final _that = this;
switch (_that) {
case _Incident():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Incident value)?  $default,){
final _that = this;
switch (_that) {
case _Incident() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  IncidentType type,  DateTime occurredAt,  String note,  String? tripId,  double? lat,  double? lng,  DateTime? submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Incident() when $default != null:
return $default(_that.id,_that.type,_that.occurredAt,_that.note,_that.tripId,_that.lat,_that.lng,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  IncidentType type,  DateTime occurredAt,  String note,  String? tripId,  double? lat,  double? lng,  DateTime? submittedAt)  $default,) {final _that = this;
switch (_that) {
case _Incident():
return $default(_that.id,_that.type,_that.occurredAt,_that.note,_that.tripId,_that.lat,_that.lng,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  IncidentType type,  DateTime occurredAt,  String note,  String? tripId,  double? lat,  double? lng,  DateTime? submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _Incident() when $default != null:
return $default(_that.id,_that.type,_that.occurredAt,_that.note,_that.tripId,_that.lat,_that.lng,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Incident extends Incident {
  const _Incident({required this.id, required this.type, required this.occurredAt, this.note = '', this.tripId, this.lat, this.lng, this.submittedAt}): super._();
  

@override final  String id;
@override final  IncidentType type;
@override final  DateTime occurredAt;
@override@JsonKey() final  String note;
@override final  String? tripId;
@override final  double? lat;
@override final  double? lng;
/// `null` = **nháp**: file chỉ ở trên máy, chưa gửi gì lên server. Bấm
/// "Gửi sự cố" → có giá trị, hàng đợi đồng bộ mới gửi sự cố + file.
@override final  DateTime? submittedAt;

/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncidentCopyWith<_Incident> get copyWith => __$IncidentCopyWithImpl<_Incident>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Incident&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.note, note) || other.note == note)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,occurredAt,note,tripId,lat,lng,submittedAt);
}

@override
String toString() {
    return 'Incident(id: $id, type: $type, occurredAt: $occurredAt, note: $note, tripId: $tripId, lat: $lat, lng: $lng, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$IncidentCopyWith<$Res> implements $IncidentCopyWith<$Res> {
  factory _$IncidentCopyWith(_Incident value, $Res Function(_Incident) _then) = __$IncidentCopyWithImpl;
@override @useResult
$Res call({
 String id, IncidentType type, DateTime occurredAt, String note, String? tripId, double? lat, double? lng, DateTime? submittedAt
});




}
/// @nodoc
class __$IncidentCopyWithImpl<$Res>
    implements _$IncidentCopyWith<$Res> {
  __$IncidentCopyWithImpl(this._self, this._then);

  final _Incident _self;
  final $Res Function(_Incident) _then;

/// Create a copy of Incident
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? occurredAt = null,Object? note = null,Object? tripId = freezed,Object? lat = freezed,Object? lng = freezed,Object? submittedAt = freezed,}) {
  return _then(_Incident(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as IncidentType,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lng: freezed == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double?,submittedAt: freezed == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc
mixin _$IncidentOverview {

 Incident get incident; int get fileCount;/// Chưa xong (`hashing` / `hashed` / `uploading`).
 int get activeCount;/// `mismatch` / `missingFile`.
 int get errorCount;
/// Create a copy of IncidentOverview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IncidentOverviewCopyWith<IncidentOverview> get copyWith => _$IncidentOverviewCopyWithImpl<IncidentOverview>(this as IncidentOverview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IncidentOverview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IncidentOverview&&(identical(other.incident, _this.incident) || other.incident == _this.incident)&&(identical(other.fileCount, _this.fileCount) || other.fileCount == _this.fileCount)&&(identical(other.activeCount, _this.activeCount) || other.activeCount == _this.activeCount)&&(identical(other.errorCount, _this.errorCount) || other.errorCount == _this.errorCount));
}


@override
int get hashCode {
  final _this = this as IncidentOverview;
  return Object.hash(runtimeType,_this.incident,_this.fileCount,_this.activeCount,_this.errorCount);
}

@override
String toString() {
  final _this = this as IncidentOverview;
  return 'IncidentOverview(incident: ${_this.incident}, fileCount: ${_this.fileCount}, activeCount: ${_this.activeCount}, errorCount: ${_this.errorCount})';
}


}

/// @nodoc
abstract mixin class $IncidentOverviewCopyWith<$Res>  {
  factory $IncidentOverviewCopyWith(IncidentOverview value, $Res Function(IncidentOverview) _then) = _$IncidentOverviewCopyWithImpl;
@useResult
$Res call({
 Incident incident, int fileCount, int activeCount, int errorCount
});


$IncidentCopyWith<$Res> get incident;

}
/// @nodoc
class _$IncidentOverviewCopyWithImpl<$Res>
    implements $IncidentOverviewCopyWith<$Res> {
  _$IncidentOverviewCopyWithImpl(this._self, this._then);

  final IncidentOverview _self;
  final $Res Function(IncidentOverview) _then;

/// Create a copy of IncidentOverview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? incident = null,Object? fileCount = null,Object? activeCount = null,Object? errorCount = null,}) {
  return _then(IncidentOverview(
incident: null == incident ? _self.incident : incident // ignore: cast_nullable_to_non_nullable
as Incident,fileCount: null == fileCount ? _self.fileCount : fileCount // ignore: cast_nullable_to_non_nullable
as int,activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,errorCount: null == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of IncidentOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IncidentCopyWith<$Res> get incident {
  
  return $IncidentCopyWith<$Res>(_self.incident, (value) {
    return _then(_self.copyWith(incident: value));
  });
}
}


/// Adds pattern-matching-related methods to [IncidentOverview].
extension IncidentOverviewPatterns on IncidentOverview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IncidentOverview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IncidentOverview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IncidentOverview value)  $default,){
final _that = this;
switch (_that) {
case _IncidentOverview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IncidentOverview value)?  $default,){
final _that = this;
switch (_that) {
case _IncidentOverview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Incident incident,  int fileCount,  int activeCount,  int errorCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IncidentOverview() when $default != null:
return $default(_that.incident,_that.fileCount,_that.activeCount,_that.errorCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Incident incident,  int fileCount,  int activeCount,  int errorCount)  $default,) {final _that = this;
switch (_that) {
case _IncidentOverview():
return $default(_that.incident,_that.fileCount,_that.activeCount,_that.errorCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Incident incident,  int fileCount,  int activeCount,  int errorCount)?  $default,) {final _that = this;
switch (_that) {
case _IncidentOverview() when $default != null:
return $default(_that.incident,_that.fileCount,_that.activeCount,_that.errorCount);case _:
  return null;

}
}

}

/// @nodoc


class _IncidentOverview extends IncidentOverview {
  const _IncidentOverview({required this.incident, this.fileCount = 0, this.activeCount = 0, this.errorCount = 0}): super._();
  

@override final  Incident incident;
@override@JsonKey() final  int fileCount;
/// Chưa xong (`hashing` / `hashed` / `uploading`).
@override@JsonKey() final  int activeCount;
/// `mismatch` / `missingFile`.
@override@JsonKey() final  int errorCount;

/// Create a copy of IncidentOverview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IncidentOverviewCopyWith<_IncidentOverview> get copyWith => __$IncidentOverviewCopyWithImpl<_IncidentOverview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IncidentOverview&&(identical(other.incident, incident) || other.incident == incident)&&(identical(other.fileCount, fileCount) || other.fileCount == fileCount)&&(identical(other.activeCount, activeCount) || other.activeCount == activeCount)&&(identical(other.errorCount, errorCount) || other.errorCount == errorCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,incident,fileCount,activeCount,errorCount);
}

@override
String toString() {
    return 'IncidentOverview(incident: $incident, fileCount: $fileCount, activeCount: $activeCount, errorCount: $errorCount)';
}


}

/// @nodoc
abstract mixin class _$IncidentOverviewCopyWith<$Res> implements $IncidentOverviewCopyWith<$Res> {
  factory _$IncidentOverviewCopyWith(_IncidentOverview value, $Res Function(_IncidentOverview) _then) = __$IncidentOverviewCopyWithImpl;
@override @useResult
$Res call({
 Incident incident, int fileCount, int activeCount, int errorCount
});


@override $IncidentCopyWith<$Res> get incident;

}
/// @nodoc
class __$IncidentOverviewCopyWithImpl<$Res>
    implements _$IncidentOverviewCopyWith<$Res> {
  __$IncidentOverviewCopyWithImpl(this._self, this._then);

  final _IncidentOverview _self;
  final $Res Function(_IncidentOverview) _then;

/// Create a copy of IncidentOverview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? incident = null,Object? fileCount = null,Object? activeCount = null,Object? errorCount = null,}) {
  return _then(_IncidentOverview(
incident: null == incident ? _self.incident : incident // ignore: cast_nullable_to_non_nullable
as Incident,fileCount: null == fileCount ? _self.fileCount : fileCount // ignore: cast_nullable_to_non_nullable
as int,activeCount: null == activeCount ? _self.activeCount : activeCount // ignore: cast_nullable_to_non_nullable
as int,errorCount: null == errorCount ? _self.errorCount : errorCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of IncidentOverview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IncidentCopyWith<$Res> get incident {
  
  return $IncidentCopyWith<$Res>(_self.incident, (value) {
    return _then(_self.copyWith(incident: value));
  });
}
}

// dart format on
