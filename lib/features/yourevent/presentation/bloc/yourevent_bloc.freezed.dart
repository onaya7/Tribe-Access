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
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $YourEventCopyWith<$Res> {
  factory $YourEventCopyWith(YourEvent value, $Res Function(YourEvent) then) = _$YourEventCopyWithImpl<$Res, YourEvent>;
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
}

/// @nodoc
abstract class _$$GetUserEventImplCopyWith<$Res> {
  factory _$$GetUserEventImplCopyWith(_$GetUserEventImpl value, $Res Function(_$GetUserEventImpl) then) =
      __$$GetUserEventImplCopyWithImpl<$Res>;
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
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
  }) {
    return getUserEvent(status);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
  }) {
    return getUserEvent?.call(status);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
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
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
  }) {
    return getUserEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
  }) {
    return getUserEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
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

  String get status;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetUserEventImplCopyWith<_$GetUserEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventDetailsImplCopyWith<$Res> {
  factory _$$GetEventDetailsImplCopyWith(_$GetEventDetailsImpl value, $Res Function(_$GetEventDetailsImpl) then) =
      __$$GetEventDetailsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$GetEventDetailsImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$GetEventDetailsImpl>
    implements _$$GetEventDetailsImplCopyWith<$Res> {
  __$$GetEventDetailsImplCopyWithImpl(_$GetEventDetailsImpl _value, $Res Function(_$GetEventDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$GetEventDetailsImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventDetailsImpl implements GetEventDetails {
  const _$GetEventDetailsImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.getEventDetails(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventDetailsImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventDetailsImplCopyWith<_$GetEventDetailsImpl> get copyWith =>
      __$$GetEventDetailsImplCopyWithImpl<_$GetEventDetailsImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
  }) {
    return getEventDetails(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
  }) {
    return getEventDetails?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    required TResult orElse(),
  }) {
    if (getEventDetails != null) {
      return getEventDetails(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
  }) {
    return getEventDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
  }) {
    return getEventDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    required TResult orElse(),
  }) {
    if (getEventDetails != null) {
      return getEventDetails(this);
    }
    return orElse();
  }
}

abstract class GetEventDetails implements YourEvent {
  const factory GetEventDetails({required final String eventId}) = _$GetEventDetailsImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventDetailsImplCopyWith<_$GetEventDetailsImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SaveEventImplCopyWith<$Res> {
  factory _$$SaveEventImplCopyWith(_$SaveEventImpl value, $Res Function(_$SaveEventImpl) then) =
      __$$SaveEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$SaveEventImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$SaveEventImpl>
    implements _$$SaveEventImplCopyWith<$Res> {
  __$$SaveEventImplCopyWithImpl(_$SaveEventImpl _value, $Res Function(_$SaveEventImpl) _then) : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$SaveEventImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$SaveEventImpl implements SaveEvent {
  const _$SaveEventImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.saveEvent(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SaveEventImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SaveEventImplCopyWith<_$SaveEventImpl> get copyWith =>
      __$$SaveEventImplCopyWithImpl<_$SaveEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
  }) {
    return saveEvent(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
  }) {
    return saveEvent?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    required TResult orElse(),
  }) {
    if (saveEvent != null) {
      return saveEvent(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
  }) {
    return saveEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
  }) {
    return saveEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    required TResult orElse(),
  }) {
    if (saveEvent != null) {
      return saveEvent(this);
    }
    return orElse();
  }
}

abstract class SaveEvent implements YourEvent {
  const factory SaveEvent({required final String eventId}) = _$SaveEventImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SaveEventImplCopyWith<_$SaveEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnSaveEventImplCopyWith<$Res> {
  factory _$$UnSaveEventImplCopyWith(_$UnSaveEventImpl value, $Res Function(_$UnSaveEventImpl) then) =
      __$$UnSaveEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String eventId});
}

/// @nodoc
class __$$UnSaveEventImplCopyWithImpl<$Res> extends _$YourEventCopyWithImpl<$Res, _$UnSaveEventImpl>
    implements _$$UnSaveEventImplCopyWith<$Res> {
  __$$UnSaveEventImplCopyWithImpl(_$UnSaveEventImpl _value, $Res Function(_$UnSaveEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
  }) {
    return _then(_$UnSaveEventImpl(
      eventId: null == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UnSaveEventImpl implements UnSaveEvent {
  const _$UnSaveEventImpl({required this.eventId});

  @override
  final String eventId;

  @override
  String toString() {
    return 'YourEvent.unSaveEvent(eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnSaveEventImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, eventId);

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnSaveEventImplCopyWith<_$UnSaveEventImpl> get copyWith =>
      __$$UnSaveEventImplCopyWithImpl<_$UnSaveEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String status) getUserEvent,
    required TResult Function(String eventId) getEventDetails,
    required TResult Function(String eventId) saveEvent,
    required TResult Function(String eventId) unSaveEvent,
  }) {
    return unSaveEvent(eventId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String status)? getUserEvent,
    TResult? Function(String eventId)? getEventDetails,
    TResult? Function(String eventId)? saveEvent,
    TResult? Function(String eventId)? unSaveEvent,
  }) {
    return unSaveEvent?.call(eventId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String status)? getUserEvent,
    TResult Function(String eventId)? getEventDetails,
    TResult Function(String eventId)? saveEvent,
    TResult Function(String eventId)? unSaveEvent,
    required TResult orElse(),
  }) {
    if (unSaveEvent != null) {
      return unSaveEvent(eventId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetUserEvent value) getUserEvent,
    required TResult Function(GetEventDetails value) getEventDetails,
    required TResult Function(SaveEvent value) saveEvent,
    required TResult Function(UnSaveEvent value) unSaveEvent,
  }) {
    return unSaveEvent(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetUserEvent value)? getUserEvent,
    TResult? Function(GetEventDetails value)? getEventDetails,
    TResult? Function(SaveEvent value)? saveEvent,
    TResult? Function(UnSaveEvent value)? unSaveEvent,
  }) {
    return unSaveEvent?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetUserEvent value)? getUserEvent,
    TResult Function(GetEventDetails value)? getEventDetails,
    TResult Function(SaveEvent value)? saveEvent,
    TResult Function(UnSaveEvent value)? unSaveEvent,
    required TResult orElse(),
  }) {
    if (unSaveEvent != null) {
      return unSaveEvent(this);
    }
    return orElse();
  }
}

abstract class UnSaveEvent implements YourEvent {
  const factory UnSaveEvent({required final String eventId}) = _$UnSaveEventImpl;

  String get eventId;

  /// Create a copy of YourEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnSaveEventImplCopyWith<_$UnSaveEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$YourEventState {
  YourEventStatus get status => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  List<UserEventModel>? get userEventModel => throw _privateConstructorUsedError;
  UserEventModel? get eventDetails => throw _privateConstructorUsedError;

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
  $Res call(
      {YourEventStatus status,
      String errorMessage,
      List<UserEventModel>? userEventModel,
      UserEventModel? eventDetails});

  $UserEventModelCopyWith<$Res>? get eventDetails;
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
    Object? eventDetails = freezed,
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
              as List<UserEventModel>?,
      eventDetails: freezed == eventDetails
          ? _value.eventDetails
          : eventDetails // ignore: cast_nullable_to_non_nullable
              as UserEventModel?,
    ) as $Val);
  }

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserEventModelCopyWith<$Res>? get eventDetails {
    if (_value.eventDetails == null) {
      return null;
    }

    return $UserEventModelCopyWith<$Res>(_value.eventDetails!, (value) {
      return _then(_value.copyWith(eventDetails: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$YourEventStateImplCopyWith<$Res> implements $YourEventStateCopyWith<$Res> {
  factory _$$YourEventStateImplCopyWith(_$YourEventStateImpl value, $Res Function(_$YourEventStateImpl) then) =
      __$$YourEventStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {YourEventStatus status,
      String errorMessage,
      List<UserEventModel>? userEventModel,
      UserEventModel? eventDetails});

  @override
  $UserEventModelCopyWith<$Res>? get eventDetails;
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
    Object? eventDetails = freezed,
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
              as List<UserEventModel>?,
      eventDetails: freezed == eventDetails
          ? _value.eventDetails
          : eventDetails // ignore: cast_nullable_to_non_nullable
              as UserEventModel?,
    ));
  }
}

/// @nodoc

class _$YourEventStateImpl implements _YourEventState {
  const _$YourEventStateImpl(
      {this.status = YourEventStatus.initial,
      this.errorMessage = '',
      final List<UserEventModel>? userEventModel,
      this.eventDetails})
      : _userEventModel = userEventModel;

  @override
  @JsonKey()
  final YourEventStatus status;
  @override
  @JsonKey()
  final String errorMessage;
  final List<UserEventModel>? _userEventModel;
  @override
  List<UserEventModel>? get userEventModel {
    final value = _userEventModel;
    if (value == null) return null;
    if (_userEventModel is EqualUnmodifiableListView) return _userEventModel;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final UserEventModel? eventDetails;

  @override
  String toString() {
    return 'YourEventState(status: $status, errorMessage: $errorMessage, userEventModel: $userEventModel, eventDetails: $eventDetails)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$YourEventStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage) &&
            const DeepCollectionEquality().equals(other._userEventModel, _userEventModel) &&
            (identical(other.eventDetails, eventDetails) || other.eventDetails == eventDetails));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, status, errorMessage, const DeepCollectionEquality().hash(_userEventModel), eventDetails);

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
      final List<UserEventModel>? userEventModel,
      final UserEventModel? eventDetails}) = _$YourEventStateImpl;

  @override
  YourEventStatus get status;
  @override
  String get errorMessage;
  @override
  List<UserEventModel>? get userEventModel;
  @override
  UserEventModel? get eventDetails;

  /// Create a copy of YourEventState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$YourEventStateImplCopyWith<_$YourEventStateImpl> get copyWith => throw _privateConstructorUsedError;
}
