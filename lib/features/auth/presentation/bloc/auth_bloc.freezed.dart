// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AuthEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthEventCopyWith<$Res> {
  factory $AuthEventCopyWith(AuthEvent value, $Res Function(AuthEvent) then) = _$AuthEventCopyWithImpl<$Res, AuthEvent>;
}

/// @nodoc
class _$AuthEventCopyWithImpl<$Res, $Val extends AuthEvent> implements $AuthEventCopyWith<$Res> {
  _$AuthEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$RegisterEventImplCopyWith<$Res> {
  factory _$$RegisterEventImplCopyWith(_$RegisterEventImpl value, $Res Function(_$RegisterEventImpl) then) =
      __$$RegisterEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String email});
}

/// @nodoc
class __$$RegisterEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$RegisterEventImpl>
    implements _$$RegisterEventImplCopyWith<$Res> {
  __$$RegisterEventImplCopyWithImpl(_$RegisterEventImpl _value, $Res Function(_$RegisterEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
  }) {
    return _then(_$RegisterEventImpl(
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$RegisterEventImpl implements RegisterEvent {
  const _$RegisterEventImpl({required this.email});

  @override
  final String email;

  @override
  String toString() {
    return 'AuthEvent.register(email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterEventImpl &&
            (identical(other.email, email) || other.email == email));
  }

  @override
  int get hashCode => Object.hash(runtimeType, email);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterEventImplCopyWith<_$RegisterEventImpl> get copyWith =>
      __$$RegisterEventImplCopyWithImpl<_$RegisterEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return register(email);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return register?.call(email);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (register != null) {
      return register(email);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return register(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return register?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (register != null) {
      return register(this);
    }
    return orElse();
  }
}

abstract class RegisterEvent implements AuthEvent {
  const factory RegisterEvent({required final String email}) = _$RegisterEventImpl;

  String get email;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RegisterEventImplCopyWith<_$RegisterEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyEmailEventImplCopyWith<$Res> {
  factory _$$VerifyEmailEventImplCopyWith(_$VerifyEmailEventImpl value, $Res Function(_$VerifyEmailEventImpl) then) =
      __$$VerifyEmailEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String token});
}

/// @nodoc
class __$$VerifyEmailEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$VerifyEmailEventImpl>
    implements _$$VerifyEmailEventImplCopyWith<$Res> {
  __$$VerifyEmailEventImplCopyWithImpl(_$VerifyEmailEventImpl _value, $Res Function(_$VerifyEmailEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
  }) {
    return _then(_$VerifyEmailEventImpl(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VerifyEmailEventImpl implements VerifyEmailEvent {
  const _$VerifyEmailEventImpl({required this.token});

  @override
  final String token;

  @override
  String toString() {
    return 'AuthEvent.verifyEmail(token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyEmailEventImpl &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, token);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyEmailEventImplCopyWith<_$VerifyEmailEventImpl> get copyWith =>
      __$$VerifyEmailEventImplCopyWithImpl<_$VerifyEmailEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return verifyEmail(token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return verifyEmail?.call(token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (verifyEmail != null) {
      return verifyEmail(token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return verifyEmail(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return verifyEmail?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (verifyEmail != null) {
      return verifyEmail(this);
    }
    return orElse();
  }
}

abstract class VerifyEmailEvent implements AuthEvent {
  const factory VerifyEmailEvent({required final String token}) = _$VerifyEmailEventImpl;

  String get token;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyEmailEventImplCopyWith<_$VerifyEmailEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateUserPhoneEventImplCopyWith<$Res> {
  factory _$$UpdateUserPhoneEventImplCopyWith(
          _$UpdateUserPhoneEventImpl value, $Res Function(_$UpdateUserPhoneEventImpl) then) =
      __$$UpdateUserPhoneEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String phone});
}

/// @nodoc
class __$$UpdateUserPhoneEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$UpdateUserPhoneEventImpl>
    implements _$$UpdateUserPhoneEventImplCopyWith<$Res> {
  __$$UpdateUserPhoneEventImplCopyWithImpl(
      _$UpdateUserPhoneEventImpl _value, $Res Function(_$UpdateUserPhoneEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? phone = null,
  }) {
    return _then(_$UpdateUserPhoneEventImpl(
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UpdateUserPhoneEventImpl implements UpdateUserPhoneEvent {
  const _$UpdateUserPhoneEventImpl({required this.phone});

  @override
  final String phone;

  @override
  String toString() {
    return 'AuthEvent.updateUserPhone(phone: $phone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserPhoneEventImpl &&
            (identical(other.phone, phone) || other.phone == phone));
  }

  @override
  int get hashCode => Object.hash(runtimeType, phone);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserPhoneEventImplCopyWith<_$UpdateUserPhoneEventImpl> get copyWith =>
      __$$UpdateUserPhoneEventImplCopyWithImpl<_$UpdateUserPhoneEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return updateUserPhone(phone);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return updateUserPhone?.call(phone);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (updateUserPhone != null) {
      return updateUserPhone(phone);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return updateUserPhone(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return updateUserPhone?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (updateUserPhone != null) {
      return updateUserPhone(this);
    }
    return orElse();
  }
}

abstract class UpdateUserPhoneEvent implements AuthEvent {
  const factory UpdateUserPhoneEvent({required final String phone}) = _$UpdateUserPhoneEventImpl;

  String get phone;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserPhoneEventImplCopyWith<_$UpdateUserPhoneEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$VerifyPhoneEventImplCopyWith<$Res> {
  factory _$$VerifyPhoneEventImplCopyWith(_$VerifyPhoneEventImpl value, $Res Function(_$VerifyPhoneEventImpl) then) =
      __$$VerifyPhoneEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String token});
}

/// @nodoc
class __$$VerifyPhoneEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$VerifyPhoneEventImpl>
    implements _$$VerifyPhoneEventImplCopyWith<$Res> {
  __$$VerifyPhoneEventImplCopyWithImpl(_$VerifyPhoneEventImpl _value, $Res Function(_$VerifyPhoneEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? token = null,
  }) {
    return _then(_$VerifyPhoneEventImpl(
      token: null == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$VerifyPhoneEventImpl implements VerifyPhoneEvent {
  const _$VerifyPhoneEventImpl({required this.token});

  @override
  final String token;

  @override
  String toString() {
    return 'AuthEvent.verifyPhone(token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VerifyPhoneEventImpl &&
            (identical(other.token, token) || other.token == token));
  }

  @override
  int get hashCode => Object.hash(runtimeType, token);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VerifyPhoneEventImplCopyWith<_$VerifyPhoneEventImpl> get copyWith =>
      __$$VerifyPhoneEventImplCopyWithImpl<_$VerifyPhoneEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return verifyPhone(token);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return verifyPhone?.call(token);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (verifyPhone != null) {
      return verifyPhone(token);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return verifyPhone(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return verifyPhone?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (verifyPhone != null) {
      return verifyPhone(this);
    }
    return orElse();
  }
}

abstract class VerifyPhoneEvent implements AuthEvent {
  const factory VerifyPhoneEvent({required final String token}) = _$VerifyPhoneEventImpl;

  String get token;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VerifyPhoneEventImplCopyWith<_$VerifyPhoneEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdateUserEventImplCopyWith<$Res> {
  factory _$$UpdateUserEventImplCopyWith(_$UpdateUserEventImpl value, $Res Function(_$UpdateUserEventImpl) then) =
      __$$UpdateUserEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name, String dateOfBirth, String bio, List<String> interests});
}

/// @nodoc
class __$$UpdateUserEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$UpdateUserEventImpl>
    implements _$$UpdateUserEventImplCopyWith<$Res> {
  __$$UpdateUserEventImplCopyWithImpl(_$UpdateUserEventImpl _value, $Res Function(_$UpdateUserEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dateOfBirth = null,
    Object? bio = null,
    Object? interests = null,
  }) {
    return _then(_$UpdateUserEventImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      interests: null == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$UpdateUserEventImpl implements UpdateUserEvent {
  const _$UpdateUserEventImpl(
      {required this.name, required this.dateOfBirth, required this.bio, required final List<String> interests})
      : _interests = interests;

  @override
  final String name;
  @override
  final String dateOfBirth;
  @override
  final String bio;
  final List<String> _interests;
  @override
  List<String> get interests {
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_interests);
  }

  @override
  String toString() {
    return 'AuthEvent.updateUser(name: $name, dateOfBirth: $dateOfBirth, bio: $bio, interests: $interests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserEventImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            const DeepCollectionEquality().equals(other._interests, _interests));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, dateOfBirth, bio, const DeepCollectionEquality().hash(_interests));

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserEventImplCopyWith<_$UpdateUserEventImpl> get copyWith =>
      __$$UpdateUserEventImplCopyWithImpl<_$UpdateUserEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return updateUser(name, dateOfBirth, bio, interests);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return updateUser?.call(name, dateOfBirth, bio, interests);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (updateUser != null) {
      return updateUser(name, dateOfBirth, bio, interests);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return updateUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return updateUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (updateUser != null) {
      return updateUser(this);
    }
    return orElse();
  }
}

abstract class UpdateUserEvent implements AuthEvent {
  const factory UpdateUserEvent(
      {required final String name,
      required final String dateOfBirth,
      required final String bio,
      required final List<String> interests}) = _$UpdateUserEventImpl;

  String get name;
  String get dateOfBirth;
  String get bio;
  List<String> get interests;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserEventImplCopyWith<_$UpdateUserEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SaveUserEventImplCopyWith<$Res> {
  factory _$$SaveUserEventImplCopyWith(_$SaveUserEventImpl value, $Res Function(_$SaveUserEventImpl) then) =
      __$$SaveUserEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String name, String dateOfBirth, String bio});
}

/// @nodoc
class __$$SaveUserEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$SaveUserEventImpl>
    implements _$$SaveUserEventImplCopyWith<$Res> {
  __$$SaveUserEventImplCopyWithImpl(_$SaveUserEventImpl _value, $Res Function(_$SaveUserEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? dateOfBirth = null,
    Object? bio = null,
  }) {
    return _then(_$SaveUserEventImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SaveUserEventImpl implements SaveUserEvent {
  const _$SaveUserEventImpl({required this.name, required this.dateOfBirth, required this.bio});

  @override
  final String name;
  @override
  final String dateOfBirth;
  @override
  final String bio;

  @override
  String toString() {
    return 'AuthEvent.saveUser(name: $name, dateOfBirth: $dateOfBirth, bio: $bio)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaveUserEventImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth) &&
            (identical(other.bio, bio) || other.bio == bio));
  }

  @override
  int get hashCode => Object.hash(runtimeType, name, dateOfBirth, bio);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SaveUserEventImplCopyWith<_$SaveUserEventImpl> get copyWith =>
      __$$SaveUserEventImplCopyWithImpl<_$SaveUserEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return saveUser(name, dateOfBirth, bio);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return saveUser?.call(name, dateOfBirth, bio);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (saveUser != null) {
      return saveUser(name, dateOfBirth, bio);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return saveUser(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return saveUser?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (saveUser != null) {
      return saveUser(this);
    }
    return orElse();
  }
}

abstract class SaveUserEvent implements AuthEvent {
  const factory SaveUserEvent(
      {required final String name, required final String dateOfBirth, required final String bio}) = _$SaveUserEventImpl;

  String get name;
  String get dateOfBirth;
  String get bio;

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SaveUserEventImplCopyWith<_$SaveUserEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GoogleAuthEventImplCopyWith<$Res> {
  factory _$$GoogleAuthEventImplCopyWith(_$GoogleAuthEventImpl value, $Res Function(_$GoogleAuthEventImpl) then) =
      __$$GoogleAuthEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GoogleAuthEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$GoogleAuthEventImpl>
    implements _$$GoogleAuthEventImplCopyWith<$Res> {
  __$$GoogleAuthEventImplCopyWithImpl(_$GoogleAuthEventImpl _value, $Res Function(_$GoogleAuthEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GoogleAuthEventImpl implements GoogleAuthEvent {
  const _$GoogleAuthEventImpl();

  @override
  String toString() {
    return 'AuthEvent.googleAuth()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$GoogleAuthEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return googleAuth();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return googleAuth?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (googleAuth != null) {
      return googleAuth();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return googleAuth(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return googleAuth?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (googleAuth != null) {
      return googleAuth(this);
    }
    return orElse();
  }
}

abstract class GoogleAuthEvent implements AuthEvent {
  const factory GoogleAuthEvent() = _$GoogleAuthEventImpl;
}

/// @nodoc
abstract class _$$AppleAuthEventImplCopyWith<$Res> {
  factory _$$AppleAuthEventImplCopyWith(_$AppleAuthEventImpl value, $Res Function(_$AppleAuthEventImpl) then) =
      __$$AppleAuthEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$AppleAuthEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$AppleAuthEventImpl>
    implements _$$AppleAuthEventImplCopyWith<$Res> {
  __$$AppleAuthEventImplCopyWithImpl(_$AppleAuthEventImpl _value, $Res Function(_$AppleAuthEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$AppleAuthEventImpl implements AppleAuthEvent {
  const _$AppleAuthEventImpl();

  @override
  String toString() {
    return 'AuthEvent.appleAuth()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$AppleAuthEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return appleAuth();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return appleAuth?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (appleAuth != null) {
      return appleAuth();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return appleAuth(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return appleAuth?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (appleAuth != null) {
      return appleAuth(this);
    }
    return orElse();
  }
}

abstract class AppleAuthEvent implements AuthEvent {
  const factory AppleAuthEvent() = _$AppleAuthEventImpl;
}

/// @nodoc
abstract class _$$LogoutEventImplCopyWith<$Res> {
  factory _$$LogoutEventImplCopyWith(_$LogoutEventImpl value, $Res Function(_$LogoutEventImpl) then) =
      __$$LogoutEventImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LogoutEventImplCopyWithImpl<$Res> extends _$AuthEventCopyWithImpl<$Res, _$LogoutEventImpl>
    implements _$$LogoutEventImplCopyWith<$Res> {
  __$$LogoutEventImplCopyWithImpl(_$LogoutEventImpl _value, $Res Function(_$LogoutEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of AuthEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LogoutEventImpl implements LogoutEvent {
  const _$LogoutEventImpl();

  @override
  String toString() {
    return 'AuthEvent.logout()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is _$LogoutEventImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String email) register,
    required TResult Function(String token) verifyEmail,
    required TResult Function(String phone) updateUserPhone,
    required TResult Function(String token) verifyPhone,
    required TResult Function(String name, String dateOfBirth, String bio, List<String> interests) updateUser,
    required TResult Function(String name, String dateOfBirth, String bio) saveUser,
    required TResult Function() googleAuth,
    required TResult Function() appleAuth,
    required TResult Function() logout,
  }) {
    return logout();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String email)? register,
    TResult? Function(String token)? verifyEmail,
    TResult? Function(String phone)? updateUserPhone,
    TResult? Function(String token)? verifyPhone,
    TResult? Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult? Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult? Function()? googleAuth,
    TResult? Function()? appleAuth,
    TResult? Function()? logout,
  }) {
    return logout?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String email)? register,
    TResult Function(String token)? verifyEmail,
    TResult Function(String phone)? updateUserPhone,
    TResult Function(String token)? verifyPhone,
    TResult Function(String name, String dateOfBirth, String bio, List<String> interests)? updateUser,
    TResult Function(String name, String dateOfBirth, String bio)? saveUser,
    TResult Function()? googleAuth,
    TResult Function()? appleAuth,
    TResult Function()? logout,
    required TResult orElse(),
  }) {
    if (logout != null) {
      return logout();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(RegisterEvent value) register,
    required TResult Function(VerifyEmailEvent value) verifyEmail,
    required TResult Function(UpdateUserPhoneEvent value) updateUserPhone,
    required TResult Function(VerifyPhoneEvent value) verifyPhone,
    required TResult Function(UpdateUserEvent value) updateUser,
    required TResult Function(SaveUserEvent value) saveUser,
    required TResult Function(GoogleAuthEvent value) googleAuth,
    required TResult Function(AppleAuthEvent value) appleAuth,
    required TResult Function(LogoutEvent value) logout,
  }) {
    return logout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(RegisterEvent value)? register,
    TResult? Function(VerifyEmailEvent value)? verifyEmail,
    TResult? Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult? Function(VerifyPhoneEvent value)? verifyPhone,
    TResult? Function(UpdateUserEvent value)? updateUser,
    TResult? Function(SaveUserEvent value)? saveUser,
    TResult? Function(GoogleAuthEvent value)? googleAuth,
    TResult? Function(AppleAuthEvent value)? appleAuth,
    TResult? Function(LogoutEvent value)? logout,
  }) {
    return logout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(RegisterEvent value)? register,
    TResult Function(VerifyEmailEvent value)? verifyEmail,
    TResult Function(UpdateUserPhoneEvent value)? updateUserPhone,
    TResult Function(VerifyPhoneEvent value)? verifyPhone,
    TResult Function(UpdateUserEvent value)? updateUser,
    TResult Function(SaveUserEvent value)? saveUser,
    TResult Function(GoogleAuthEvent value)? googleAuth,
    TResult Function(AppleAuthEvent value)? appleAuth,
    TResult Function(LogoutEvent value)? logout,
    required TResult orElse(),
  }) {
    if (logout != null) {
      return logout(this);
    }
    return orElse();
  }
}

abstract class LogoutEvent implements AuthEvent {
  const factory LogoutEvent() = _$LogoutEventImpl;
}

/// @nodoc
mixin _$AuthState {
  AuthStatus get status => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get dateOfBirth => throw _privateConstructorUsedError;
  String get bio => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  AuthModel? get authModel => throw _privateConstructorUsedError;
  UserModel? get userModel => throw _privateConstructorUsedError;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AuthStateCopyWith<AuthState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthStateCopyWith<$Res> {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) then) = _$AuthStateCopyWithImpl<$Res, AuthState>;
  @useResult
  $Res call(
      {AuthStatus status,
      String name,
      String dateOfBirth,
      String bio,
      String errorMessage,
      AuthModel? authModel,
      UserModel? userModel});

  $AuthModelCopyWith<$Res>? get authModel;
  $UserModelCopyWith<$Res>? get userModel;
}

/// @nodoc
class _$AuthStateCopyWithImpl<$Res, $Val extends AuthState> implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? name = null,
    Object? dateOfBirth = null,
    Object? bio = null,
    Object? errorMessage = null,
    Object? authModel = freezed,
    Object? userModel = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AuthStatus,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      authModel: freezed == authModel
          ? _value.authModel
          : authModel // ignore: cast_nullable_to_non_nullable
              as AuthModel?,
      userModel: freezed == userModel
          ? _value.userModel
          : userModel // ignore: cast_nullable_to_non_nullable
              as UserModel?,
    ) as $Val);
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AuthModelCopyWith<$Res>? get authModel {
    if (_value.authModel == null) {
      return null;
    }

    return $AuthModelCopyWith<$Res>(_value.authModel!, (value) {
      return _then(_value.copyWith(authModel: value) as $Val);
    });
  }

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get userModel {
    if (_value.userModel == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_value.userModel!, (value) {
      return _then(_value.copyWith(userModel: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AuthStateImplCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$$AuthStateImplCopyWith(_$AuthStateImpl value, $Res Function(_$AuthStateImpl) then) =
      __$$AuthStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {AuthStatus status,
      String name,
      String dateOfBirth,
      String bio,
      String errorMessage,
      AuthModel? authModel,
      UserModel? userModel});

  @override
  $AuthModelCopyWith<$Res>? get authModel;
  @override
  $UserModelCopyWith<$Res>? get userModel;
}

/// @nodoc
class __$$AuthStateImplCopyWithImpl<$Res> extends _$AuthStateCopyWithImpl<$Res, _$AuthStateImpl>
    implements _$$AuthStateImplCopyWith<$Res> {
  __$$AuthStateImplCopyWithImpl(_$AuthStateImpl _value, $Res Function(_$AuthStateImpl) _then) : super(_value, _then);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? name = null,
    Object? dateOfBirth = null,
    Object? bio = null,
    Object? errorMessage = null,
    Object? authModel = freezed,
    Object? userModel = freezed,
  }) {
    return _then(_$AuthStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as AuthStatus,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: null == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as String,
      bio: null == bio
          ? _value.bio
          : bio // ignore: cast_nullable_to_non_nullable
              as String,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      authModel: freezed == authModel
          ? _value.authModel
          : authModel // ignore: cast_nullable_to_non_nullable
              as AuthModel?,
      userModel: freezed == userModel
          ? _value.userModel
          : userModel // ignore: cast_nullable_to_non_nullable
              as UserModel?,
    ));
  }
}

/// @nodoc

class _$AuthStateImpl implements _AuthState {
  const _$AuthStateImpl(
      {this.status = AuthStatus.initial,
      this.name = '',
      this.dateOfBirth = '',
      this.bio = '',
      this.errorMessage = '',
      this.authModel,
      this.userModel});

  @override
  @JsonKey()
  final AuthStatus status;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String dateOfBirth;
  @override
  @JsonKey()
  final String bio;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  final AuthModel? authModel;
  @override
  final UserModel? userModel;

  @override
  String toString() {
    return 'AuthState(status: $status, name: $name, dateOfBirth: $dateOfBirth, bio: $bio, errorMessage: $errorMessage, authModel: $authModel, userModel: $userModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth) &&
            (identical(other.bio, bio) || other.bio == bio) &&
            (identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage) &&
            (identical(other.authModel, authModel) || other.authModel == authModel) &&
            (identical(other.userModel, userModel) || other.userModel == userModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, name, dateOfBirth, bio, errorMessage, authModel, userModel);

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith =>
      __$$AuthStateImplCopyWithImpl<_$AuthStateImpl>(this, _$identity);
}

abstract class _AuthState implements AuthState {
  const factory _AuthState(
      {final AuthStatus status,
      final String name,
      final String dateOfBirth,
      final String bio,
      final String errorMessage,
      final AuthModel? authModel,
      final UserModel? userModel}) = _$AuthStateImpl;

  @override
  AuthStatus get status;
  @override
  String get name;
  @override
  String get dateOfBirth;
  @override
  String get bio;
  @override
  String get errorMessage;
  @override
  AuthModel? get authModel;
  @override
  UserModel? get userModel;

  /// Create a copy of AuthState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AuthStateImplCopyWith<_$AuthStateImpl> get copyWith => throw _privateConstructorUsedError;
}
