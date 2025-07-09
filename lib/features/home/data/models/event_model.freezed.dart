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
  @JsonKey(name: 'events')
  List<Event>? get events => throw _privateConstructorUsedError;
  @JsonKey(name: 'metadata')
  Metadata? get metadata => throw _privateConstructorUsedError;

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
  $Res call({@JsonKey(name: 'events') List<Event>? events, @JsonKey(name: 'metadata') Metadata? metadata});

  $MetadataCopyWith<$Res>? get metadata;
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
    Object? events = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      events: freezed == events
          ? _value.events
          : events // ignore: cast_nullable_to_non_nullable
              as List<Event>?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Metadata?,
    ) as $Val);
  }

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MetadataCopyWith<$Res>? get metadata {
    if (_value.metadata == null) {
      return null;
    }

    return $MetadataCopyWith<$Res>(_value.metadata!, (value) {
      return _then(_value.copyWith(metadata: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventModelImplCopyWith<$Res> implements $EventModelCopyWith<$Res> {
  factory _$$EventModelImplCopyWith(_$EventModelImpl value, $Res Function(_$EventModelImpl) then) =
      __$$EventModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'events') List<Event>? events, @JsonKey(name: 'metadata') Metadata? metadata});

  @override
  $MetadataCopyWith<$Res>? get metadata;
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
    Object? events = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$EventModelImpl(
      events: freezed == events
          ? _value._events
          : events // ignore: cast_nullable_to_non_nullable
              as List<Event>?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Metadata?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventModelImpl implements _EventModel {
  const _$EventModelImpl({@JsonKey(name: 'events') final List<Event>? events, @JsonKey(name: 'metadata') this.metadata})
      : _events = events;

  factory _$EventModelImpl.fromJson(Map<String, dynamic> json) => _$$EventModelImplFromJson(json);

  final List<Event>? _events;
  @override
  @JsonKey(name: 'events')
  List<Event>? get events {
    final value = _events;
    if (value == null) return null;
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'metadata')
  final Metadata? metadata;

  @override
  String toString() {
    return 'EventModel(events: $events, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventModelImpl &&
            const DeepCollectionEquality().equals(other._events, _events) &&
            (identical(other.metadata, metadata) || other.metadata == metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(_events), metadata);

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
  const factory _EventModel(
      {@JsonKey(name: 'events') final List<Event>? events,
      @JsonKey(name: 'metadata') final Metadata? metadata}) = _$EventModelImpl;

  factory _EventModel.fromJson(Map<String, dynamic> json) = _$EventModelImpl.fromJson;

  @override
  @JsonKey(name: 'events')
  List<Event>? get events;
  @override
  @JsonKey(name: 'metadata')
  Metadata? get metadata;

  /// Create a copy of EventModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventModelImplCopyWith<_$EventModelImpl> get copyWith => throw _privateConstructorUsedError;
}

Event _$EventFromJson(Map<String, dynamic> json) {
  return _Event.fromJson(json);
}

/// @nodoc
mixin _$Event {
  @JsonKey(name: 'date')
  Date? get date => throw _privateConstructorUsedError;
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'title')
  String? get title => throw _privateConstructorUsedError;
  @JsonKey(name: 'description')
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'isExternalEvent')
  bool? get isExternalEvent => throw _privateConstructorUsedError;
  @JsonKey(name: 'hostImage')
  String? get hostImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'hostname')
  String? get hostname => throw _privateConstructorUsedError;
  @JsonKey(name: 'hostNumber')
  String? get hostNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'hostEmailAddress')
  String? get hostEmailAddress => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdBy')
  String? get createdBy => throw _privateConstructorUsedError;
  @JsonKey(name: 'location')
  Location? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'tags')
  List<String>? get tags => throw _privateConstructorUsedError;
  @JsonKey(name: 'capacity')
  int? get capacity => throw _privateConstructorUsedError;
  @JsonKey(name: 'tickets')
  List<String>? get tickets => throw _privateConstructorUsedError;
  @JsonKey(name: 'imageUrls')
  List<String>? get imageUrls => throw _privateConstructorUsedError;
  @JsonKey(name: 'visibility')
  String? get visibility => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'socialLinks')
  SocialLinks? get socialLinks => throw _privateConstructorUsedError;
  @JsonKey(name: 'paymentProviders')
  List<PaymentProvider>? get paymentProviders => throw _privateConstructorUsedError;
  @JsonKey(name: 'eventType')
  String? get eventType => throw _privateConstructorUsedError;
  @JsonKey(name: 'repeats')
  int? get repeats => throw _privateConstructorUsedError;
  @JsonKey(name: 'currency')
  String? get currency => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalTicketsSold')
  int? get totalTicketsSold => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketsVariation')
  String? get ticketsVariation => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;
  @JsonKey(name: 'id')
  String? get eventId => throw _privateConstructorUsedError;

  /// Serializes this Event to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventCopyWith<Event> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventCopyWith<$Res> {
  factory $EventCopyWith(Event value, $Res Function(Event) then) = _$EventCopyWithImpl<$Res, Event>;
  @useResult
  $Res call(
      {@JsonKey(name: 'date') Date? date,
      @JsonKey(name: '_id') String? id,
      @JsonKey(name: 'title') String? title,
      @JsonKey(name: 'description') String? description,
      @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
      @JsonKey(name: 'hostImage') String? hostImage,
      @JsonKey(name: 'hostname') String? hostname,
      @JsonKey(name: 'hostNumber') String? hostNumber,
      @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
      @JsonKey(name: 'createdBy') String? createdBy,
      @JsonKey(name: 'location') Location? location,
      @JsonKey(name: 'tags') List<String>? tags,
      @JsonKey(name: 'capacity') int? capacity,
      @JsonKey(name: 'tickets') List<String>? tickets,
      @JsonKey(name: 'imageUrls') List<String>? imageUrls,
      @JsonKey(name: 'visibility') String? visibility,
      @JsonKey(name: 'status') String? status,
      @JsonKey(name: 'socialLinks') SocialLinks? socialLinks,
      @JsonKey(name: 'paymentProviders') List<PaymentProvider>? paymentProviders,
      @JsonKey(name: 'eventType') String? eventType,
      @JsonKey(name: 'repeats') int? repeats,
      @JsonKey(name: 'currency') String? currency,
      @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
      @JsonKey(name: 'ticketsVariation') String? ticketsVariation,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'updatedAt') DateTime? updatedAt,
      @JsonKey(name: '__v') int? v,
      @JsonKey(name: 'id') String? eventId});

  $DateCopyWith<$Res>? get date;
  $LocationCopyWith<$Res>? get location;
  $SocialLinksCopyWith<$Res>? get socialLinks;
}

/// @nodoc
class _$EventCopyWithImpl<$Res, $Val extends Event> implements $EventCopyWith<$Res> {
  _$EventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? isExternalEvent = freezed,
    Object? hostImage = freezed,
    Object? hostname = freezed,
    Object? hostNumber = freezed,
    Object? hostEmailAddress = freezed,
    Object? createdBy = freezed,
    Object? location = freezed,
    Object? tags = freezed,
    Object? capacity = freezed,
    Object? tickets = freezed,
    Object? imageUrls = freezed,
    Object? visibility = freezed,
    Object? status = freezed,
    Object? socialLinks = freezed,
    Object? paymentProviders = freezed,
    Object? eventType = freezed,
    Object? repeats = freezed,
    Object? currency = freezed,
    Object? totalTicketsSold = freezed,
    Object? ticketsVariation = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
    Object? eventId = freezed,
  }) {
    return _then(_value.copyWith(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as Date?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isExternalEvent: freezed == isExternalEvent
          ? _value.isExternalEvent
          : isExternalEvent // ignore: cast_nullable_to_non_nullable
              as bool?,
      hostImage: freezed == hostImage
          ? _value.hostImage
          : hostImage // ignore: cast_nullable_to_non_nullable
              as String?,
      hostname: freezed == hostname
          ? _value.hostname
          : hostname // ignore: cast_nullable_to_non_nullable
              as String?,
      hostNumber: freezed == hostNumber
          ? _value.hostNumber
          : hostNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      hostEmailAddress: freezed == hostEmailAddress
          ? _value.hostEmailAddress
          : hostEmailAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location?,
      tags: freezed == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      capacity: freezed == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int?,
      tickets: freezed == tickets
          ? _value.tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      imageUrls: freezed == imageUrls
          ? _value.imageUrls
          : imageUrls // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      visibility: freezed == visibility
          ? _value.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      socialLinks: freezed == socialLinks
          ? _value.socialLinks
          : socialLinks // ignore: cast_nullable_to_non_nullable
              as SocialLinks?,
      paymentProviders: freezed == paymentProviders
          ? _value.paymentProviders
          : paymentProviders // ignore: cast_nullable_to_non_nullable
              as List<PaymentProvider>?,
      eventType: freezed == eventType
          ? _value.eventType
          : eventType // ignore: cast_nullable_to_non_nullable
              as String?,
      repeats: freezed == repeats
          ? _value.repeats
          : repeats // ignore: cast_nullable_to_non_nullable
              as int?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      totalTicketsSold: freezed == totalTicketsSold
          ? _value.totalTicketsSold
          : totalTicketsSold // ignore: cast_nullable_to_non_nullable
              as int?,
      ticketsVariation: freezed == ticketsVariation
          ? _value.ticketsVariation
          : ticketsVariation // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      v: freezed == v
          ? _value.v
          : v // ignore: cast_nullable_to_non_nullable
              as int?,
      eventId: freezed == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DateCopyWith<$Res>? get date {
    if (_value.date == null) {
      return null;
    }

    return $DateCopyWith<$Res>(_value.date!, (value) {
      return _then(_value.copyWith(date: value) as $Val);
    });
  }

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $LocationCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SocialLinksCopyWith<$Res>? get socialLinks {
    if (_value.socialLinks == null) {
      return null;
    }

    return $SocialLinksCopyWith<$Res>(_value.socialLinks!, (value) {
      return _then(_value.copyWith(socialLinks: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$EventImplCopyWith<$Res> implements $EventCopyWith<$Res> {
  factory _$$EventImplCopyWith(_$EventImpl value, $Res Function(_$EventImpl) then) = __$$EventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'date') Date? date,
      @JsonKey(name: '_id') String? id,
      @JsonKey(name: 'title') String? title,
      @JsonKey(name: 'description') String? description,
      @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
      @JsonKey(name: 'hostImage') String? hostImage,
      @JsonKey(name: 'hostname') String? hostname,
      @JsonKey(name: 'hostNumber') String? hostNumber,
      @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
      @JsonKey(name: 'createdBy') String? createdBy,
      @JsonKey(name: 'location') Location? location,
      @JsonKey(name: 'tags') List<String>? tags,
      @JsonKey(name: 'capacity') int? capacity,
      @JsonKey(name: 'tickets') List<String>? tickets,
      @JsonKey(name: 'imageUrls') List<String>? imageUrls,
      @JsonKey(name: 'visibility') String? visibility,
      @JsonKey(name: 'status') String? status,
      @JsonKey(name: 'socialLinks') SocialLinks? socialLinks,
      @JsonKey(name: 'paymentProviders') List<PaymentProvider>? paymentProviders,
      @JsonKey(name: 'eventType') String? eventType,
      @JsonKey(name: 'repeats') int? repeats,
      @JsonKey(name: 'currency') String? currency,
      @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
      @JsonKey(name: 'ticketsVariation') String? ticketsVariation,
      @JsonKey(name: 'createdAt') DateTime? createdAt,
      @JsonKey(name: 'updatedAt') DateTime? updatedAt,
      @JsonKey(name: '__v') int? v,
      @JsonKey(name: 'id') String? eventId});

  @override
  $DateCopyWith<$Res>? get date;
  @override
  $LocationCopyWith<$Res>? get location;
  @override
  $SocialLinksCopyWith<$Res>? get socialLinks;
}

/// @nodoc
class __$$EventImplCopyWithImpl<$Res> extends _$EventCopyWithImpl<$Res, _$EventImpl>
    implements _$$EventImplCopyWith<$Res> {
  __$$EventImplCopyWithImpl(_$EventImpl _value, $Res Function(_$EventImpl) _then) : super(_value, _then);

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? isExternalEvent = freezed,
    Object? hostImage = freezed,
    Object? hostname = freezed,
    Object? hostNumber = freezed,
    Object? hostEmailAddress = freezed,
    Object? createdBy = freezed,
    Object? location = freezed,
    Object? tags = freezed,
    Object? capacity = freezed,
    Object? tickets = freezed,
    Object? imageUrls = freezed,
    Object? visibility = freezed,
    Object? status = freezed,
    Object? socialLinks = freezed,
    Object? paymentProviders = freezed,
    Object? eventType = freezed,
    Object? repeats = freezed,
    Object? currency = freezed,
    Object? totalTicketsSold = freezed,
    Object? ticketsVariation = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
    Object? eventId = freezed,
  }) {
    return _then(_$EventImpl(
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as Date?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isExternalEvent: freezed == isExternalEvent
          ? _value.isExternalEvent
          : isExternalEvent // ignore: cast_nullable_to_non_nullable
              as bool?,
      hostImage: freezed == hostImage
          ? _value.hostImage
          : hostImage // ignore: cast_nullable_to_non_nullable
              as String?,
      hostname: freezed == hostname
          ? _value.hostname
          : hostname // ignore: cast_nullable_to_non_nullable
              as String?,
      hostNumber: freezed == hostNumber
          ? _value.hostNumber
          : hostNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      hostEmailAddress: freezed == hostEmailAddress
          ? _value.hostEmailAddress
          : hostEmailAddress // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as Location?,
      tags: freezed == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      capacity: freezed == capacity
          ? _value.capacity
          : capacity // ignore: cast_nullable_to_non_nullable
              as int?,
      tickets: freezed == tickets
          ? _value._tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      imageUrls: freezed == imageUrls
          ? _value._imageUrls
          : imageUrls // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      visibility: freezed == visibility
          ? _value.visibility
          : visibility // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      socialLinks: freezed == socialLinks
          ? _value.socialLinks
          : socialLinks // ignore: cast_nullable_to_non_nullable
              as SocialLinks?,
      paymentProviders: freezed == paymentProviders
          ? _value._paymentProviders
          : paymentProviders // ignore: cast_nullable_to_non_nullable
              as List<PaymentProvider>?,
      eventType: freezed == eventType
          ? _value.eventType
          : eventType // ignore: cast_nullable_to_non_nullable
              as String?,
      repeats: freezed == repeats
          ? _value.repeats
          : repeats // ignore: cast_nullable_to_non_nullable
              as int?,
      currency: freezed == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String?,
      totalTicketsSold: freezed == totalTicketsSold
          ? _value.totalTicketsSold
          : totalTicketsSold // ignore: cast_nullable_to_non_nullable
              as int?,
      ticketsVariation: freezed == ticketsVariation
          ? _value.ticketsVariation
          : ticketsVariation // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      v: freezed == v
          ? _value.v
          : v // ignore: cast_nullable_to_non_nullable
              as int?,
      eventId: freezed == eventId
          ? _value.eventId
          : eventId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EventImpl implements _Event {
  const _$EventImpl(
      {@JsonKey(name: 'date') this.date,
      @JsonKey(name: '_id') this.id,
      @JsonKey(name: 'title') this.title,
      @JsonKey(name: 'description') this.description,
      @JsonKey(name: 'isExternalEvent') this.isExternalEvent,
      @JsonKey(name: 'hostImage') this.hostImage,
      @JsonKey(name: 'hostname') this.hostname,
      @JsonKey(name: 'hostNumber') this.hostNumber,
      @JsonKey(name: 'hostEmailAddress') this.hostEmailAddress,
      @JsonKey(name: 'createdBy') this.createdBy,
      @JsonKey(name: 'location') this.location,
      @JsonKey(name: 'tags') final List<String>? tags,
      @JsonKey(name: 'capacity') this.capacity,
      @JsonKey(name: 'tickets') final List<String>? tickets,
      @JsonKey(name: 'imageUrls') final List<String>? imageUrls,
      @JsonKey(name: 'visibility') this.visibility,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'socialLinks') this.socialLinks,
      @JsonKey(name: 'paymentProviders') final List<PaymentProvider>? paymentProviders,
      @JsonKey(name: 'eventType') this.eventType,
      @JsonKey(name: 'repeats') this.repeats,
      @JsonKey(name: 'currency') this.currency,
      @JsonKey(name: 'totalTicketsSold') this.totalTicketsSold,
      @JsonKey(name: 'ticketsVariation') this.ticketsVariation,
      @JsonKey(name: 'createdAt') this.createdAt,
      @JsonKey(name: 'updatedAt') this.updatedAt,
      @JsonKey(name: '__v') this.v,
      @JsonKey(name: 'id') this.eventId})
      : _tags = tags,
        _tickets = tickets,
        _imageUrls = imageUrls,
        _paymentProviders = paymentProviders;

  factory _$EventImpl.fromJson(Map<String, dynamic> json) => _$$EventImplFromJson(json);

  @override
  @JsonKey(name: 'date')
  final Date? date;
  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey(name: 'title')
  final String? title;
  @override
  @JsonKey(name: 'description')
  final String? description;
  @override
  @JsonKey(name: 'isExternalEvent')
  final bool? isExternalEvent;
  @override
  @JsonKey(name: 'hostImage')
  final String? hostImage;
  @override
  @JsonKey(name: 'hostname')
  final String? hostname;
  @override
  @JsonKey(name: 'hostNumber')
  final String? hostNumber;
  @override
  @JsonKey(name: 'hostEmailAddress')
  final String? hostEmailAddress;
  @override
  @JsonKey(name: 'createdBy')
  final String? createdBy;
  @override
  @JsonKey(name: 'location')
  final Location? location;
  final List<String>? _tags;
  @override
  @JsonKey(name: 'tags')
  List<String>? get tags {
    final value = _tags;
    if (value == null) return null;
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'capacity')
  final int? capacity;
  final List<String>? _tickets;
  @override
  @JsonKey(name: 'tickets')
  List<String>? get tickets {
    final value = _tickets;
    if (value == null) return null;
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _imageUrls;
  @override
  @JsonKey(name: 'imageUrls')
  List<String>? get imageUrls {
    final value = _imageUrls;
    if (value == null) return null;
    if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'visibility')
  final String? visibility;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'socialLinks')
  final SocialLinks? socialLinks;
  final List<PaymentProvider>? _paymentProviders;
  @override
  @JsonKey(name: 'paymentProviders')
  List<PaymentProvider>? get paymentProviders {
    final value = _paymentProviders;
    if (value == null) return null;
    if (_paymentProviders is EqualUnmodifiableListView) return _paymentProviders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'eventType')
  final String? eventType;
  @override
  @JsonKey(name: 'repeats')
  final int? repeats;
  @override
  @JsonKey(name: 'currency')
  final String? currency;
  @override
  @JsonKey(name: 'totalTicketsSold')
  final int? totalTicketsSold;
  @override
  @JsonKey(name: 'ticketsVariation')
  final String? ticketsVariation;
  @override
  @JsonKey(name: 'createdAt')
  final DateTime? createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  final DateTime? updatedAt;
  @override
  @JsonKey(name: '__v')
  final int? v;
  @override
  @JsonKey(name: 'id')
  final String? eventId;

  @override
  String toString() {
    return 'Event(date: $date, id: $id, title: $title, description: $description, isExternalEvent: $isExternalEvent, hostImage: $hostImage, hostname: $hostname, hostNumber: $hostNumber, hostEmailAddress: $hostEmailAddress, createdBy: $createdBy, location: $location, tags: $tags, capacity: $capacity, tickets: $tickets, imageUrls: $imageUrls, visibility: $visibility, status: $status, socialLinks: $socialLinks, paymentProviders: $paymentProviders, eventType: $eventType, repeats: $repeats, currency: $currency, totalTicketsSold: $totalTicketsSold, ticketsVariation: $ticketsVariation, createdAt: $createdAt, updatedAt: $updatedAt, v: $v, eventId: $eventId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) || other.description == description) &&
            (identical(other.isExternalEvent, isExternalEvent) || other.isExternalEvent == isExternalEvent) &&
            (identical(other.hostImage, hostImage) || other.hostImage == hostImage) &&
            (identical(other.hostname, hostname) || other.hostname == hostname) &&
            (identical(other.hostNumber, hostNumber) || other.hostNumber == hostNumber) &&
            (identical(other.hostEmailAddress, hostEmailAddress) || other.hostEmailAddress == hostEmailAddress) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.location, location) || other.location == location) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.capacity, capacity) || other.capacity == capacity) &&
            const DeepCollectionEquality().equals(other._tickets, _tickets) &&
            const DeepCollectionEquality().equals(other._imageUrls, _imageUrls) &&
            (identical(other.visibility, visibility) || other.visibility == visibility) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.socialLinks, socialLinks) || other.socialLinks == socialLinks) &&
            const DeepCollectionEquality().equals(other._paymentProviders, _paymentProviders) &&
            (identical(other.eventType, eventType) || other.eventType == eventType) &&
            (identical(other.repeats, repeats) || other.repeats == repeats) &&
            (identical(other.currency, currency) || other.currency == currency) &&
            (identical(other.totalTicketsSold, totalTicketsSold) || other.totalTicketsSold == totalTicketsSold) &&
            (identical(other.ticketsVariation, ticketsVariation) || other.ticketsVariation == ticketsVariation) &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v) &&
            (identical(other.eventId, eventId) || other.eventId == eventId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        date,
        id,
        title,
        description,
        isExternalEvent,
        hostImage,
        hostname,
        hostNumber,
        hostEmailAddress,
        createdBy,
        location,
        const DeepCollectionEquality().hash(_tags),
        capacity,
        const DeepCollectionEquality().hash(_tickets),
        const DeepCollectionEquality().hash(_imageUrls),
        visibility,
        status,
        socialLinks,
        const DeepCollectionEquality().hash(_paymentProviders),
        eventType,
        repeats,
        currency,
        totalTicketsSold,
        ticketsVariation,
        createdAt,
        updatedAt,
        v,
        eventId
      ]);

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventImplCopyWith<_$EventImpl> get copyWith => __$$EventImplCopyWithImpl<_$EventImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventImplToJson(
      this,
    );
  }
}

abstract class _Event implements Event {
  const factory _Event(
      {@JsonKey(name: 'date') final Date? date,
      @JsonKey(name: '_id') final String? id,
      @JsonKey(name: 'title') final String? title,
      @JsonKey(name: 'description') final String? description,
      @JsonKey(name: 'isExternalEvent') final bool? isExternalEvent,
      @JsonKey(name: 'hostImage') final String? hostImage,
      @JsonKey(name: 'hostname') final String? hostname,
      @JsonKey(name: 'hostNumber') final String? hostNumber,
      @JsonKey(name: 'hostEmailAddress') final String? hostEmailAddress,
      @JsonKey(name: 'createdBy') final String? createdBy,
      @JsonKey(name: 'location') final Location? location,
      @JsonKey(name: 'tags') final List<String>? tags,
      @JsonKey(name: 'capacity') final int? capacity,
      @JsonKey(name: 'tickets') final List<String>? tickets,
      @JsonKey(name: 'imageUrls') final List<String>? imageUrls,
      @JsonKey(name: 'visibility') final String? visibility,
      @JsonKey(name: 'status') final String? status,
      @JsonKey(name: 'socialLinks') final SocialLinks? socialLinks,
      @JsonKey(name: 'paymentProviders') final List<PaymentProvider>? paymentProviders,
      @JsonKey(name: 'eventType') final String? eventType,
      @JsonKey(name: 'repeats') final int? repeats,
      @JsonKey(name: 'currency') final String? currency,
      @JsonKey(name: 'totalTicketsSold') final int? totalTicketsSold,
      @JsonKey(name: 'ticketsVariation') final String? ticketsVariation,
      @JsonKey(name: 'createdAt') final DateTime? createdAt,
      @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
      @JsonKey(name: '__v') final int? v,
      @JsonKey(name: 'id') final String? eventId}) = _$EventImpl;

  factory _Event.fromJson(Map<String, dynamic> json) = _$EventImpl.fromJson;

  @override
  @JsonKey(name: 'date')
  Date? get date;
  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  @JsonKey(name: 'title')
  String? get title;
  @override
  @JsonKey(name: 'description')
  String? get description;
  @override
  @JsonKey(name: 'isExternalEvent')
  bool? get isExternalEvent;
  @override
  @JsonKey(name: 'hostImage')
  String? get hostImage;
  @override
  @JsonKey(name: 'hostname')
  String? get hostname;
  @override
  @JsonKey(name: 'hostNumber')
  String? get hostNumber;
  @override
  @JsonKey(name: 'hostEmailAddress')
  String? get hostEmailAddress;
  @override
  @JsonKey(name: 'createdBy')
  String? get createdBy;
  @override
  @JsonKey(name: 'location')
  Location? get location;
  @override
  @JsonKey(name: 'tags')
  List<String>? get tags;
  @override
  @JsonKey(name: 'capacity')
  int? get capacity;
  @override
  @JsonKey(name: 'tickets')
  List<String>? get tickets;
  @override
  @JsonKey(name: 'imageUrls')
  List<String>? get imageUrls;
  @override
  @JsonKey(name: 'visibility')
  String? get visibility;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'socialLinks')
  SocialLinks? get socialLinks;
  @override
  @JsonKey(name: 'paymentProviders')
  List<PaymentProvider>? get paymentProviders;
  @override
  @JsonKey(name: 'eventType')
  String? get eventType;
  @override
  @JsonKey(name: 'repeats')
  int? get repeats;
  @override
  @JsonKey(name: 'currency')
  String? get currency;
  @override
  @JsonKey(name: 'totalTicketsSold')
  int? get totalTicketsSold;
  @override
  @JsonKey(name: 'ticketsVariation')
  String? get ticketsVariation;
  @override
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;
  @override
  @JsonKey(name: 'id')
  String? get eventId;

  /// Create a copy of Event
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventImplCopyWith<_$EventImpl> get copyWith => throw _privateConstructorUsedError;
}

Date _$DateFromJson(Map<String, dynamic> json) {
  return _Date.fromJson(json);
}

/// @nodoc
mixin _$Date {
  @JsonKey(name: 'start')
  DateTime? get start => throw _privateConstructorUsedError;
  @JsonKey(name: 'end')
  DateTime? get end => throw _privateConstructorUsedError;

  /// Serializes this Date to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DateCopyWith<Date> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DateCopyWith<$Res> {
  factory $DateCopyWith(Date value, $Res Function(Date) then) = _$DateCopyWithImpl<$Res, Date>;
  @useResult
  $Res call({@JsonKey(name: 'start') DateTime? start, @JsonKey(name: 'end') DateTime? end});
}

/// @nodoc
class _$DateCopyWithImpl<$Res, $Val extends Date> implements $DateCopyWith<$Res> {
  _$DateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? start = freezed,
    Object? end = freezed,
  }) {
    return _then(_value.copyWith(
      start: freezed == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      end: freezed == end
          ? _value.end
          : end // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DateImplCopyWith<$Res> implements $DateCopyWith<$Res> {
  factory _$$DateImplCopyWith(_$DateImpl value, $Res Function(_$DateImpl) then) = __$$DateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'start') DateTime? start, @JsonKey(name: 'end') DateTime? end});
}

/// @nodoc
class __$$DateImplCopyWithImpl<$Res> extends _$DateCopyWithImpl<$Res, _$DateImpl> implements _$$DateImplCopyWith<$Res> {
  __$$DateImplCopyWithImpl(_$DateImpl _value, $Res Function(_$DateImpl) _then) : super(_value, _then);

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? start = freezed,
    Object? end = freezed,
  }) {
    return _then(_$DateImpl(
      start: freezed == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      end: freezed == end
          ? _value.end
          : end // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DateImpl implements _Date {
  const _$DateImpl({@JsonKey(name: 'start') this.start, @JsonKey(name: 'end') this.end});

  factory _$DateImpl.fromJson(Map<String, dynamic> json) => _$$DateImplFromJson(json);

  @override
  @JsonKey(name: 'start')
  final DateTime? start;
  @override
  @JsonKey(name: 'end')
  final DateTime? end;

  @override
  String toString() {
    return 'Date(start: $start, end: $end)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DateImpl &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.end, end) || other.end == end));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, start, end);

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DateImplCopyWith<_$DateImpl> get copyWith => __$$DateImplCopyWithImpl<_$DateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DateImplToJson(
      this,
    );
  }
}

abstract class _Date implements Date {
  const factory _Date({@JsonKey(name: 'start') final DateTime? start, @JsonKey(name: 'end') final DateTime? end}) =
      _$DateImpl;

  factory _Date.fromJson(Map<String, dynamic> json) = _$DateImpl.fromJson;

  @override
  @JsonKey(name: 'start')
  DateTime? get start;
  @override
  @JsonKey(name: 'end')
  DateTime? get end;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DateImplCopyWith<_$DateImpl> get copyWith => throw _privateConstructorUsedError;
}

Location _$LocationFromJson(Map<String, dynamic> json) {
  return _Location.fromJson(json);
}

/// @nodoc
mixin _$Location {
  @JsonKey(name: 'type')
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: 'coordinates')
  List<double>? get coordinates => throw _privateConstructorUsedError;
  @JsonKey(name: 'address')
  String? get address => throw _privateConstructorUsedError;
  @JsonKey(name: 'placeName')
  String? get placeName => throw _privateConstructorUsedError;

  /// Serializes this Location to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationCopyWith<Location> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationCopyWith<$Res> {
  factory $LocationCopyWith(Location value, $Res Function(Location) then) = _$LocationCopyWithImpl<$Res, Location>;
  @useResult
  $Res call(
      {@JsonKey(name: 'type') String? type,
      @JsonKey(name: 'coordinates') List<double>? coordinates,
      @JsonKey(name: 'address') String? address,
      @JsonKey(name: 'placeName') String? placeName});
}

/// @nodoc
class _$LocationCopyWithImpl<$Res, $Val extends Location> implements $LocationCopyWith<$Res> {
  _$LocationCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? coordinates = freezed,
    Object? address = freezed,
    Object? placeName = freezed,
  }) {
    return _then(_value.copyWith(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      coordinates: freezed == coordinates
          ? _value.coordinates
          : coordinates // ignore: cast_nullable_to_non_nullable
              as List<double>?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      placeName: freezed == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationImplCopyWith<$Res> implements $LocationCopyWith<$Res> {
  factory _$$LocationImplCopyWith(_$LocationImpl value, $Res Function(_$LocationImpl) then) =
      __$$LocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'type') String? type,
      @JsonKey(name: 'coordinates') List<double>? coordinates,
      @JsonKey(name: 'address') String? address,
      @JsonKey(name: 'placeName') String? placeName});
}

/// @nodoc
class __$$LocationImplCopyWithImpl<$Res> extends _$LocationCopyWithImpl<$Res, _$LocationImpl>
    implements _$$LocationImplCopyWith<$Res> {
  __$$LocationImplCopyWithImpl(_$LocationImpl _value, $Res Function(_$LocationImpl) _then) : super(_value, _then);

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
    Object? coordinates = freezed,
    Object? address = freezed,
    Object? placeName = freezed,
  }) {
    return _then(_$LocationImpl(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      coordinates: freezed == coordinates
          ? _value._coordinates
          : coordinates // ignore: cast_nullable_to_non_nullable
              as List<double>?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      placeName: freezed == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationImpl implements _Location {
  const _$LocationImpl(
      {@JsonKey(name: 'type') this.type,
      @JsonKey(name: 'coordinates') final List<double>? coordinates,
      @JsonKey(name: 'address') this.address,
      @JsonKey(name: 'placeName') this.placeName})
      : _coordinates = coordinates;

  factory _$LocationImpl.fromJson(Map<String, dynamic> json) => _$$LocationImplFromJson(json);

  @override
  @JsonKey(name: 'type')
  final String? type;
  final List<double>? _coordinates;
  @override
  @JsonKey(name: 'coordinates')
  List<double>? get coordinates {
    final value = _coordinates;
    if (value == null) return null;
    if (_coordinates is EqualUnmodifiableListView) return _coordinates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'address')
  final String? address;
  @override
  @JsonKey(name: 'placeName')
  final String? placeName;

  @override
  String toString() {
    return 'Location(type: $type, coordinates: $coordinates, address: $address, placeName: $placeName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationImpl &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._coordinates, _coordinates) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.placeName, placeName) || other.placeName == placeName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, type, const DeepCollectionEquality().hash(_coordinates), address, placeName);

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      __$$LocationImplCopyWithImpl<_$LocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationImplToJson(
      this,
    );
  }
}

abstract class _Location implements Location {
  const factory _Location(
      {@JsonKey(name: 'type') final String? type,
      @JsonKey(name: 'coordinates') final List<double>? coordinates,
      @JsonKey(name: 'address') final String? address,
      @JsonKey(name: 'placeName') final String? placeName}) = _$LocationImpl;

  factory _Location.fromJson(Map<String, dynamic> json) = _$LocationImpl.fromJson;

  @override
  @JsonKey(name: 'type')
  String? get type;
  @override
  @JsonKey(name: 'coordinates')
  List<double>? get coordinates;
  @override
  @JsonKey(name: 'address')
  String? get address;
  @override
  @JsonKey(name: 'placeName')
  String? get placeName;

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith => throw _privateConstructorUsedError;
}

PaymentProvider _$PaymentProviderFromJson(Map<String, dynamic> json) {
  return _PaymentProvider.fromJson(json);
}

/// @nodoc
mixin _$PaymentProvider {
  @JsonKey(name: 'type')
  String? get type => throw _privateConstructorUsedError;

  /// Serializes this PaymentProvider to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentProviderCopyWith<PaymentProvider> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentProviderCopyWith<$Res> {
  factory $PaymentProviderCopyWith(PaymentProvider value, $Res Function(PaymentProvider) then) =
      _$PaymentProviderCopyWithImpl<$Res, PaymentProvider>;
  @useResult
  $Res call({@JsonKey(name: 'type') String? type});
}

/// @nodoc
class _$PaymentProviderCopyWithImpl<$Res, $Val extends PaymentProvider> implements $PaymentProviderCopyWith<$Res> {
  _$PaymentProviderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
  }) {
    return _then(_value.copyWith(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentProviderImplCopyWith<$Res> implements $PaymentProviderCopyWith<$Res> {
  factory _$$PaymentProviderImplCopyWith(_$PaymentProviderImpl value, $Res Function(_$PaymentProviderImpl) then) =
      __$$PaymentProviderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'type') String? type});
}

/// @nodoc
class __$$PaymentProviderImplCopyWithImpl<$Res> extends _$PaymentProviderCopyWithImpl<$Res, _$PaymentProviderImpl>
    implements _$$PaymentProviderImplCopyWith<$Res> {
  __$$PaymentProviderImplCopyWithImpl(_$PaymentProviderImpl _value, $Res Function(_$PaymentProviderImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = freezed,
  }) {
    return _then(_$PaymentProviderImpl(
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentProviderImpl implements _PaymentProvider {
  const _$PaymentProviderImpl({@JsonKey(name: 'type') this.type});

  factory _$PaymentProviderImpl.fromJson(Map<String, dynamic> json) => _$$PaymentProviderImplFromJson(json);

  @override
  @JsonKey(name: 'type')
  final String? type;

  @override
  String toString() {
    return 'PaymentProvider(type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentProviderImpl &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type);

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentProviderImplCopyWith<_$PaymentProviderImpl> get copyWith =>
      __$$PaymentProviderImplCopyWithImpl<_$PaymentProviderImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentProviderImplToJson(
      this,
    );
  }
}

abstract class _PaymentProvider implements PaymentProvider {
  const factory _PaymentProvider({@JsonKey(name: 'type') final String? type}) = _$PaymentProviderImpl;

  factory _PaymentProvider.fromJson(Map<String, dynamic> json) = _$PaymentProviderImpl.fromJson;

  @override
  @JsonKey(name: 'type')
  String? get type;

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentProviderImplCopyWith<_$PaymentProviderImpl> get copyWith => throw _privateConstructorUsedError;
}

SocialLinks _$SocialLinksFromJson(Map<String, dynamic> json) {
  return _SocialLinks.fromJson(json);
}

/// @nodoc
mixin _$SocialLinks {
  @JsonKey(name: 'twitter')
  String? get twitter => throw _privateConstructorUsedError;
  @JsonKey(name: 'instagram')
  String? get instagram => throw _privateConstructorUsedError;
  @JsonKey(name: 'facebook')
  String? get facebook => throw _privateConstructorUsedError;
  @JsonKey(name: 'website')
  String? get website => throw _privateConstructorUsedError;

  /// Serializes this SocialLinks to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SocialLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SocialLinksCopyWith<SocialLinks> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SocialLinksCopyWith<$Res> {
  factory $SocialLinksCopyWith(SocialLinks value, $Res Function(SocialLinks) then) =
      _$SocialLinksCopyWithImpl<$Res, SocialLinks>;
  @useResult
  $Res call(
      {@JsonKey(name: 'twitter') String? twitter,
      @JsonKey(name: 'instagram') String? instagram,
      @JsonKey(name: 'facebook') String? facebook,
      @JsonKey(name: 'website') String? website});
}

/// @nodoc
class _$SocialLinksCopyWithImpl<$Res, $Val extends SocialLinks> implements $SocialLinksCopyWith<$Res> {
  _$SocialLinksCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SocialLinks
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? twitter = freezed,
    Object? instagram = freezed,
    Object? facebook = freezed,
    Object? website = freezed,
  }) {
    return _then(_value.copyWith(
      twitter: freezed == twitter
          ? _value.twitter
          : twitter // ignore: cast_nullable_to_non_nullable
              as String?,
      instagram: freezed == instagram
          ? _value.instagram
          : instagram // ignore: cast_nullable_to_non_nullable
              as String?,
      facebook: freezed == facebook
          ? _value.facebook
          : facebook // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SocialLinksImplCopyWith<$Res> implements $SocialLinksCopyWith<$Res> {
  factory _$$SocialLinksImplCopyWith(_$SocialLinksImpl value, $Res Function(_$SocialLinksImpl) then) =
      __$$SocialLinksImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'twitter') String? twitter,
      @JsonKey(name: 'instagram') String? instagram,
      @JsonKey(name: 'facebook') String? facebook,
      @JsonKey(name: 'website') String? website});
}

/// @nodoc
class __$$SocialLinksImplCopyWithImpl<$Res> extends _$SocialLinksCopyWithImpl<$Res, _$SocialLinksImpl>
    implements _$$SocialLinksImplCopyWith<$Res> {
  __$$SocialLinksImplCopyWithImpl(_$SocialLinksImpl _value, $Res Function(_$SocialLinksImpl) _then)
      : super(_value, _then);

  /// Create a copy of SocialLinks
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? twitter = freezed,
    Object? instagram = freezed,
    Object? facebook = freezed,
    Object? website = freezed,
  }) {
    return _then(_$SocialLinksImpl(
      twitter: freezed == twitter
          ? _value.twitter
          : twitter // ignore: cast_nullable_to_non_nullable
              as String?,
      instagram: freezed == instagram
          ? _value.instagram
          : instagram // ignore: cast_nullable_to_non_nullable
              as String?,
      facebook: freezed == facebook
          ? _value.facebook
          : facebook // ignore: cast_nullable_to_non_nullable
              as String?,
      website: freezed == website
          ? _value.website
          : website // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SocialLinksImpl implements _SocialLinks {
  const _$SocialLinksImpl(
      {@JsonKey(name: 'twitter') this.twitter,
      @JsonKey(name: 'instagram') this.instagram,
      @JsonKey(name: 'facebook') this.facebook,
      @JsonKey(name: 'website') this.website});

  factory _$SocialLinksImpl.fromJson(Map<String, dynamic> json) => _$$SocialLinksImplFromJson(json);

  @override
  @JsonKey(name: 'twitter')
  final String? twitter;
  @override
  @JsonKey(name: 'instagram')
  final String? instagram;
  @override
  @JsonKey(name: 'facebook')
  final String? facebook;
  @override
  @JsonKey(name: 'website')
  final String? website;

  @override
  String toString() {
    return 'SocialLinks(twitter: $twitter, instagram: $instagram, facebook: $facebook, website: $website)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SocialLinksImpl &&
            (identical(other.twitter, twitter) || other.twitter == twitter) &&
            (identical(other.instagram, instagram) || other.instagram == instagram) &&
            (identical(other.facebook, facebook) || other.facebook == facebook) &&
            (identical(other.website, website) || other.website == website));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, twitter, instagram, facebook, website);

  /// Create a copy of SocialLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SocialLinksImplCopyWith<_$SocialLinksImpl> get copyWith =>
      __$$SocialLinksImplCopyWithImpl<_$SocialLinksImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SocialLinksImplToJson(
      this,
    );
  }
}

abstract class _SocialLinks implements SocialLinks {
  const factory _SocialLinks(
      {@JsonKey(name: 'twitter') final String? twitter,
      @JsonKey(name: 'instagram') final String? instagram,
      @JsonKey(name: 'facebook') final String? facebook,
      @JsonKey(name: 'website') final String? website}) = _$SocialLinksImpl;

  factory _SocialLinks.fromJson(Map<String, dynamic> json) = _$SocialLinksImpl.fromJson;

  @override
  @JsonKey(name: 'twitter')
  String? get twitter;
  @override
  @JsonKey(name: 'instagram')
  String? get instagram;
  @override
  @JsonKey(name: 'facebook')
  String? get facebook;
  @override
  @JsonKey(name: 'website')
  String? get website;

  /// Create a copy of SocialLinks
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SocialLinksImplCopyWith<_$SocialLinksImpl> get copyWith => throw _privateConstructorUsedError;
}

Metadata _$MetadataFromJson(Map<String, dynamic> json) {
  return _Metadata.fromJson(json);
}

/// @nodoc
mixin _$Metadata {
  @JsonKey(name: 'currentPage')
  int? get currentPage => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalPages')
  int? get totalPages => throw _privateConstructorUsedError;
  @JsonKey(name: 'totalEvents')
  int? get totalEvents => throw _privateConstructorUsedError;
  @JsonKey(name: 'limit')
  int? get limit => throw _privateConstructorUsedError;

  /// Serializes this Metadata to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Metadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetadataCopyWith<Metadata> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetadataCopyWith<$Res> {
  factory $MetadataCopyWith(Metadata value, $Res Function(Metadata) then) = _$MetadataCopyWithImpl<$Res, Metadata>;
  @useResult
  $Res call(
      {@JsonKey(name: 'currentPage') int? currentPage,
      @JsonKey(name: 'totalPages') int? totalPages,
      @JsonKey(name: 'totalEvents') int? totalEvents,
      @JsonKey(name: 'limit') int? limit});
}

/// @nodoc
class _$MetadataCopyWithImpl<$Res, $Val extends Metadata> implements $MetadataCopyWith<$Res> {
  _$MetadataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Metadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = freezed,
    Object? totalPages = freezed,
    Object? totalEvents = freezed,
    Object? limit = freezed,
  }) {
    return _then(_value.copyWith(
      currentPage: freezed == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: freezed == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      totalEvents: freezed == totalEvents
          ? _value.totalEvents
          : totalEvents // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetadataImplCopyWith<$Res> implements $MetadataCopyWith<$Res> {
  factory _$$MetadataImplCopyWith(_$MetadataImpl value, $Res Function(_$MetadataImpl) then) =
      __$$MetadataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'currentPage') int? currentPage,
      @JsonKey(name: 'totalPages') int? totalPages,
      @JsonKey(name: 'totalEvents') int? totalEvents,
      @JsonKey(name: 'limit') int? limit});
}

/// @nodoc
class __$$MetadataImplCopyWithImpl<$Res> extends _$MetadataCopyWithImpl<$Res, _$MetadataImpl>
    implements _$$MetadataImplCopyWith<$Res> {
  __$$MetadataImplCopyWithImpl(_$MetadataImpl _value, $Res Function(_$MetadataImpl) _then) : super(_value, _then);

  /// Create a copy of Metadata
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentPage = freezed,
    Object? totalPages = freezed,
    Object? totalEvents = freezed,
    Object? limit = freezed,
  }) {
    return _then(_$MetadataImpl(
      currentPage: freezed == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: freezed == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      totalEvents: freezed == totalEvents
          ? _value.totalEvents
          : totalEvents // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MetadataImpl implements _Metadata {
  const _$MetadataImpl(
      {@JsonKey(name: 'currentPage') this.currentPage,
      @JsonKey(name: 'totalPages') this.totalPages,
      @JsonKey(name: 'totalEvents') this.totalEvents,
      @JsonKey(name: 'limit') this.limit});

  factory _$MetadataImpl.fromJson(Map<String, dynamic> json) => _$$MetadataImplFromJson(json);

  @override
  @JsonKey(name: 'currentPage')
  final int? currentPage;
  @override
  @JsonKey(name: 'totalPages')
  final int? totalPages;
  @override
  @JsonKey(name: 'totalEvents')
  final int? totalEvents;
  @override
  @JsonKey(name: 'limit')
  final int? limit;

  @override
  String toString() {
    return 'Metadata(currentPage: $currentPage, totalPages: $totalPages, totalEvents: $totalEvents, limit: $limit)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetadataImpl &&
            (identical(other.currentPage, currentPage) || other.currentPage == currentPage) &&
            (identical(other.totalPages, totalPages) || other.totalPages == totalPages) &&
            (identical(other.totalEvents, totalEvents) || other.totalEvents == totalEvents) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, currentPage, totalPages, totalEvents, limit);

  /// Create a copy of Metadata
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetadataImplCopyWith<_$MetadataImpl> get copyWith =>
      __$$MetadataImplCopyWithImpl<_$MetadataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetadataImplToJson(
      this,
    );
  }
}

abstract class _Metadata implements Metadata {
  const factory _Metadata(
      {@JsonKey(name: 'currentPage') final int? currentPage,
      @JsonKey(name: 'totalPages') final int? totalPages,
      @JsonKey(name: 'totalEvents') final int? totalEvents,
      @JsonKey(name: 'limit') final int? limit}) = _$MetadataImpl;

  factory _Metadata.fromJson(Map<String, dynamic> json) = _$MetadataImpl.fromJson;

  @override
  @JsonKey(name: 'currentPage')
  int? get currentPage;
  @override
  @JsonKey(name: 'totalPages')
  int? get totalPages;
  @override
  @JsonKey(name: 'totalEvents')
  int? get totalEvents;
  @override
  @JsonKey(name: 'limit')
  int? get limit;

  /// Create a copy of Metadata
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetadataImplCopyWith<_$MetadataImpl> get copyWith => throw _privateConstructorUsedError;
}
