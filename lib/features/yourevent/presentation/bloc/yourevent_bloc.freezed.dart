// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'yourevent_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$YourEvent {
  String get status => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $YourEventCopyWith<YourEvent> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YourEventCopyWith<$Res> {
  factory $YourEventCopyWith(YourEvent value, $Res Function(YourEvent) then) = _$YourEventCopyWithImpl<$Res, YourEvent>;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$YourEventCopyWithImpl<$Res, $Val extends YourEvent> implements $YourEventCopyWith<$Res> {
  _$YourEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GetUserEventImplCopyWith<$Res> implements $YourEventCopyWith<$Res> {
  factory _$$GetUserEventImplCopyWith(_$GetUserEventImpl value, $Res Function(_$GetUserEventImpl) then) =
      __$$GetUserEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String status});
}

/// @nodoc
class __$$GetUserEventImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetUserEventImpl>
    implements _$$GetUserEventImplCopyWith<$Res> {
  __$$GetUserEventImplCopyWithImpl(_$GetUserEventImpl _value, $Res Function(_$GetUserEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
  }) {
    return _then(_$GetUserEventImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetUserEventImpl implements GetUserEvent {
  const _$GetUserEventImpl({required this.status});

  @override
  final String status;

  @override
  String toString() {
    return 'YourEvent.getUserEvent(status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetUserEventImpl &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetUserEventImplCopyWith<_$GetUserEventImpl> get copyWith =>
      __$$GetUserEventImplCopyWithImpl<_$GetUserEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
  }) {
    return getUserEvent(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
  }) {
    return getUserEvent?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    required TResult orElse(),
  }) {
    if (getUserEvent != null) {
      return getUserEvent(status);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
  }) {
    return getUserEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
  }) {
    return getUserEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    required TResult orElse(),
  }) {
    if (getUserEvent != null) {
      return getUserEvent(this);
    }
    return orElse();
  }
}

abstract class GetUserEvent implements YourEvent {
  const factory GetUserEvent({required final String status}) = _$GetUserEventImpl;

  @override
  String get status;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetUserEventImplCopyWith<_$GetUserEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$YourEventState {
  YourEventStatus get status => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  List<Event>? get userEventModel => throw _privateConstructorUsedError;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $YourEventStateCopyWith<YourEventState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YourEventStateCopyWith<$Res> {
  factory $YourEventStateCopyWith(YourEventState value, $Res Function(YourEventState) then) =
      _$YourEventStateCopyWithImpl<$Res, YourEventState>;
  @useResult
  $Res call({YourEventStatus status, String errorMessage, List<Event>? userEventModel});
}

/// @nodoc
class _$YourEventStateCopyWithImpl<$Res, $Val extends YourEventState> implements $YourEventStateCopyWith<$Res> {
  _$YourEventStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? userEventModel = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as YourEventStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      userEventModel: freezed == userEventModel
          ? _value.userEventModel
          : userEventModel // ignore: cast_nullable_to_non_nullable
              as List<Event>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$YourEventStateImplCopyWith<$Res> implements $YourEventStateCopyWith<$Res> {
  factory _$$YourEventStateImplCopyWith(_$YourEventStateImpl value, $Res Function(_$YourEventStateImpl) then) =
      __$$YourEventStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({YourEventStatus status, String errorMessage, List<Event>? userEventModel});
}

/// @nodoc
class __$$YourEventStateImplCopyWithImpl<$Res> extends _$YourEventStateCopyWithImpl<$Res, _$YourEventStateImpl>
    implements _$$YourEventStateImplCopyWith<$Res> {
  __$$YourEventStateImplCopyWithImpl(_$YourEventStateImpl _value, $Res Function(_$YourEventStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? userEventModel = freezed,
  }) {
    return _then(_$YourEventStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as YourEventStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      userEventModel: freezed == userEventModel
          ? _value._userEventModel
          : userEventModel // ignore: cast_nullable_to_non_nullable
              as List<Event>?,
    ));
  }
}

/// @nodoc

class _$YourEventStateImpl implements _YourEventState {
  const _$YourEventStateImpl(
      {this.status = YourEventStatus.initial, this.errorMessage = '', final List<Event>? userEventModel})
      : _userEventModel = userEventModel;

  @override
  @JsonKey()
  final YourEventStatus status;
  @override
  @JsonKey()
  final String errorMessage;
  final List<Event>? _userEventModel;
  @override
  List<Event>? get userEventModel {
    final value = _userEventModel;
    if (value == null) return null;
    if (_userEventModel is EqualUnmodifiableListView) return _userEventModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'YourEventState(status: $status, errorMessage: $errorMessage, userEventModel: $userEventModel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YourEventStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage) &&
            const DeepCollectionEquality().equals(other._userEventModel, _userEventModel));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, status, errorMessage, const DeepCollectionEquality().hash(_userEventModel));

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$YourEventStateImplCopyWith<_$YourEventStateImpl> get copyWith =>
      __$$YourEventStateImplCopyWithImpl<_$YourEventStateImpl>(this, _$identity);
}

abstract class _YourEventState implements YourEventState {
  const factory _YourEventState(
      {final YourEventStatus status,
      final String errorMessage,
      final List<Event>? userEventModel}) = _$YourEventStateImpl;

  @override
  YourEventStatus get status;
  @override
  String get errorMessage;
  @override
  List<Event>? get userEventModel;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$YourEventStateImplCopyWith<_$YourEventStateImpl> get copyWith => throw _privateConstructorUsedError;
}
