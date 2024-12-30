// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'radar_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RadarEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String longitude, String latitude, String radius) getEventWithCoordinate,
    required TResult Function(String id) getEventById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String longitude, String latitude, String radius)? getEventWithCoordinate,
    TResult? Function(String id)? getEventById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String longitude, String latitude, String radius)? getEventWithCoordinate,
    TResult Function(String id)? getEventById,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithCoordinateEvent value) getEventWithCoordinate,
    required TResult Function(GetEventByIdEvent value) getEventById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithCoordinateEvent value)? getEventWithCoordinate,
    TResult? Function(GetEventByIdEvent value)? getEventById,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithCoordinateEvent value)? getEventWithCoordinate,
    TResult Function(GetEventByIdEvent value)? getEventById,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RadarEventCopyWith<$Res> {
  factory $RadarEventCopyWith(RadarEvent value, $Res Function(RadarEvent) then) =
      _$RadarEventCopyWithImpl<$Res, RadarEvent>;
}

/// @nodoc
class _$RadarEventCopyWithImpl<$Res, $Val extends RadarEvent> implements $RadarEventCopyWith<$Res> {
  _$RadarEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetEventWithCoordinateEventImplCopyWith<$Res> {
  factory _$$GetEventWithCoordinateEventImplCopyWith(
          _$GetEventWithCoordinateEventImpl value, $Res Function(_$GetEventWithCoordinateEventImpl) then) =
      __$$GetEventWithCoordinateEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String longitude, String latitude, String radius});
}

/// @nodoc
class __$$GetEventWithCoordinateEventImplCopyWithImpl<$Res>
    extends _$RadarEventCopyWithImpl<$Res, _$GetEventWithCoordinateEventImpl>
    implements _$$GetEventWithCoordinateEventImplCopyWith<$Res> {
  __$$GetEventWithCoordinateEventImplCopyWithImpl(
      _$GetEventWithCoordinateEventImpl _value, $Res Function(_$GetEventWithCoordinateEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? longitude = null,
    Object? latitude = null,
    Object? radius = null,
  }) {
    return _then(_$GetEventWithCoordinateEventImpl(
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as String,
      radius: null == radius
          ? _value.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventWithCoordinateEventImpl implements GetEventWithCoordinateEvent {
  const _$GetEventWithCoordinateEventImpl({required this.longitude, required this.latitude, required this.radius});

  @override
  final String longitude;
  @override
  final String latitude;
  @override
  final String radius;

  @override
  String toString() {
    return 'RadarEvent.getEventWithCoordinate(longitude: $longitude, latitude: $latitude, radius: $radius)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventWithCoordinateEventImpl &&
            (identical(other.longitude, longitude) || other.longitude == longitude) &&
            (identical(other.latitude, latitude) || other.latitude == latitude) &&
            (identical(other.radius, radius) || other.radius == radius));
  }

  @override
  int get hashCode => Object.hash(runtimeType, longitude, latitude, radius);

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventWithCoordinateEventImplCopyWith<_$GetEventWithCoordinateEventImpl> get copyWith =>
      __$$GetEventWithCoordinateEventImplCopyWithImpl<_$GetEventWithCoordinateEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String longitude, String latitude, String radius) getEventWithCoordinate,
    required TResult Function(String id) getEventById,
  }) {
    return getEventWithCoordinate(longitude, latitude, radius);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String longitude, String latitude, String radius)? getEventWithCoordinate,
    TResult? Function(String id)? getEventById,
  }) {
    return getEventWithCoordinate?.call(longitude, latitude, radius);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String longitude, String latitude, String radius)? getEventWithCoordinate,
    TResult Function(String id)? getEventById,
    required TResult orElse(),
  }) {
    if (getEventWithCoordinate != null) {
      return getEventWithCoordinate(longitude, latitude, radius);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithCoordinateEvent value) getEventWithCoordinate,
    required TResult Function(GetEventByIdEvent value) getEventById,
  }) {
    return getEventWithCoordinate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithCoordinateEvent value)? getEventWithCoordinate,
    TResult? Function(GetEventByIdEvent value)? getEventById,
  }) {
    return getEventWithCoordinate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithCoordinateEvent value)? getEventWithCoordinate,
    TResult Function(GetEventByIdEvent value)? getEventById,
    required TResult orElse(),
  }) {
    if (getEventWithCoordinate != null) {
      return getEventWithCoordinate(this);
    }
    return orElse();
  }
}

abstract class GetEventWithCoordinateEvent implements RadarEvent {
  const factory GetEventWithCoordinateEvent(
      {required final String longitude,
      required final String latitude,
      required final String radius}) = _$GetEventWithCoordinateEventImpl;

  String get longitude;
  String get latitude;
  String get radius;

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventWithCoordinateEventImplCopyWith<_$GetEventWithCoordinateEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetEventByIdEventImplCopyWith<$Res> {
  factory _$$GetEventByIdEventImplCopyWith(_$GetEventByIdEventImpl value, $Res Function(_$GetEventByIdEventImpl) then) =
      __$$GetEventByIdEventImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String id});
}

/// @nodoc
class __$$GetEventByIdEventImplCopyWithImpl<$Res> extends _$RadarEventCopyWithImpl<$Res, _$GetEventByIdEventImpl>
    implements _$$GetEventByIdEventImplCopyWith<$Res> {
  __$$GetEventByIdEventImplCopyWithImpl(_$GetEventByIdEventImpl _value, $Res Function(_$GetEventByIdEventImpl) _then)
      : super(_value, _then);

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
  }) {
    return _then(_$GetEventByIdEventImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$GetEventByIdEventImpl implements GetEventByIdEvent {
  const _$GetEventByIdEventImpl({required this.id});

  @override
  final String id;

  @override
  String toString() {
    return 'RadarEvent.getEventById(id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GetEventByIdEventImpl &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GetEventByIdEventImplCopyWith<_$GetEventByIdEventImpl> get copyWith =>
      __$$GetEventByIdEventImplCopyWithImpl<_$GetEventByIdEventImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String longitude, String latitude, String radius) getEventWithCoordinate,
    required TResult Function(String id) getEventById,
  }) {
    return getEventById(id);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String longitude, String latitude, String radius)? getEventWithCoordinate,
    TResult? Function(String id)? getEventById,
  }) {
    return getEventById?.call(id);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String longitude, String latitude, String radius)? getEventWithCoordinate,
    TResult Function(String id)? getEventById,
    required TResult orElse(),
  }) {
    if (getEventById != null) {
      return getEventById(id);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(GetEventWithCoordinateEvent value) getEventWithCoordinate,
    required TResult Function(GetEventByIdEvent value) getEventById,
  }) {
    return getEventById(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(GetEventWithCoordinateEvent value)? getEventWithCoordinate,
    TResult? Function(GetEventByIdEvent value)? getEventById,
  }) {
    return getEventById?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(GetEventWithCoordinateEvent value)? getEventWithCoordinate,
    TResult Function(GetEventByIdEvent value)? getEventById,
    required TResult orElse(),
  }) {
    if (getEventById != null) {
      return getEventById(this);
    }
    return orElse();
  }
}

abstract class GetEventByIdEvent implements RadarEvent {
  const factory GetEventByIdEvent({required final String id}) = _$GetEventByIdEventImpl;

  String get id;

  /// Create a copy of RadarEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GetEventByIdEventImplCopyWith<_$GetEventByIdEventImpl> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$RadarState {
  RadarStatus get status => throw _privateConstructorUsedError;
  String get errorMessage => throw _privateConstructorUsedError;
  EventModel? get coordinateEventModel => throw _privateConstructorUsedError;
  Event? get event => throw _privateConstructorUsedError;

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RadarStateCopyWith<RadarState> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RadarStateCopyWith<$Res> {
  factory $RadarStateCopyWith(RadarState value, $Res Function(RadarState) then) =
      _$RadarStateCopyWithImpl<$Res, RadarState>;
  @useResult
  $Res call({RadarStatus status, String errorMessage, EventModel? coordinateEventModel, Event? event});

  $EventModelCopyWith<$Res>? get coordinateEventModel;
  $EventCopyWith<$Res>? get event;
}

/// @nodoc
class _$RadarStateCopyWithImpl<$Res, $Val extends RadarState> implements $RadarStateCopyWith<$Res> {
  _$RadarStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? coordinateEventModel = freezed,
    Object? event = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as RadarStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      coordinateEventModel: freezed == coordinateEventModel
          ? _value.coordinateEventModel
          : coordinateEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as Event?,
    ) as $Val);
  }

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventModelCopyWith<$Res>? get coordinateEventModel {
    if (_value.coordinateEventModel == null) {
      return null;
    }

    return $EventModelCopyWith<$Res>(_value.coordinateEventModel!, (value) {
      return _then(_value.copyWith(coordinateEventModel: value) as $Val);
    });
  }

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventCopyWith<$Res>? get event {
    if (_value.event == null) {
      return null;
    }

    return $EventCopyWith<$Res>(_value.event!, (value) {
      return _then(_value.copyWith(event: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RadarStateImplCopyWith<$Res> implements $RadarStateCopyWith<$Res> {
  factory _$$RadarStateImplCopyWith(_$RadarStateImpl value, $Res Function(_$RadarStateImpl) then) =
      __$$RadarStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({RadarStatus status, String errorMessage, EventModel? coordinateEventModel, Event? event});

  @override
  $EventModelCopyWith<$Res>? get coordinateEventModel;
  @override
  $EventCopyWith<$Res>? get event;
}

/// @nodoc
class __$$RadarStateImplCopyWithImpl<$Res> extends _$RadarStateCopyWithImpl<$Res, _$RadarStateImpl>
    implements _$$RadarStateImplCopyWith<$Res> {
  __$$RadarStateImplCopyWithImpl(_$RadarStateImpl _value, $Res Function(_$RadarStateImpl) _then) : super(_value, _then);

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? errorMessage = null,
    Object? coordinateEventModel = freezed,
    Object? event = freezed,
  }) {
    return _then(_$RadarStateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as RadarStatus,
      errorMessage: null == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String,
      coordinateEventModel: freezed == coordinateEventModel
          ? _value.coordinateEventModel
          : coordinateEventModel // ignore: cast_nullable_to_non_nullable
              as EventModel?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as Event?,
    ));
  }
}

/// @nodoc

class _$RadarStateImpl implements _RadarState {
  const _$RadarStateImpl(
      {this.status = RadarStatus.initial, this.errorMessage = '', this.coordinateEventModel, this.event});

  @override
  @JsonKey()
  final RadarStatus status;
  @override
  @JsonKey()
  final String errorMessage;
  @override
  final EventModel? coordinateEventModel;
  @override
  final Event? event;

  @override
  String toString() {
    return 'RadarState(status: $status, errorMessage: $errorMessage, coordinateEventModel: $coordinateEventModel, event: $event)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RadarStateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage) &&
            (identical(other.coordinateEventModel, coordinateEventModel) ||
                other.coordinateEventModel == coordinateEventModel) &&
            (identical(other.event, event) || other.event == event));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, errorMessage, coordinateEventModel, event);

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RadarStateImplCopyWith<_$RadarStateImpl> get copyWith =>
      __$$RadarStateImplCopyWithImpl<_$RadarStateImpl>(this, _$identity);
}

abstract class _RadarState implements RadarState {
  const factory _RadarState(
      {final RadarStatus status,
      final String errorMessage,
      final EventModel? coordinateEventModel,
      final Event? event}) = _$RadarStateImpl;

  @override
  RadarStatus get status;
  @override
  String get errorMessage;
  @override
  EventModel? get coordinateEventModel;
  @override
  Event? get event;

  /// Create a copy of RadarState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RadarStateImplCopyWith<_$RadarStateImpl> get copyWith => throw _privateConstructorUsedError;
}
