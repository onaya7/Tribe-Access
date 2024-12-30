// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

EventModel _$EventModelFromJson(Map<String, dynamic> json) {
  return _EventModel.fromJson(json);
}

/// @nodoc
mixin _$EventModel {
  DateTime? get date => throw _privateConstructorUsedError;
  List<Events>? get events => throw _privateConstructorUsedError;

  /// Serializes this EventModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventModelCopyWith<EventModel> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventModelCopyWith<$Res> {
  factory $EventModelCopyWith(EventModel value, $Res Function(EventModel) then) =
      _$EventModelCopyWithImpl<$Res, EventModel>;
  @useResult
  $Res call({DateTime? date, List<Events>? events});
}

/// @nodoc
class _$EventModelCopyWithImpl<$Res, $Val extends EventModel> implements $EventModelCopyWith<$Res> {
  _$EventModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? events = freezed,
  }) {
    return _then(_value.copyWith(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      events: freezed == events
          ? _value.events
          : events // ignore: cast_nullable_to_non_nullable
              as List<Events>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EventModelImplCopyWith<$Res> implements $EventModelCopyWith<$Res> {
  factory _$$EventModelImplCopyWith(_$EventModelImpl value, $Res Function(_$EventModelImpl) then) =
      __$$EventModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime? date, List<Events>? events});
}

/// @nodoc
class __$$EventModelImplCopyWithImpl<$Res> extends _$EventModelCopyWithImpl<$Res, _$EventModelImpl>
    implements _$$EventModelImplCopyWith<$Res> {
  __$$EventModelImplCopyWithImpl(_$EventModelImpl _value, $Res Function(_$EventModelImpl) _then) : super(_value, _then);

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? events = freezed,
  }) {
    return _then(_$EventModelImpl(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      events: freezed == events
          ? _value._events
          : events // ignore: cast_nullable_to_non_nullable
              as List<Events>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventModelImpl implements _EventModel {
  const _$EventModelImpl({this.date, final List<Events>? events}) : _events = events;

  factory _$EventModelImpl.fromJson(Map<String, dynamic> json) => _$$EventModelImplFromJson(json);

  @override
  final DateTime? date;
  final List<Events>? _events;
  @override
  List<Events>? get events {
    final value = _events;
    if (value == null) return null;
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'EventModel(date: $date, events: $events)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            const DeepCollectionEquality().equals(other._events, _events));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, const DeepCollectionEquality().hash(_events));

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith =>
      __$$EventModelImplCopyWithImpl<_$EventModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventModelImplToJson(
      this,
    );
  }
}

abstract class _EventModel implements EventModel {
  const factory _EventModel({final DateTime? date, final List<Events>? events}) = _$EventModelImpl;

  factory _EventModel.fromJson(Map<String, dynamic> json) = _$EventModelImpl.fromJson;

  @override
  DateTime? get date;
  @override
  List<Events>? get events;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith => throw _privateConstructorUsedError;
}

Events _$EventsFromJson(Map<String, dynamic> json) {
  return _Events.fromJson(json);
}

/// @nodoc
mixin _$Events {
  String? get imgUrl => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get event => throw _privateConstructorUsedError;
  String? get venue => throw _privateConstructorUsedError;
  String? get hostImgUrl => throw _privateConstructorUsedError;
  String? get hostName => throw _privateConstructorUsedError;
  DateTime? get eventTime => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;

  /// Serializes this Events to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Events
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventsCopyWith<Events> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventsCopyWith<$Res> {
  factory $EventsCopyWith(Events value, $Res Function(Events) then) = _$EventsCopyWithImpl<$Res, Events>;
  @useResult
  $Res call(
      {String? imgUrl,
      String? title,
      String? event,
      String? venue,
      String? hostImgUrl,
      String? hostName,
      DateTime? eventTime,
      double? latitude,
      double? longitude});
}

/// @nodoc
class _$EventsCopyWithImpl<$Res, $Val extends Events> implements $EventsCopyWith<$Res> {
  _$EventsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Events
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imgUrl = freezed,
    Object? title = freezed,
    Object? event = freezed,
    Object? venue = freezed,
    Object? hostImgUrl = freezed,
    Object? hostName = freezed,
    Object? eventTime = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_value.copyWith(
      imgUrl: freezed == imgUrl
          ? _value.imgUrl
          : imgUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as String?,
      venue: freezed == venue
          ? _value.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as String?,
      hostImgUrl: freezed == hostImgUrl
          ? _value.hostImgUrl
          : hostImgUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      hostName: freezed == hostName
          ? _value.hostName
          : hostName // ignore: cast_nullable_to_non_nullable
              as String?,
      eventTime: freezed == eventTime
          ? _value.eventTime
          : eventTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EventsImplCopyWith<$Res> implements $EventsCopyWith<$Res> {
  factory _$$EventsImplCopyWith(_$EventsImpl value, $Res Function(_$EventsImpl) then) =
      __$$EventsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? imgUrl,
      String? title,
      String? event,
      String? venue,
      String? hostImgUrl,
      String? hostName,
      DateTime? eventTime,
      double? latitude,
      double? longitude});
}

/// @nodoc
class __$$EventsImplCopyWithImpl<$Res> extends _$EventsCopyWithImpl<$Res, _$EventsImpl>
    implements _$$EventsImplCopyWith<$Res> {
  __$$EventsImplCopyWithImpl(_$EventsImpl _value, $Res Function(_$EventsImpl) _then) : super(_value, _then);

  /// Create a copy of Events
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imgUrl = freezed,
    Object? title = freezed,
    Object? event = freezed,
    Object? venue = freezed,
    Object? hostImgUrl = freezed,
    Object? hostName = freezed,
    Object? eventTime = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
  }) {
    return _then(_$EventsImpl(
      imgUrl: freezed == imgUrl
          ? _value.imgUrl
          : imgUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      event: freezed == event
          ? _value.event
          : event // ignore: cast_nullable_to_non_nullable
              as String?,
      venue: freezed == venue
          ? _value.venue
          : venue // ignore: cast_nullable_to_non_nullable
              as String?,
      hostImgUrl: freezed == hostImgUrl
          ? _value.hostImgUrl
          : hostImgUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      hostName: freezed == hostName
          ? _value.hostName
          : hostName // ignore: cast_nullable_to_non_nullable
              as String?,
      eventTime: freezed == eventTime
          ? _value.eventTime
          : eventTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventsImpl implements _Events {
  const _$EventsImpl(
      {this.imgUrl,
      this.title,
      this.event,
      this.venue,
      this.hostImgUrl,
      this.hostName,
      this.eventTime,
      this.latitude,
      this.longitude});

  factory _$EventsImpl.fromJson(Map<String, dynamic> json) => _$$EventsImplFromJson(json);

  @override
  final String? imgUrl;
  @override
  final String? title;
  @override
  final String? event;
  @override
  final String? venue;
  @override
  final String? hostImgUrl;
  @override
  final String? hostName;
  @override
  final DateTime? eventTime;
  @override
  final double? latitude;
  @override
  final double? longitude;

  @override
  String toString() {
    return 'Events(imgUrl: $imgUrl, title: $title, event: $event, venue: $venue, hostImgUrl: $hostImgUrl, hostName: $hostName, eventTime: $eventTime, latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventsImpl &&
            (identical(other.imgUrl, imgUrl) || other.imgUrl == imgUrl) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.venue, venue) || other.venue == venue) &&
            (identical(other.hostImgUrl, hostImgUrl) || other.hostImgUrl == hostImgUrl) &&
            (identical(other.hostName, hostName) || other.hostName == hostName) &&
            (identical(other.eventTime, eventTime) || other.eventTime == eventTime) &&
            (identical(other.latitude, latitude) || other.latitude == latitude) &&
            (identical(other.longitude, longitude) || other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, imgUrl, title, event, venue, hostImgUrl, hostName, eventTime, latitude, longitude);

  /// Create a copy of Events
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventsImplCopyWith<_$EventsImpl> get copyWith => __$$EventsImplCopyWithImpl<_$EventsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventsImplToJson(
      this,
    );
  }
}

abstract class _Events implements Events {
  const factory _Events(
      {final String? imgUrl,
      final String? title,
      final String? event,
      final String? venue,
      final String? hostImgUrl,
      final String? hostName,
      final DateTime? eventTime,
      final double? latitude,
      final double? longitude}) = _$EventsImpl;

  factory _Events.fromJson(Map<String, dynamic> json) = _$EventsImpl.fromJson;

  @override
  String? get imgUrl;
  @override
  String? get title;
  @override
  String? get event;
  @override
  String? get venue;
  @override
  String? get hostImgUrl;
  @override
  String? get hostName;
  @override
  DateTime? get eventTime;
  @override
  double? get latitude;
  @override
  double? get longitude;

  /// Create a copy of Events
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventsImplCopyWith<_$EventsImpl> get copyWith => throw _privateConstructorUsedError;
}
