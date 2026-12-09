// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SyncStatus {

/// Số mục còn dữ liệu chưa lên server (kể cả mục đang chờ thử lại).
 int get pending;/// Số mục lỗi không tự thử lại (4xx) – cần `SyncRepository.retryFailed`.
 int get failed; bool get running;/// Lỗi gần nhất (để hiện / ghi log); `null` khi lượt gần nhất thành công.
 Failure? get lastFailure;/// Lần thử lại tự động sớm nhất (backoff); `null` = không có gì chờ thử.
 DateTime? get nextAttemptAt;/// Lượt gần nhất chạy xong không lỗi (chỉ trong RAM, mất khi tắt app).
 DateTime? get lastSyncedAt;
/// Create a copy of SyncStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncStatusCopyWith<SyncStatus> get copyWith => _$SyncStatusCopyWithImpl<SyncStatus>(this as SyncStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SyncStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncStatus&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.failed, _this.failed) || other.failed == _this.failed)&&(identical(other.running, _this.running) || other.running == _this.running)&&(identical(other.lastFailure, _this.lastFailure) || other.lastFailure == _this.lastFailure)&&(identical(other.nextAttemptAt, _this.nextAttemptAt) || other.nextAttemptAt == _this.nextAttemptAt)&&(identical(other.lastSyncedAt, _this.lastSyncedAt) || other.lastSyncedAt == _this.lastSyncedAt));
}


@override
int get hashCode {
  final _this = this as SyncStatus;
  return Object.hash(runtimeType,_this.pending,_this.failed,_this.running,_this.lastFailure,_this.nextAttemptAt,_this.lastSyncedAt);
}

@override
String toString() {
  final _this = this as SyncStatus;
  return 'SyncStatus(pending: ${_this.pending}, failed: ${_this.failed}, running: ${_this.running}, lastFailure: ${_this.lastFailure}, nextAttemptAt: ${_this.nextAttemptAt}, lastSyncedAt: ${_this.lastSyncedAt})';
}


}

/// @nodoc
abstract mixin class $SyncStatusCopyWith<$Res>  {
  factory $SyncStatusCopyWith(SyncStatus value, $Res Function(SyncStatus) _then) = _$SyncStatusCopyWithImpl;
@useResult
$Res call({
 int pending, int failed, bool running, Failure? lastFailure, DateTime? nextAttemptAt, DateTime? lastSyncedAt
});




}
/// @nodoc
class _$SyncStatusCopyWithImpl<$Res>
    implements $SyncStatusCopyWith<$Res> {
  _$SyncStatusCopyWithImpl(this._self, this._then);

  final SyncStatus _self;
  final $Res Function(SyncStatus) _then;

/// Create a copy of SyncStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pending = null,Object? failed = null,Object? running = null,Object? lastFailure = freezed,Object? nextAttemptAt = freezed,Object? lastSyncedAt = freezed,}) {
  return _then(SyncStatus(
pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,running: null == running ? _self.running : running // ignore: cast_nullable_to_non_nullable
as bool,lastFailure: freezed == lastFailure ? _self.lastFailure : lastFailure // ignore: cast_nullable_to_non_nullable
as Failure?,nextAttemptAt: freezed == nextAttemptAt ? _self.nextAttemptAt : nextAttemptAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncStatus].
extension SyncStatusPatterns on SyncStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncStatus value)  $default,){
final _that = this;
switch (_that) {
case _SyncStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncStatus value)?  $default,){
final _that = this;
switch (_that) {
case _SyncStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pending,  int failed,  bool running,  Failure? lastFailure,  DateTime? nextAttemptAt,  DateTime? lastSyncedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncStatus() when $default != null:
return $default(_that.pending,_that.failed,_that.running,_that.lastFailure,_that.nextAttemptAt,_that.lastSyncedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pending,  int failed,  bool running,  Failure? lastFailure,  DateTime? nextAttemptAt,  DateTime? lastSyncedAt)  $default,) {final _that = this;
switch (_that) {
case _SyncStatus():
return $default(_that.pending,_that.failed,_that.running,_that.lastFailure,_that.nextAttemptAt,_that.lastSyncedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pending,  int failed,  bool running,  Failure? lastFailure,  DateTime? nextAttemptAt,  DateTime? lastSyncedAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncStatus() when $default != null:
return $default(_that.pending,_that.failed,_that.running,_that.lastFailure,_that.nextAttemptAt,_that.lastSyncedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SyncStatus implements SyncStatus {
  const _SyncStatus({this.pending = 0, this.failed = 0, this.running = false, this.lastFailure, this.nextAttemptAt, this.lastSyncedAt});
  

/// Số mục còn dữ liệu chưa lên server (kể cả mục đang chờ thử lại).
@override@JsonKey() final  int pending;
/// Số mục lỗi không tự thử lại (4xx) – cần `SyncRepository.retryFailed`.
@override@JsonKey() final  int failed;
@override@JsonKey() final  bool running;
/// Lỗi gần nhất (để hiện / ghi log); `null` khi lượt gần nhất thành công.
@override final  Failure? lastFailure;
/// Lần thử lại tự động sớm nhất (backoff); `null` = không có gì chờ thử.
@override final  DateTime? nextAttemptAt;
/// Lượt gần nhất chạy xong không lỗi (chỉ trong RAM, mất khi tắt app).
@override final  DateTime? lastSyncedAt;

/// Create a copy of SyncStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncStatusCopyWith<_SyncStatus> get copyWith => __$SyncStatusCopyWithImpl<_SyncStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncStatus&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.failed, failed) || other.failed == failed)&&(identical(other.running, running) || other.running == running)&&(identical(other.lastFailure, lastFailure) || other.lastFailure == lastFailure)&&(identical(other.nextAttemptAt, nextAttemptAt) || other.nextAttemptAt == nextAttemptAt)&&(identical(other.lastSyncedAt, lastSyncedAt) || other.lastSyncedAt == lastSyncedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pending,failed,running,lastFailure,nextAttemptAt,lastSyncedAt);
}

@override
String toString() {
    return 'SyncStatus(pending: $pending, failed: $failed, running: $running, lastFailure: $lastFailure, nextAttemptAt: $nextAttemptAt, lastSyncedAt: $lastSyncedAt)';
}


}

/// @nodoc
abstract mixin class _$SyncStatusCopyWith<$Res> implements $SyncStatusCopyWith<$Res> {
  factory _$SyncStatusCopyWith(_SyncStatus value, $Res Function(_SyncStatus) _then) = __$SyncStatusCopyWithImpl;
@override @useResult
$Res call({
 int pending, int failed, bool running, Failure? lastFailure, DateTime? nextAttemptAt, DateTime? lastSyncedAt
});




}
/// @nodoc
class __$SyncStatusCopyWithImpl<$Res>
    implements _$SyncStatusCopyWith<$Res> {
  __$SyncStatusCopyWithImpl(this._self, this._then);

  final _SyncStatus _self;
  final $Res Function(_SyncStatus) _then;

/// Create a copy of SyncStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pending = null,Object? failed = null,Object? running = null,Object? lastFailure = freezed,Object? nextAttemptAt = freezed,Object? lastSyncedAt = freezed,}) {
  return _then(_SyncStatus(
pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,running: null == running ? _self.running : running // ignore: cast_nullable_to_non_nullable
as bool,lastFailure: freezed == lastFailure ? _self.lastFailure : lastFailure // ignore: cast_nullable_to_non_nullable
as Failure?,nextAttemptAt: freezed == nextAttemptAt ? _self.nextAttemptAt : nextAttemptAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastSyncedAt: freezed == lastSyncedAt ? _self.lastSyncedAt : lastSyncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
