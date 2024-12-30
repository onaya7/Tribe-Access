// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TribeException {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function(String? message) app,
    required TResult Function() unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function(String? message)? app,
    TResult? Function()? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function(String? message)? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$TribeExceptionServer value) server,
    required TResult Function(_$TribeExceptionNoInternet value) noInternet,
    required TResult Function(_$TribeExceptionApp value) app,
    required TResult Function(_$TribeExceptionUnknown value) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$TribeExceptionServer value)? server,
    TResult? Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult? Function(_$TribeExceptionApp value)? app,
    TResult? Function(_$TribeExceptionUnknown value)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$TribeExceptionServer value)? server,
    TResult Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult Function(_$TribeExceptionApp value)? app,
    TResult Function(_$TribeExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TribeExceptionCopyWith<$Res> {
  factory $TribeExceptionCopyWith(
          TribeException value, $Res Function(TribeException) then) =
      _$TribeExceptionCopyWithImpl<$Res, TribeException>;
}

/// @nodoc
class _$TribeExceptionCopyWithImpl<$Res, $Val extends TribeException>
    implements $TribeExceptionCopyWith<$Res> {
  _$TribeExceptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$$TribeExceptionServerImplCopyWith<$Res> {
  factory _$$$TribeExceptionServerImplCopyWith(
          _$$TribeExceptionServerImpl value,
          $Res Function(_$$TribeExceptionServerImpl) then) =
      __$$$TribeExceptionServerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$$TribeExceptionServerImplCopyWithImpl<$Res>
    extends _$TribeExceptionCopyWithImpl<$Res, _$$TribeExceptionServerImpl>
    implements _$$$TribeExceptionServerImplCopyWith<$Res> {
  __$$$TribeExceptionServerImplCopyWithImpl(_$$TribeExceptionServerImpl _value,
      $Res Function(_$$TribeExceptionServerImpl) _then)
      : super(_value, _then);

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$$TribeExceptionServerImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$$TribeExceptionServerImpl implements _$TribeExceptionServer {
  const _$$TribeExceptionServerImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'TribeException.server(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$TribeExceptionServerImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$$TribeExceptionServerImplCopyWith<_$$TribeExceptionServerImpl>
      get copyWith => __$$$TribeExceptionServerImplCopyWithImpl<
          _$$TribeExceptionServerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function(String? message) app,
    required TResult Function() unknown,
  }) {
    return server(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function(String? message)? app,
    TResult? Function()? unknown,
  }) {
    return server?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function(String? message)? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$TribeExceptionServer value) server,
    required TResult Function(_$TribeExceptionNoInternet value) noInternet,
    required TResult Function(_$TribeExceptionApp value) app,
    required TResult Function(_$TribeExceptionUnknown value) unknown,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$TribeExceptionServer value)? server,
    TResult? Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult? Function(_$TribeExceptionApp value)? app,
    TResult? Function(_$TribeExceptionUnknown value)? unknown,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$TribeExceptionServer value)? server,
    TResult Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult Function(_$TribeExceptionApp value)? app,
    TResult Function(_$TribeExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class _$TribeExceptionServer implements TribeException {
  const factory _$TribeExceptionServer(final String message) =
      _$$TribeExceptionServerImpl;

  String get message;

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$$TribeExceptionServerImplCopyWith<_$$TribeExceptionServerImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$$TribeExceptionNoInternetImplCopyWith<$Res> {
  factory _$$$TribeExceptionNoInternetImplCopyWith(
          _$$TribeExceptionNoInternetImpl value,
          $Res Function(_$$TribeExceptionNoInternetImpl) then) =
      __$$$TribeExceptionNoInternetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$$TribeExceptionNoInternetImplCopyWithImpl<$Res>
    extends _$TribeExceptionCopyWithImpl<$Res, _$$TribeExceptionNoInternetImpl>
    implements _$$$TribeExceptionNoInternetImplCopyWith<$Res> {
  __$$$TribeExceptionNoInternetImplCopyWithImpl(
      _$$TribeExceptionNoInternetImpl _value,
      $Res Function(_$$TribeExceptionNoInternetImpl) _then)
      : super(_value, _then);

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$$TribeExceptionNoInternetImpl implements _$TribeExceptionNoInternet {
  const _$$TribeExceptionNoInternetImpl();

  @override
  String toString() {
    return 'TribeException.noInternet()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$TribeExceptionNoInternetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function(String? message) app,
    required TResult Function() unknown,
  }) {
    return noInternet();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function(String? message)? app,
    TResult? Function()? unknown,
  }) {
    return noInternet?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function(String? message)? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (noInternet != null) {
      return noInternet();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$TribeExceptionServer value) server,
    required TResult Function(_$TribeExceptionNoInternet value) noInternet,
    required TResult Function(_$TribeExceptionApp value) app,
    required TResult Function(_$TribeExceptionUnknown value) unknown,
  }) {
    return noInternet(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$TribeExceptionServer value)? server,
    TResult? Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult? Function(_$TribeExceptionApp value)? app,
    TResult? Function(_$TribeExceptionUnknown value)? unknown,
  }) {
    return noInternet?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$TribeExceptionServer value)? server,
    TResult Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult Function(_$TribeExceptionApp value)? app,
    TResult Function(_$TribeExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (noInternet != null) {
      return noInternet(this);
    }
    return orElse();
  }
}

abstract class _$TribeExceptionNoInternet implements TribeException {
  const factory _$TribeExceptionNoInternet() = _$$TribeExceptionNoInternetImpl;
}

/// @nodoc
abstract class _$$$TribeExceptionAppImplCopyWith<$Res> {
  factory _$$$TribeExceptionAppImplCopyWith(_$$TribeExceptionAppImpl value,
          $Res Function(_$$TribeExceptionAppImpl) then) =
      __$$$TribeExceptionAppImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$$TribeExceptionAppImplCopyWithImpl<$Res>
    extends _$TribeExceptionCopyWithImpl<$Res, _$$TribeExceptionAppImpl>
    implements _$$$TribeExceptionAppImplCopyWith<$Res> {
  __$$$TribeExceptionAppImplCopyWithImpl(_$$TribeExceptionAppImpl _value,
      $Res Function(_$$TribeExceptionAppImpl) _then)
      : super(_value, _then);

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$$TribeExceptionAppImpl(
      freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$$TribeExceptionAppImpl implements _$TribeExceptionApp {
  const _$$TribeExceptionAppImpl(this.message);

  @override
  final String? message;

  @override
  String toString() {
    return 'TribeException.app(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$TribeExceptionAppImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$$TribeExceptionAppImplCopyWith<_$$TribeExceptionAppImpl> get copyWith =>
      __$$$TribeExceptionAppImplCopyWithImpl<_$$TribeExceptionAppImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function(String? message) app,
    required TResult Function() unknown,
  }) {
    return app(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function(String? message)? app,
    TResult? Function()? unknown,
  }) {
    return app?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function(String? message)? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (app != null) {
      return app(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$TribeExceptionServer value) server,
    required TResult Function(_$TribeExceptionNoInternet value) noInternet,
    required TResult Function(_$TribeExceptionApp value) app,
    required TResult Function(_$TribeExceptionUnknown value) unknown,
  }) {
    return app(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$TribeExceptionServer value)? server,
    TResult? Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult? Function(_$TribeExceptionApp value)? app,
    TResult? Function(_$TribeExceptionUnknown value)? unknown,
  }) {
    return app?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$TribeExceptionServer value)? server,
    TResult Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult Function(_$TribeExceptionApp value)? app,
    TResult Function(_$TribeExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (app != null) {
      return app(this);
    }
    return orElse();
  }
}

abstract class _$TribeExceptionApp implements TribeException {
  const factory _$TribeExceptionApp(final String? message) =
      _$$TribeExceptionAppImpl;

  String? get message;

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$$TribeExceptionAppImplCopyWith<_$$TribeExceptionAppImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$$TribeExceptionUnknownImplCopyWith<$Res> {
  factory _$$$TribeExceptionUnknownImplCopyWith(
          _$$TribeExceptionUnknownImpl value,
          $Res Function(_$$TribeExceptionUnknownImpl) then) =
      __$$$TribeExceptionUnknownImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$$TribeExceptionUnknownImplCopyWithImpl<$Res>
    extends _$TribeExceptionCopyWithImpl<$Res, _$$TribeExceptionUnknownImpl>
    implements _$$$TribeExceptionUnknownImplCopyWith<$Res> {
  __$$$TribeExceptionUnknownImplCopyWithImpl(
      _$$TribeExceptionUnknownImpl _value,
      $Res Function(_$$TribeExceptionUnknownImpl) _then)
      : super(_value, _then);

  /// Create a copy of TribeException
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$$TribeExceptionUnknownImpl implements _$TribeExceptionUnknown {
  const _$$TribeExceptionUnknownImpl();

  @override
  String toString() {
    return 'TribeException.unknown()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$TribeExceptionUnknownImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function(String? message) app,
    required TResult Function() unknown,
  }) {
    return unknown();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function(String? message)? app,
    TResult? Function()? unknown,
  }) {
    return unknown?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function(String? message)? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$TribeExceptionServer value) server,
    required TResult Function(_$TribeExceptionNoInternet value) noInternet,
    required TResult Function(_$TribeExceptionApp value) app,
    required TResult Function(_$TribeExceptionUnknown value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$TribeExceptionServer value)? server,
    TResult? Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult? Function(_$TribeExceptionApp value)? app,
    TResult? Function(_$TribeExceptionUnknown value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$TribeExceptionServer value)? server,
    TResult Function(_$TribeExceptionNoInternet value)? noInternet,
    TResult Function(_$TribeExceptionApp value)? app,
    TResult Function(_$TribeExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class _$TribeExceptionUnknown implements TribeException {
  const factory _$TribeExceptionUnknown() = _$$TribeExceptionUnknownImpl;
}
