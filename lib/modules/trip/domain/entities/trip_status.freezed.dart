// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TripStatus {

 String get id; DateTime get startedAt;/// seq của điểm cuối đã ghi (0 = chưa có điểm).
 int get lastSeq;
/// Create a copy of TripStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripStatusCopyWith<TripStatus> get copyWith => _$TripStatusCopyWithImpl<TripStatus>(this as TripStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TripStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripStatus&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.lastSeq, _this.lastSeq) || other.lastSeq == _this.lastSeq));
}


@override
int get hashCode {
  final _this = this as TripStatus;
  return Object.hash(runtimeType,_this.id,_this.startedAt,_this.lastSeq);
}

@override
String toString() {
  final _this = this as TripStatus;
  return 'TripStatus(id: ${_this.id}, startedAt: ${_this.startedAt}, lastSeq: ${_this.lastSeq})';
}


}

/// @nodoc
abstract mixin class $TripStatusCopyWith<$Res>  {
  factory $TripStatusCopyWith(TripStatus value, $Res Function(TripStatus) _then) = _$TripStatusCopyWithImpl;
@useResult
$Res call({
 String id, DateTime startedAt, int lastSeq
});




}
/// @nodoc
class _$TripStatusCopyWithImpl<$Res>
    implements $TripStatusCopyWith<$Res> {
  _$TripStatusCopyWithImpl(this._self, this._then);

  final TripStatus _self;
  final $Res Function(TripStatus) _then;

/// Create a copy of TripStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startedAt = null,Object? lastSeq = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeq: null == lastSeq ? _self.lastSeq : lastSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TripStatus].
extension TripStatusPatterns on TripStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TripRecording value)?  recording,TResult Function( TripInterrupted value)?  interrupted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TripRecording() when recording != null:
return recording(_that);case TripInterrupted() when interrupted != null:
return interrupted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TripRecording value)  recording,required TResult Function( TripInterrupted value)  interrupted,}){
final _that = this;
switch (_that) {
case TripRecording():
return recording(_that);case TripInterrupted():
return interrupted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TripRecording value)?  recording,TResult? Function( TripInterrupted value)?  interrupted,}){
final _that = this;
switch (_that) {
case TripRecording() when recording != null:
return recording(_that);case TripInterrupted() when interrupted != null:
return interrupted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  DateTime startedAt,  int lastSeq)?  recording,TResult Function( String id,  DateTime startedAt,  int lastSeq,  TripInterruptReason reason)?  interrupted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TripRecording() when recording != null:
return recording(_that.id,_that.startedAt,_that.lastSeq);case TripInterrupted() when interrupted != null:
return interrupted(_that.id,_that.startedAt,_that.lastSeq,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  DateTime startedAt,  int lastSeq)  recording,required TResult Function( String id,  DateTime startedAt,  int lastSeq,  TripInterruptReason reason)  interrupted,}) {final _that = this;
switch (_that) {
case TripRecording():
return recording(_that.id,_that.startedAt,_that.lastSeq);case TripInterrupted():
return interrupted(_that.id,_that.startedAt,_that.lastSeq,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  DateTime startedAt,  int lastSeq)?  recording,TResult? Function( String id,  DateTime startedAt,  int lastSeq,  TripInterruptReason reason)?  interrupted,}) {final _that = this;
switch (_that) {
case TripRecording() when recording != null:
return recording(_that.id,_that.startedAt,_that.lastSeq);case TripInterrupted() when interrupted != null:
return interrupted(_that.id,_that.startedAt,_that.lastSeq,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class TripRecording implements TripStatus {
  const TripRecording({required this.id, required this.startedAt, required this.lastSeq});
  

@override final  String id;
@override final  DateTime startedAt;
/// seq của điểm cuối đã ghi (0 = chưa có điểm).
@override final  int lastSeq;

/// Create a copy of TripStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripRecordingCopyWith<TripRecording> get copyWith => _$TripRecordingCopyWithImpl<TripRecording>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripRecording&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.lastSeq, lastSeq) || other.lastSeq == lastSeq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,startedAt,lastSeq);
}

@override
String toString() {
    return 'TripStatus.recording(id: $id, startedAt: $startedAt, lastSeq: $lastSeq)';
}


}

/// @nodoc
abstract mixin class $TripRecordingCopyWith<$Res> implements $TripStatusCopyWith<$Res> {
  factory $TripRecordingCopyWith(TripRecording value, $Res Function(TripRecording) _then) = _$TripRecordingCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime startedAt, int lastSeq
});




}
/// @nodoc
class _$TripRecordingCopyWithImpl<$Res>
    implements $TripRecordingCopyWith<$Res> {
  _$TripRecordingCopyWithImpl(this._self, this._then);

  final TripRecording _self;
  final $Res Function(TripRecording) _then;

/// Create a copy of TripStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startedAt = null,Object? lastSeq = null,}) {
  return _then(TripRecording(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeq: null == lastSeq ? _self.lastSeq : lastSeq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class TripInterrupted implements TripStatus {
  const TripInterrupted({required this.id, required this.startedAt, required this.lastSeq, required this.reason});
  

@override final  String id;
@override final  DateTime startedAt;
@override final  int lastSeq;
 final  TripInterruptReason reason;

/// Create a copy of TripStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripInterruptedCopyWith<TripInterrupted> get copyWith => _$TripInterruptedCopyWithImpl<TripInterrupted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TripInterrupted&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.lastSeq, lastSeq) || other.lastSeq == lastSeq)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,startedAt,lastSeq,reason);
}

@override
String toString() {
    return 'TripStatus.interrupted(id: $id, startedAt: $startedAt, lastSeq: $lastSeq, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $TripInterruptedCopyWith<$Res> implements $TripStatusCopyWith<$Res> {
  factory $TripInterruptedCopyWith(TripInterrupted value, $Res Function(TripInterrupted) _then) = _$TripInterruptedCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime startedAt, int lastSeq, TripInterruptReason reason
});




}
/// @nodoc
class _$TripInterruptedCopyWithImpl<$Res>
    implements $TripInterruptedCopyWith<$Res> {
  _$TripInterruptedCopyWithImpl(this._self, this._then);

  final TripInterrupted _self;
  final $Res Function(TripInterrupted) _then;

/// Create a copy of TripStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startedAt = null,Object? lastSeq = null,Object? reason = null,}) {
  return _then(TripInterrupted(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeq: null == lastSeq ? _self.lastSeq : lastSeq // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as TripInterruptReason,
  ));
}


}

// dart format on
