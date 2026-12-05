// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthSession {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSession);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AuthSession()';
}


}

/// @nodoc
class $AuthSessionCopyWith<$Res>  {
$AuthSessionCopyWith(AuthSession _, $Res Function(AuthSession) __);
}


/// Adds pattern-matching-related methods to [AuthSession].
extension AuthSessionPatterns on AuthSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AuthSignedOut value)?  signedOut,TResult Function( AuthLocked value)?  locked,TResult Function( AuthSignedIn value)?  signedIn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AuthSignedOut() when signedOut != null:
return signedOut(_that);case AuthLocked() when locked != null:
return locked(_that);case AuthSignedIn() when signedIn != null:
return signedIn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AuthSignedOut value)  signedOut,required TResult Function( AuthLocked value)  locked,required TResult Function( AuthSignedIn value)  signedIn,}){
final _that = this;
switch (_that) {
case AuthSignedOut():
return signedOut(_that);case AuthLocked():
return locked(_that);case AuthSignedIn():
return signedIn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AuthSignedOut value)?  signedOut,TResult? Function( AuthLocked value)?  locked,TResult? Function( AuthSignedIn value)?  signedIn,}){
final _that = this;
switch (_that) {
case AuthSignedOut() when signedOut != null:
return signedOut(_that);case AuthLocked() when locked != null:
return locked(_that);case AuthSignedIn() when signedIn != null:
return signedIn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Failure? reason)?  signedOut,TResult Function( AuthUser user,  BiometricKind kind)?  locked,TResult Function( AuthUser user,  bool biometricEnabled)?  signedIn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AuthSignedOut() when signedOut != null:
return signedOut(_that.reason);case AuthLocked() when locked != null:
return locked(_that.user,_that.kind);case AuthSignedIn() when signedIn != null:
return signedIn(_that.user,_that.biometricEnabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Failure? reason)  signedOut,required TResult Function( AuthUser user,  BiometricKind kind)  locked,required TResult Function( AuthUser user,  bool biometricEnabled)  signedIn,}) {final _that = this;
switch (_that) {
case AuthSignedOut():
return signedOut(_that.reason);case AuthLocked():
return locked(_that.user,_that.kind);case AuthSignedIn():
return signedIn(_that.user,_that.biometricEnabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Failure? reason)?  signedOut,TResult? Function( AuthUser user,  BiometricKind kind)?  locked,TResult? Function( AuthUser user,  bool biometricEnabled)?  signedIn,}) {final _that = this;
switch (_that) {
case AuthSignedOut() when signedOut != null:
return signedOut(_that.reason);case AuthLocked() when locked != null:
return locked(_that.user,_that.kind);case AuthSignedIn() when signedIn != null:
return signedIn(_that.user,_that.biometricEnabled);case _:
  return null;

}
}

}

/// @nodoc


class AuthSignedOut implements AuthSession {
  const AuthSignedOut({this.reason});
  

 final  Failure? reason;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSignedOutCopyWith<AuthSignedOut> get copyWith => _$AuthSignedOutCopyWithImpl<AuthSignedOut>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSignedOut&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AuthSession.signedOut(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $AuthSignedOutCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory $AuthSignedOutCopyWith(AuthSignedOut value, $Res Function(AuthSignedOut) _then) = _$AuthSignedOutCopyWithImpl;
@useResult
$Res call({
 Failure? reason
});




}
/// @nodoc
class _$AuthSignedOutCopyWithImpl<$Res>
    implements $AuthSignedOutCopyWith<$Res> {
  _$AuthSignedOutCopyWithImpl(this._self, this._then);

  final AuthSignedOut _self;
  final $Res Function(AuthSignedOut) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = freezed,}) {
  return _then(AuthSignedOut(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

/// @nodoc


class AuthLocked implements AuthSession {
  const AuthLocked({required this.user, required this.kind});
  

 final  AuthUser user;
 final  BiometricKind kind;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthLockedCopyWith<AuthLocked> get copyWith => _$AuthLockedCopyWithImpl<AuthLocked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthLocked&&(identical(other.user, user) || other.user == user)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,kind);
}

@override
String toString() {
    return 'AuthSession.locked(user: $user, kind: $kind)';
}


}

/// @nodoc
abstract mixin class $AuthLockedCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory $AuthLockedCopyWith(AuthLocked value, $Res Function(AuthLocked) _then) = _$AuthLockedCopyWithImpl;
@useResult
$Res call({
 AuthUser user, BiometricKind kind
});


$AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthLockedCopyWithImpl<$Res>
    implements $AuthLockedCopyWith<$Res> {
  _$AuthLockedCopyWithImpl(this._self, this._then);

  final AuthLocked _self;
  final $Res Function(AuthLocked) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? kind = null,}) {
  return _then(AuthLocked(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as BiometricKind,
  ));
}

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

/// @nodoc


class AuthSignedIn implements AuthSession {
  const AuthSignedIn({required this.user, this.biometricEnabled = false});
  

 final  AuthUser user;
@JsonKey() final  bool biometricEnabled;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSignedInCopyWith<AuthSignedIn> get copyWith => _$AuthSignedInCopyWithImpl<AuthSignedIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSignedIn&&(identical(other.user, user) || other.user == user)&&(identical(other.biometricEnabled, biometricEnabled) || other.biometricEnabled == biometricEnabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,biometricEnabled);
}

@override
String toString() {
    return 'AuthSession.signedIn(user: $user, biometricEnabled: $biometricEnabled)';
}


}

/// @nodoc
abstract mixin class $AuthSignedInCopyWith<$Res> implements $AuthSessionCopyWith<$Res> {
  factory $AuthSignedInCopyWith(AuthSignedIn value, $Res Function(AuthSignedIn) _then) = _$AuthSignedInCopyWithImpl;
@useResult
$Res call({
 AuthUser user, bool biometricEnabled
});


$AuthUserCopyWith<$Res> get user;

}
/// @nodoc
class _$AuthSignedInCopyWithImpl<$Res>
    implements $AuthSignedInCopyWith<$Res> {
  _$AuthSignedInCopyWithImpl(this._self, this._then);

  final AuthSignedIn _self;
  final $Res Function(AuthSignedIn) _then;

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? biometricEnabled = null,}) {
  return _then(AuthSignedIn(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AuthUser,biometricEnabled: null == biometricEnabled ? _self.biometricEnabled : biometricEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of AuthSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuthUserCopyWith<$Res> get user {
  
  return $AuthUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
