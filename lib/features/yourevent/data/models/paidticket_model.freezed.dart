// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paidticket_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PaidTicket _$PaidTicketFromJson(Map<String, dynamic> json) {
  return _PaidTicket.fromJson(json);
}

/// @nodoc
mixin _$PaidTicket {
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'userId')
  String? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketId')
  TicketId? get ticketId => throw _privateConstructorUsedError;
  @JsonKey(name: 'eventId')
  EventId? get eventId => throw _privateConstructorUsedError;
  @JsonKey(name: 'paymentId')
  String? get paymentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'claimed')
  bool? get claimed => throw _privateConstructorUsedError;
  @JsonKey(name: 'code')
  String? get code => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;

  /// Serializes this PaidTicket to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaidTicketCopyWith<PaidTicket> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaidTicketCopyWith<$Res> {
  factory $PaidTicketCopyWith(
    PaidTicket value,
    $Res Function(PaidTicket) then,
  ) = _$PaidTicketCopyWithImpl<$Res, PaidTicket>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'ticketId') TicketId? ticketId,
    @JsonKey(name: 'eventId') EventId? eventId,
    @JsonKey(name: 'paymentId') String? paymentId,
    @JsonKey(name: 'claimed') bool? claimed,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  });

  $TicketIdCopyWith<$Res>? get ticketId;
  $EventIdCopyWith<$Res>? get eventId;
}

/// @nodoc
class _$PaidTicketCopyWithImpl<$Res, $Val extends PaidTicket>
    implements $PaidTicketCopyWith<$Res> {
  _$PaidTicketCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? ticketId = freezed,
    Object? eventId = freezed,
    Object? paymentId = freezed,
    Object? claimed = freezed,
    Object? code = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            userId: freezed == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String?,
            ticketId: freezed == ticketId
                ? _value.ticketId
                : ticketId // ignore: cast_nullable_to_non_nullable
                      as TicketId?,
            eventId: freezed == eventId
                ? _value.eventId
                : eventId // ignore: cast_nullable_to_non_nullable
                      as EventId?,
            paymentId: freezed == paymentId
                ? _value.paymentId
                : paymentId // ignore: cast_nullable_to_non_nullable
                      as String?,
            claimed: freezed == claimed
                ? _value.claimed
                : claimed // ignore: cast_nullable_to_non_nullable
                      as bool?,
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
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
          )
          as $Val,
    );
  }

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TicketIdCopyWith<$Res>? get ticketId {
    if (_value.ticketId == null) {
      return null;
    }

    return $TicketIdCopyWith<$Res>(_value.ticketId!, (value) {
      return _then(_value.copyWith(ticketId: value) as $Val);
    });
  }

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EventIdCopyWith<$Res>? get eventId {
    if (_value.eventId == null) {
      return null;
    }

    return $EventIdCopyWith<$Res>(_value.eventId!, (value) {
      return _then(_value.copyWith(eventId: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PaidTicketImplCopyWith<$Res>
    implements $PaidTicketCopyWith<$Res> {
  factory _$$PaidTicketImplCopyWith(
    _$PaidTicketImpl value,
    $Res Function(_$PaidTicketImpl) then,
  ) = __$$PaidTicketImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'ticketId') TicketId? ticketId,
    @JsonKey(name: 'eventId') EventId? eventId,
    @JsonKey(name: 'paymentId') String? paymentId,
    @JsonKey(name: 'claimed') bool? claimed,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  });

  @override
  $TicketIdCopyWith<$Res>? get ticketId;
  @override
  $EventIdCopyWith<$Res>? get eventId;
}

/// @nodoc
class __$$PaidTicketImplCopyWithImpl<$Res>
    extends _$PaidTicketCopyWithImpl<$Res, _$PaidTicketImpl>
    implements _$$PaidTicketImplCopyWith<$Res> {
  __$$PaidTicketImplCopyWithImpl(
    _$PaidTicketImpl _value,
    $Res Function(_$PaidTicketImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? userId = freezed,
    Object? ticketId = freezed,
    Object? eventId = freezed,
    Object? paymentId = freezed,
    Object? claimed = freezed,
    Object? code = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(
      _$PaidTicketImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        userId: freezed == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String?,
        ticketId: freezed == ticketId
            ? _value.ticketId
            : ticketId // ignore: cast_nullable_to_non_nullable
                  as TicketId?,
        eventId: freezed == eventId
            ? _value.eventId
            : eventId // ignore: cast_nullable_to_non_nullable
                  as EventId?,
        paymentId: freezed == paymentId
            ? _value.paymentId
            : paymentId // ignore: cast_nullable_to_non_nullable
                  as String?,
        claimed: freezed == claimed
            ? _value.claimed
            : claimed // ignore: cast_nullable_to_non_nullable
                  as bool?,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaidTicketImpl implements _PaidTicket {
  const _$PaidTicketImpl({
    @JsonKey(name: '_id') this.id,
    @JsonKey(name: 'userId') this.userId,
    @JsonKey(name: 'ticketId') this.ticketId,
    @JsonKey(name: 'eventId') this.eventId,
    @JsonKey(name: 'paymentId') this.paymentId,
    @JsonKey(name: 'claimed') this.claimed,
    @JsonKey(name: 'code') this.code,
    @JsonKey(name: 'createdAt') this.createdAt,
    @JsonKey(name: 'updatedAt') this.updatedAt,
    @JsonKey(name: '__v') this.v,
  });

  factory _$PaidTicketImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaidTicketImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey(name: 'userId')
  final String? userId;
  @override
  @JsonKey(name: 'ticketId')
  final TicketId? ticketId;
  @override
  @JsonKey(name: 'eventId')
  final EventId? eventId;
  @override
  @JsonKey(name: 'paymentId')
  final String? paymentId;
  @override
  @JsonKey(name: 'claimed')
  final bool? claimed;
  @override
  @JsonKey(name: 'code')
  final String? code;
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
  String toString() {
    return 'PaidTicket(id: $id, userId: $userId, ticketId: $ticketId, eventId: $eventId, paymentId: $paymentId, claimed: $claimed, code: $code, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaidTicketImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.ticketId, ticketId) ||
                other.ticketId == ticketId) &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.paymentId, paymentId) ||
                other.paymentId == paymentId) &&
            (identical(other.claimed, claimed) || other.claimed == claimed) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    ticketId,
    eventId,
    paymentId,
    claimed,
    code,
    createdAt,
    updatedAt,
    v,
  );

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaidTicketImplCopyWith<_$PaidTicketImpl> get copyWith =>
      __$$PaidTicketImplCopyWithImpl<_$PaidTicketImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaidTicketImplToJson(this);
  }
}

abstract class _PaidTicket implements PaidTicket {
  const factory _PaidTicket({
    @JsonKey(name: '_id') final String? id,
    @JsonKey(name: 'userId') final String? userId,
    @JsonKey(name: 'ticketId') final TicketId? ticketId,
    @JsonKey(name: 'eventId') final EventId? eventId,
    @JsonKey(name: 'paymentId') final String? paymentId,
    @JsonKey(name: 'claimed') final bool? claimed,
    @JsonKey(name: 'code') final String? code,
    @JsonKey(name: 'createdAt') final DateTime? createdAt,
    @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
    @JsonKey(name: '__v') final int? v,
  }) = _$PaidTicketImpl;

  factory _PaidTicket.fromJson(Map<String, dynamic> json) =
      _$PaidTicketImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  @JsonKey(name: 'userId')
  String? get userId;
  @override
  @JsonKey(name: 'ticketId')
  TicketId? get ticketId;
  @override
  @JsonKey(name: 'eventId')
  EventId? get eventId;
  @override
  @JsonKey(name: 'paymentId')
  String? get paymentId;
  @override
  @JsonKey(name: 'claimed')
  bool? get claimed;
  @override
  @JsonKey(name: 'code')
  String? get code;
  @override
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;

  /// Create a copy of PaidTicket
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaidTicketImplCopyWith<_$PaidTicketImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EventId _$EventIdFromJson(Map<String, dynamic> json) {
  return _EventId.fromJson(json);
}

/// @nodoc
mixin _$EventId {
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
  List<dynamic>? get imageUrls => throw _privateConstructorUsedError;
  @JsonKey(name: 'visibility')
  String? get visibility => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'socialLinks')
  SocialLinks? get socialLinks => throw _privateConstructorUsedError;
  @JsonKey(name: 'paymentProviders')
  List<PaymentProvider>? get paymentProviders =>
      throw _privateConstructorUsedError;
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
  String? get eventIdId => throw _privateConstructorUsedError;

  /// Serializes this EventId to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EventId
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EventIdCopyWith<EventId> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EventIdCopyWith<$Res> {
  factory $EventIdCopyWith(EventId value, $Res Function(EventId) then) =
      _$EventIdCopyWithImpl<$Res, EventId>;
  @useResult
  $Res call({
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
    @JsonKey(name: 'hostname') String? hostname,
    @JsonKey(name: 'hostNumber') String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'location') Location? location,
    @JsonKey(name: 'tags') List<String>? tags,
    @JsonKey(name: 'capacity') int? capacity,
    @JsonKey(name: 'tickets') List<String>? tickets,
    @JsonKey(name: 'imageUrls') List<dynamic>? imageUrls,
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
    @JsonKey(name: 'id') String? eventIdId,
  });

  $DateCopyWith<$Res>? get date;
  $LocationCopyWith<$Res>? get location;
  $SocialLinksCopyWith<$Res>? get socialLinks;
}

/// @nodoc
class _$EventIdCopyWithImpl<$Res, $Val extends EventId>
    implements $EventIdCopyWith<$Res> {
  _$EventIdCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EventId
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? isExternalEvent = freezed,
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
    Object? eventIdId = freezed,
  }) {
    return _then(
      _value.copyWith(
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
                      as List<dynamic>?,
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
            eventIdId: freezed == eventIdId
                ? _value.eventIdId
                : eventIdId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of EventId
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

  /// Create a copy of EventId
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

  /// Create a copy of EventId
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
abstract class _$$EventIdImplCopyWith<$Res> implements $EventIdCopyWith<$Res> {
  factory _$$EventIdImplCopyWith(
    _$EventIdImpl value,
    $Res Function(_$EventIdImpl) then,
  ) = __$$EventIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
    @JsonKey(name: 'hostname') String? hostname,
    @JsonKey(name: 'hostNumber') String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'location') Location? location,
    @JsonKey(name: 'tags') List<String>? tags,
    @JsonKey(name: 'capacity') int? capacity,
    @JsonKey(name: 'tickets') List<String>? tickets,
    @JsonKey(name: 'imageUrls') List<dynamic>? imageUrls,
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
    @JsonKey(name: 'id') String? eventIdId,
  });

  @override
  $DateCopyWith<$Res>? get date;
  @override
  $LocationCopyWith<$Res>? get location;
  @override
  $SocialLinksCopyWith<$Res>? get socialLinks;
}

/// @nodoc
class __$$EventIdImplCopyWithImpl<$Res>
    extends _$EventIdCopyWithImpl<$Res, _$EventIdImpl>
    implements _$$EventIdImplCopyWith<$Res> {
  __$$EventIdImplCopyWithImpl(
    _$EventIdImpl _value,
    $Res Function(_$EventIdImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EventId
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = freezed,
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? isExternalEvent = freezed,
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
    Object? eventIdId = freezed,
  }) {
    return _then(
      _$EventIdImpl(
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
                  as List<dynamic>?,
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
        eventIdId: freezed == eventIdId
            ? _value.eventIdId
            : eventIdId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EventIdImpl implements _EventId {
  const _$EventIdImpl({
    @JsonKey(name: 'date') this.date,
    @JsonKey(name: '_id') this.id,
    @JsonKey(name: 'title') this.title,
    @JsonKey(name: 'description') this.description,
    @JsonKey(name: 'isExternalEvent') this.isExternalEvent,
    @JsonKey(name: 'hostname') this.hostname,
    @JsonKey(name: 'hostNumber') this.hostNumber,
    @JsonKey(name: 'hostEmailAddress') this.hostEmailAddress,
    @JsonKey(name: 'createdBy') this.createdBy,
    @JsonKey(name: 'location') this.location,
    @JsonKey(name: 'tags') final List<String>? tags,
    @JsonKey(name: 'capacity') this.capacity,
    @JsonKey(name: 'tickets') final List<String>? tickets,
    @JsonKey(name: 'imageUrls') final List<dynamic>? imageUrls,
    @JsonKey(name: 'visibility') this.visibility,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'socialLinks') this.socialLinks,
    @JsonKey(name: 'paymentProviders')
    final List<PaymentProvider>? paymentProviders,
    @JsonKey(name: 'eventType') this.eventType,
    @JsonKey(name: 'repeats') this.repeats,
    @JsonKey(name: 'currency') this.currency,
    @JsonKey(name: 'totalTicketsSold') this.totalTicketsSold,
    @JsonKey(name: 'ticketsVariation') this.ticketsVariation,
    @JsonKey(name: 'createdAt') this.createdAt,
    @JsonKey(name: 'updatedAt') this.updatedAt,
    @JsonKey(name: '__v') this.v,
    @JsonKey(name: 'id') this.eventIdId,
  }) : _tags = tags,
       _tickets = tickets,
       _imageUrls = imageUrls,
       _paymentProviders = paymentProviders;

  factory _$EventIdImpl.fromJson(Map<String, dynamic> json) =>
      _$$EventIdImplFromJson(json);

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

  final List<dynamic>? _imageUrls;
  @override
  @JsonKey(name: 'imageUrls')
  List<dynamic>? get imageUrls {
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
    if (_paymentProviders is EqualUnmodifiableListView)
      return _paymentProviders;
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
  final String? eventIdId;

  @override
  String toString() {
    return 'EventId(date: $date, id: $id, title: $title, description: $description, isExternalEvent: $isExternalEvent, hostname: $hostname, hostNumber: $hostNumber, hostEmailAddress: $hostEmailAddress, createdBy: $createdBy, location: $location, tags: $tags, capacity: $capacity, tickets: $tickets, imageUrls: $imageUrls, visibility: $visibility, status: $status, socialLinks: $socialLinks, paymentProviders: $paymentProviders, eventType: $eventType, repeats: $repeats, currency: $currency, totalTicketsSold: $totalTicketsSold, ticketsVariation: $ticketsVariation, createdAt: $createdAt, updatedAt: $updatedAt, v: $v, eventIdId: $eventIdId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EventIdImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isExternalEvent, isExternalEvent) ||
                other.isExternalEvent == isExternalEvent) &&
            (identical(other.hostname, hostname) ||
                other.hostname == hostname) &&
            (identical(other.hostNumber, hostNumber) ||
                other.hostNumber == hostNumber) &&
            (identical(other.hostEmailAddress, hostEmailAddress) ||
                other.hostEmailAddress == hostEmailAddress) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.capacity, capacity) ||
                other.capacity == capacity) &&
            const DeepCollectionEquality().equals(other._tickets, _tickets) &&
            const DeepCollectionEquality().equals(
              other._imageUrls,
              _imageUrls,
            ) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.socialLinks, socialLinks) ||
                other.socialLinks == socialLinks) &&
            const DeepCollectionEquality().equals(
              other._paymentProviders,
              _paymentProviders,
            ) &&
            (identical(other.eventType, eventType) ||
                other.eventType == eventType) &&
            (identical(other.repeats, repeats) || other.repeats == repeats) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.totalTicketsSold, totalTicketsSold) ||
                other.totalTicketsSold == totalTicketsSold) &&
            (identical(other.ticketsVariation, ticketsVariation) ||
                other.ticketsVariation == ticketsVariation) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v) &&
            (identical(other.eventIdId, eventIdId) ||
                other.eventIdId == eventIdId));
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
    eventIdId,
  ]);

  /// Create a copy of EventId
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EventIdImplCopyWith<_$EventIdImpl> get copyWith =>
      __$$EventIdImplCopyWithImpl<_$EventIdImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EventIdImplToJson(this);
  }
}

abstract class _EventId implements EventId {
  const factory _EventId({
    @JsonKey(name: 'date') final Date? date,
    @JsonKey(name: '_id') final String? id,
    @JsonKey(name: 'title') final String? title,
    @JsonKey(name: 'description') final String? description,
    @JsonKey(name: 'isExternalEvent') final bool? isExternalEvent,
    @JsonKey(name: 'hostname') final String? hostname,
    @JsonKey(name: 'hostNumber') final String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') final String? hostEmailAddress,
    @JsonKey(name: 'createdBy') final String? createdBy,
    @JsonKey(name: 'location') final Location? location,
    @JsonKey(name: 'tags') final List<String>? tags,
    @JsonKey(name: 'capacity') final int? capacity,
    @JsonKey(name: 'tickets') final List<String>? tickets,
    @JsonKey(name: 'imageUrls') final List<dynamic>? imageUrls,
    @JsonKey(name: 'visibility') final String? visibility,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'socialLinks') final SocialLinks? socialLinks,
    @JsonKey(name: 'paymentProviders')
    final List<PaymentProvider>? paymentProviders,
    @JsonKey(name: 'eventType') final String? eventType,
    @JsonKey(name: 'repeats') final int? repeats,
    @JsonKey(name: 'currency') final String? currency,
    @JsonKey(name: 'totalTicketsSold') final int? totalTicketsSold,
    @JsonKey(name: 'ticketsVariation') final String? ticketsVariation,
    @JsonKey(name: 'createdAt') final DateTime? createdAt,
    @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
    @JsonKey(name: '__v') final int? v,
    @JsonKey(name: 'id') final String? eventIdId,
  }) = _$EventIdImpl;

  factory _EventId.fromJson(Map<String, dynamic> json) = _$EventIdImpl.fromJson;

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
  List<dynamic>? get imageUrls;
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
  String? get eventIdId;

  /// Create a copy of EventId
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EventIdImplCopyWith<_$EventIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
  factory $DateCopyWith(Date value, $Res Function(Date) then) =
      _$DateCopyWithImpl<$Res, Date>;
  @useResult
  $Res call({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  });
}

/// @nodoc
class _$DateCopyWithImpl<$Res, $Val extends Date>
    implements $DateCopyWith<$Res> {
  _$DateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? start = freezed, Object? end = freezed}) {
    return _then(
      _value.copyWith(
            start: freezed == start
                ? _value.start
                : start // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            end: freezed == end
                ? _value.end
                : end // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DateImplCopyWith<$Res> implements $DateCopyWith<$Res> {
  factory _$$DateImplCopyWith(
    _$DateImpl value,
    $Res Function(_$DateImpl) then,
  ) = __$$DateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  });
}

/// @nodoc
class __$$DateImplCopyWithImpl<$Res>
    extends _$DateCopyWithImpl<$Res, _$DateImpl>
    implements _$$DateImplCopyWith<$Res> {
  __$$DateImplCopyWithImpl(_$DateImpl _value, $Res Function(_$DateImpl) _then)
    : super(_value, _then);

  /// Create a copy of Date
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? start = freezed, Object? end = freezed}) {
    return _then(
      _$DateImpl(
        start: freezed == start
            ? _value.start
            : start // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        end: freezed == end
            ? _value.end
            : end // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DateImpl implements _Date {
  const _$DateImpl({
    @JsonKey(name: 'start') this.start,
    @JsonKey(name: 'end') this.end,
  });

  factory _$DateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DateImplFromJson(json);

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
  _$$DateImplCopyWith<_$DateImpl> get copyWith =>
      __$$DateImplCopyWithImpl<_$DateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DateImplToJson(this);
  }
}

abstract class _Date implements Date {
  const factory _Date({
    @JsonKey(name: 'start') final DateTime? start,
    @JsonKey(name: 'end') final DateTime? end,
  }) = _$DateImpl;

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
  _$$DateImplCopyWith<_$DateImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
  $LocationCopyWith<Location> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationCopyWith<$Res> {
  factory $LocationCopyWith(Location value, $Res Function(Location) then) =
      _$LocationCopyWithImpl<$Res, Location>;
  @useResult
  $Res call({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  });
}

/// @nodoc
class _$LocationCopyWithImpl<$Res, $Val extends Location>
    implements $LocationCopyWith<$Res> {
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
    return _then(
      _value.copyWith(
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationImplCopyWith<$Res>
    implements $LocationCopyWith<$Res> {
  factory _$$LocationImplCopyWith(
    _$LocationImpl value,
    $Res Function(_$LocationImpl) then,
  ) = __$$LocationImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  });
}

/// @nodoc
class __$$LocationImplCopyWithImpl<$Res>
    extends _$LocationCopyWithImpl<$Res, _$LocationImpl>
    implements _$$LocationImplCopyWith<$Res> {
  __$$LocationImplCopyWithImpl(
    _$LocationImpl _value,
    $Res Function(_$LocationImpl) _then,
  ) : super(_value, _then);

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
    return _then(
      _$LocationImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationImpl implements _Location {
  const _$LocationImpl({
    @JsonKey(name: 'type') this.type,
    @JsonKey(name: 'coordinates') final List<double>? coordinates,
    @JsonKey(name: 'address') this.address,
    @JsonKey(name: 'placeName') this.placeName,
  }) : _coordinates = coordinates;

  factory _$LocationImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationImplFromJson(json);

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
            const DeepCollectionEquality().equals(
              other._coordinates,
              _coordinates,
            ) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.placeName, placeName) ||
                other.placeName == placeName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    type,
    const DeepCollectionEquality().hash(_coordinates),
    address,
    placeName,
  );

  /// Create a copy of Location
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      __$$LocationImplCopyWithImpl<_$LocationImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationImplToJson(this);
  }
}

abstract class _Location implements Location {
  const factory _Location({
    @JsonKey(name: 'type') final String? type,
    @JsonKey(name: 'coordinates') final List<double>? coordinates,
    @JsonKey(name: 'address') final String? address,
    @JsonKey(name: 'placeName') final String? placeName,
  }) = _$LocationImpl;

  factory _Location.fromJson(Map<String, dynamic> json) =
      _$LocationImpl.fromJson;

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
  _$$LocationImplCopyWith<_$LocationImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
  $PaymentProviderCopyWith<PaymentProvider> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentProviderCopyWith<$Res> {
  factory $PaymentProviderCopyWith(
    PaymentProvider value,
    $Res Function(PaymentProvider) then,
  ) = _$PaymentProviderCopyWithImpl<$Res, PaymentProvider>;
  @useResult
  $Res call({@JsonKey(name: 'type') String? type});
}

/// @nodoc
class _$PaymentProviderCopyWithImpl<$Res, $Val extends PaymentProvider>
    implements $PaymentProviderCopyWith<$Res> {
  _$PaymentProviderCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = freezed}) {
    return _then(
      _value.copyWith(
            type: freezed == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaymentProviderImplCopyWith<$Res>
    implements $PaymentProviderCopyWith<$Res> {
  factory _$$PaymentProviderImplCopyWith(
    _$PaymentProviderImpl value,
    $Res Function(_$PaymentProviderImpl) then,
  ) = __$$PaymentProviderImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'type') String? type});
}

/// @nodoc
class __$$PaymentProviderImplCopyWithImpl<$Res>
    extends _$PaymentProviderCopyWithImpl<$Res, _$PaymentProviderImpl>
    implements _$$PaymentProviderImplCopyWith<$Res> {
  __$$PaymentProviderImplCopyWithImpl(
    _$PaymentProviderImpl _value,
    $Res Function(_$PaymentProviderImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = freezed}) {
    return _then(
      _$PaymentProviderImpl(
        type: freezed == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentProviderImpl implements _PaymentProvider {
  const _$PaymentProviderImpl({@JsonKey(name: 'type') this.type});

  factory _$PaymentProviderImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentProviderImplFromJson(json);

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
      __$$PaymentProviderImplCopyWithImpl<_$PaymentProviderImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentProviderImplToJson(this);
  }
}

abstract class _PaymentProvider implements PaymentProvider {
  const factory _PaymentProvider({@JsonKey(name: 'type') final String? type}) =
      _$PaymentProviderImpl;

  factory _PaymentProvider.fromJson(Map<String, dynamic> json) =
      _$PaymentProviderImpl.fromJson;

  @override
  @JsonKey(name: 'type')
  String? get type;

  /// Create a copy of PaymentProvider
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentProviderImplCopyWith<_$PaymentProviderImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
  $SocialLinksCopyWith<SocialLinks> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SocialLinksCopyWith<$Res> {
  factory $SocialLinksCopyWith(
    SocialLinks value,
    $Res Function(SocialLinks) then,
  ) = _$SocialLinksCopyWithImpl<$Res, SocialLinks>;
  @useResult
  $Res call({
    @JsonKey(name: 'twitter') String? twitter,
    @JsonKey(name: 'instagram') String? instagram,
    @JsonKey(name: 'facebook') String? facebook,
    @JsonKey(name: 'website') String? website,
  });
}

/// @nodoc
class _$SocialLinksCopyWithImpl<$Res, $Val extends SocialLinks>
    implements $SocialLinksCopyWith<$Res> {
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
    return _then(
      _value.copyWith(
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SocialLinksImplCopyWith<$Res>
    implements $SocialLinksCopyWith<$Res> {
  factory _$$SocialLinksImplCopyWith(
    _$SocialLinksImpl value,
    $Res Function(_$SocialLinksImpl) then,
  ) = __$$SocialLinksImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'twitter') String? twitter,
    @JsonKey(name: 'instagram') String? instagram,
    @JsonKey(name: 'facebook') String? facebook,
    @JsonKey(name: 'website') String? website,
  });
}

/// @nodoc
class __$$SocialLinksImplCopyWithImpl<$Res>
    extends _$SocialLinksCopyWithImpl<$Res, _$SocialLinksImpl>
    implements _$$SocialLinksImplCopyWith<$Res> {
  __$$SocialLinksImplCopyWithImpl(
    _$SocialLinksImpl _value,
    $Res Function(_$SocialLinksImpl) _then,
  ) : super(_value, _then);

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
    return _then(
      _$SocialLinksImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SocialLinksImpl implements _SocialLinks {
  const _$SocialLinksImpl({
    @JsonKey(name: 'twitter') this.twitter,
    @JsonKey(name: 'instagram') this.instagram,
    @JsonKey(name: 'facebook') this.facebook,
    @JsonKey(name: 'website') this.website,
  });

  factory _$SocialLinksImpl.fromJson(Map<String, dynamic> json) =>
      _$$SocialLinksImplFromJson(json);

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
            (identical(other.instagram, instagram) ||
                other.instagram == instagram) &&
            (identical(other.facebook, facebook) ||
                other.facebook == facebook) &&
            (identical(other.website, website) || other.website == website));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, twitter, instagram, facebook, website);

  /// Create a copy of SocialLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SocialLinksImplCopyWith<_$SocialLinksImpl> get copyWith =>
      __$$SocialLinksImplCopyWithImpl<_$SocialLinksImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SocialLinksImplToJson(this);
  }
}

abstract class _SocialLinks implements SocialLinks {
  const factory _SocialLinks({
    @JsonKey(name: 'twitter') final String? twitter,
    @JsonKey(name: 'instagram') final String? instagram,
    @JsonKey(name: 'facebook') final String? facebook,
    @JsonKey(name: 'website') final String? website,
  }) = _$SocialLinksImpl;

  factory _SocialLinks.fromJson(Map<String, dynamic> json) =
      _$SocialLinksImpl.fromJson;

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
  _$$SocialLinksImplCopyWith<_$SocialLinksImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TicketId _$TicketIdFromJson(Map<String, dynamic> json) {
  return _TicketId.fromJson(json);
}

/// @nodoc
mixin _$TicketId {
  @JsonKey(name: '_id')
  String? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'event')
  String? get event => throw _privateConstructorUsedError;
  @JsonKey(name: 'about')
  String? get about => throw _privateConstructorUsedError;
  @JsonKey(name: 'name')
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'price')
  int? get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'limit')
  int? get limit => throw _privateConstructorUsedError;
  @JsonKey(name: 'purchaseLimit')
  int? get purchaseLimit => throw _privateConstructorUsedError;
  @JsonKey(name: 'sold')
  int? get sold => throw _privateConstructorUsedError;
  @JsonKey(name: 'unlimited')
  bool? get unlimited => throw _privateConstructorUsedError;
  @JsonKey(name: 'inviteOnly')
  bool? get inviteOnly => throw _privateConstructorUsedError;
  @JsonKey(name: 'inviteesMessage')
  String? get inviteesMessage => throw _privateConstructorUsedError;
  @JsonKey(name: 'transferFees')
  bool? get transferFees => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketType')
  String? get ticketType => throw _privateConstructorUsedError;
  @JsonKey(name: 'perks')
  String? get perks => throw _privateConstructorUsedError;
  @JsonKey(name: 'requiresApproval')
  bool? get requiresApproval => throw _privateConstructorUsedError;
  @JsonKey(name: 'ticketSchedules')
  List<dynamic>? get ticketSchedules => throw _privateConstructorUsedError;
  @JsonKey(name: 'customFields')
  List<dynamic>? get customFields => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: '__v')
  int? get v => throw _privateConstructorUsedError;

  /// Serializes this TicketId to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TicketIdCopyWith<TicketId> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketIdCopyWith<$Res> {
  factory $TicketIdCopyWith(TicketId value, $Res Function(TicketId) then) =
      _$TicketIdCopyWithImpl<$Res, TicketId>;
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'event') String? event,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'limit') int? limit,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'sold') int? sold,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'inviteOnly') bool? inviteOnly,
    @JsonKey(name: 'inviteesMessage') String? inviteesMessage,
    @JsonKey(name: 'transferFees') bool? transferFees,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketSchedules') List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  });
}

/// @nodoc
class _$TicketIdCopyWithImpl<$Res, $Val extends TicketId>
    implements $TicketIdCopyWith<$Res> {
  _$TicketIdCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? event = freezed,
    Object? about = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? status = freezed,
    Object? limit = freezed,
    Object? purchaseLimit = freezed,
    Object? sold = freezed,
    Object? unlimited = freezed,
    Object? inviteOnly = freezed,
    Object? inviteesMessage = freezed,
    Object? transferFees = freezed,
    Object? ticketType = freezed,
    Object? perks = freezed,
    Object? requiresApproval = freezed,
    Object? ticketSchedules = freezed,
    Object? customFields = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            event: freezed == event
                ? _value.event
                : event // ignore: cast_nullable_to_non_nullable
                      as String?,
            about: freezed == about
                ? _value.about
                : about // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int?,
            purchaseLimit: freezed == purchaseLimit
                ? _value.purchaseLimit
                : purchaseLimit // ignore: cast_nullable_to_non_nullable
                      as int?,
            sold: freezed == sold
                ? _value.sold
                : sold // ignore: cast_nullable_to_non_nullable
                      as int?,
            unlimited: freezed == unlimited
                ? _value.unlimited
                : unlimited // ignore: cast_nullable_to_non_nullable
                      as bool?,
            inviteOnly: freezed == inviteOnly
                ? _value.inviteOnly
                : inviteOnly // ignore: cast_nullable_to_non_nullable
                      as bool?,
            inviteesMessage: freezed == inviteesMessage
                ? _value.inviteesMessage
                : inviteesMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            transferFees: freezed == transferFees
                ? _value.transferFees
                : transferFees // ignore: cast_nullable_to_non_nullable
                      as bool?,
            ticketType: freezed == ticketType
                ? _value.ticketType
                : ticketType // ignore: cast_nullable_to_non_nullable
                      as String?,
            perks: freezed == perks
                ? _value.perks
                : perks // ignore: cast_nullable_to_non_nullable
                      as String?,
            requiresApproval: freezed == requiresApproval
                ? _value.requiresApproval
                : requiresApproval // ignore: cast_nullable_to_non_nullable
                      as bool?,
            ticketSchedules: freezed == ticketSchedules
                ? _value.ticketSchedules
                : ticketSchedules // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>?,
            customFields: freezed == customFields
                ? _value.customFields
                : customFields // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>?,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TicketIdImplCopyWith<$Res>
    implements $TicketIdCopyWith<$Res> {
  factory _$$TicketIdImplCopyWith(
    _$TicketIdImpl value,
    $Res Function(_$TicketIdImpl) then,
  ) = __$$TicketIdImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'event') String? event,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'limit') int? limit,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'sold') int? sold,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'inviteOnly') bool? inviteOnly,
    @JsonKey(name: 'inviteesMessage') String? inviteesMessage,
    @JsonKey(name: 'transferFees') bool? transferFees,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketSchedules') List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  });
}

/// @nodoc
class __$$TicketIdImplCopyWithImpl<$Res>
    extends _$TicketIdCopyWithImpl<$Res, _$TicketIdImpl>
    implements _$$TicketIdImplCopyWith<$Res> {
  __$$TicketIdImplCopyWithImpl(
    _$TicketIdImpl _value,
    $Res Function(_$TicketIdImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? event = freezed,
    Object? about = freezed,
    Object? name = freezed,
    Object? price = freezed,
    Object? status = freezed,
    Object? limit = freezed,
    Object? purchaseLimit = freezed,
    Object? sold = freezed,
    Object? unlimited = freezed,
    Object? inviteOnly = freezed,
    Object? inviteesMessage = freezed,
    Object? transferFees = freezed,
    Object? ticketType = freezed,
    Object? perks = freezed,
    Object? requiresApproval = freezed,
    Object? ticketSchedules = freezed,
    Object? customFields = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? v = freezed,
  }) {
    return _then(
      _$TicketIdImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        event: freezed == event
            ? _value.event
            : event // ignore: cast_nullable_to_non_nullable
                  as String?,
        about: freezed == about
            ? _value.about
            : about // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        purchaseLimit: freezed == purchaseLimit
            ? _value.purchaseLimit
            : purchaseLimit // ignore: cast_nullable_to_non_nullable
                  as int?,
        sold: freezed == sold
            ? _value.sold
            : sold // ignore: cast_nullable_to_non_nullable
                  as int?,
        unlimited: freezed == unlimited
            ? _value.unlimited
            : unlimited // ignore: cast_nullable_to_non_nullable
                  as bool?,
        inviteOnly: freezed == inviteOnly
            ? _value.inviteOnly
            : inviteOnly // ignore: cast_nullable_to_non_nullable
                  as bool?,
        inviteesMessage: freezed == inviteesMessage
            ? _value.inviteesMessage
            : inviteesMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        transferFees: freezed == transferFees
            ? _value.transferFees
            : transferFees // ignore: cast_nullable_to_non_nullable
                  as bool?,
        ticketType: freezed == ticketType
            ? _value.ticketType
            : ticketType // ignore: cast_nullable_to_non_nullable
                  as String?,
        perks: freezed == perks
            ? _value.perks
            : perks // ignore: cast_nullable_to_non_nullable
                  as String?,
        requiresApproval: freezed == requiresApproval
            ? _value.requiresApproval
            : requiresApproval // ignore: cast_nullable_to_non_nullable
                  as bool?,
        ticketSchedules: freezed == ticketSchedules
            ? _value._ticketSchedules
            : ticketSchedules // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>?,
        customFields: freezed == customFields
            ? _value._customFields
            : customFields // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>?,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketIdImpl implements _TicketId {
  const _$TicketIdImpl({
    @JsonKey(name: '_id') this.id,
    @JsonKey(name: 'event') this.event,
    @JsonKey(name: 'about') this.about,
    @JsonKey(name: 'name') this.name,
    @JsonKey(name: 'price') this.price,
    @JsonKey(name: 'status') this.status,
    @JsonKey(name: 'limit') this.limit,
    @JsonKey(name: 'purchaseLimit') this.purchaseLimit,
    @JsonKey(name: 'sold') this.sold,
    @JsonKey(name: 'unlimited') this.unlimited,
    @JsonKey(name: 'inviteOnly') this.inviteOnly,
    @JsonKey(name: 'inviteesMessage') this.inviteesMessage,
    @JsonKey(name: 'transferFees') this.transferFees,
    @JsonKey(name: 'ticketType') this.ticketType,
    @JsonKey(name: 'perks') this.perks,
    @JsonKey(name: 'requiresApproval') this.requiresApproval,
    @JsonKey(name: 'ticketSchedules') final List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') final List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') this.createdAt,
    @JsonKey(name: 'updatedAt') this.updatedAt,
    @JsonKey(name: '__v') this.v,
  }) : _ticketSchedules = ticketSchedules,
       _customFields = customFields;

  factory _$TicketIdImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketIdImplFromJson(json);

  @override
  @JsonKey(name: '_id')
  final String? id;
  @override
  @JsonKey(name: 'event')
  final String? event;
  @override
  @JsonKey(name: 'about')
  final String? about;
  @override
  @JsonKey(name: 'name')
  final String? name;
  @override
  @JsonKey(name: 'price')
  final int? price;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'limit')
  final int? limit;
  @override
  @JsonKey(name: 'purchaseLimit')
  final int? purchaseLimit;
  @override
  @JsonKey(name: 'sold')
  final int? sold;
  @override
  @JsonKey(name: 'unlimited')
  final bool? unlimited;
  @override
  @JsonKey(name: 'inviteOnly')
  final bool? inviteOnly;
  @override
  @JsonKey(name: 'inviteesMessage')
  final String? inviteesMessage;
  @override
  @JsonKey(name: 'transferFees')
  final bool? transferFees;
  @override
  @JsonKey(name: 'ticketType')
  final String? ticketType;
  @override
  @JsonKey(name: 'perks')
  final String? perks;
  @override
  @JsonKey(name: 'requiresApproval')
  final bool? requiresApproval;
  final List<dynamic>? _ticketSchedules;
  @override
  @JsonKey(name: 'ticketSchedules')
  List<dynamic>? get ticketSchedules {
    final value = _ticketSchedules;
    if (value == null) return null;
    if (_ticketSchedules is EqualUnmodifiableListView) return _ticketSchedules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic>? _customFields;
  @override
  @JsonKey(name: 'customFields')
  List<dynamic>? get customFields {
    final value = _customFields;
    if (value == null) return null;
    if (_customFields is EqualUnmodifiableListView) return _customFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
  String toString() {
    return 'TicketId(id: $id, event: $event, about: $about, name: $name, price: $price, status: $status, limit: $limit, purchaseLimit: $purchaseLimit, sold: $sold, unlimited: $unlimited, inviteOnly: $inviteOnly, inviteesMessage: $inviteesMessage, transferFees: $transferFees, ticketType: $ticketType, perks: $perks, requiresApproval: $requiresApproval, ticketSchedules: $ticketSchedules, customFields: $customFields, createdAt: $createdAt, updatedAt: $updatedAt, v: $v)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketIdImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.about, about) || other.about == about) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.purchaseLimit, purchaseLimit) ||
                other.purchaseLimit == purchaseLimit) &&
            (identical(other.sold, sold) || other.sold == sold) &&
            (identical(other.unlimited, unlimited) ||
                other.unlimited == unlimited) &&
            (identical(other.inviteOnly, inviteOnly) ||
                other.inviteOnly == inviteOnly) &&
            (identical(other.inviteesMessage, inviteesMessage) ||
                other.inviteesMessage == inviteesMessage) &&
            (identical(other.transferFees, transferFees) ||
                other.transferFees == transferFees) &&
            (identical(other.ticketType, ticketType) ||
                other.ticketType == ticketType) &&
            (identical(other.perks, perks) || other.perks == perks) &&
            (identical(other.requiresApproval, requiresApproval) ||
                other.requiresApproval == requiresApproval) &&
            const DeepCollectionEquality().equals(
              other._ticketSchedules,
              _ticketSchedules,
            ) &&
            const DeepCollectionEquality().equals(
              other._customFields,
              _customFields,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.v, v) || other.v == v));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    event,
    about,
    name,
    price,
    status,
    limit,
    purchaseLimit,
    sold,
    unlimited,
    inviteOnly,
    inviteesMessage,
    transferFees,
    ticketType,
    perks,
    requiresApproval,
    const DeepCollectionEquality().hash(_ticketSchedules),
    const DeepCollectionEquality().hash(_customFields),
    createdAt,
    updatedAt,
    v,
  ]);

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketIdImplCopyWith<_$TicketIdImpl> get copyWith =>
      __$$TicketIdImplCopyWithImpl<_$TicketIdImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketIdImplToJson(this);
  }
}

abstract class _TicketId implements TicketId {
  const factory _TicketId({
    @JsonKey(name: '_id') final String? id,
    @JsonKey(name: 'event') final String? event,
    @JsonKey(name: 'about') final String? about,
    @JsonKey(name: 'name') final String? name,
    @JsonKey(name: 'price') final int? price,
    @JsonKey(name: 'status') final String? status,
    @JsonKey(name: 'limit') final int? limit,
    @JsonKey(name: 'purchaseLimit') final int? purchaseLimit,
    @JsonKey(name: 'sold') final int? sold,
    @JsonKey(name: 'unlimited') final bool? unlimited,
    @JsonKey(name: 'inviteOnly') final bool? inviteOnly,
    @JsonKey(name: 'inviteesMessage') final String? inviteesMessage,
    @JsonKey(name: 'transferFees') final bool? transferFees,
    @JsonKey(name: 'ticketType') final String? ticketType,
    @JsonKey(name: 'perks') final String? perks,
    @JsonKey(name: 'requiresApproval') final bool? requiresApproval,
    @JsonKey(name: 'ticketSchedules') final List<dynamic>? ticketSchedules,
    @JsonKey(name: 'customFields') final List<dynamic>? customFields,
    @JsonKey(name: 'createdAt') final DateTime? createdAt,
    @JsonKey(name: 'updatedAt') final DateTime? updatedAt,
    @JsonKey(name: '__v') final int? v,
  }) = _$TicketIdImpl;

  factory _TicketId.fromJson(Map<String, dynamic> json) =
      _$TicketIdImpl.fromJson;

  @override
  @JsonKey(name: '_id')
  String? get id;
  @override
  @JsonKey(name: 'event')
  String? get event;
  @override
  @JsonKey(name: 'about')
  String? get about;
  @override
  @JsonKey(name: 'name')
  String? get name;
  @override
  @JsonKey(name: 'price')
  int? get price;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'limit')
  int? get limit;
  @override
  @JsonKey(name: 'purchaseLimit')
  int? get purchaseLimit;
  @override
  @JsonKey(name: 'sold')
  int? get sold;
  @override
  @JsonKey(name: 'unlimited')
  bool? get unlimited;
  @override
  @JsonKey(name: 'inviteOnly')
  bool? get inviteOnly;
  @override
  @JsonKey(name: 'inviteesMessage')
  String? get inviteesMessage;
  @override
  @JsonKey(name: 'transferFees')
  bool? get transferFees;
  @override
  @JsonKey(name: 'ticketType')
  String? get ticketType;
  @override
  @JsonKey(name: 'perks')
  String? get perks;
  @override
  @JsonKey(name: 'requiresApproval')
  bool? get requiresApproval;
  @override
  @JsonKey(name: 'ticketSchedules')
  List<dynamic>? get ticketSchedules;
  @override
  @JsonKey(name: 'customFields')
  List<dynamic>? get customFields;
  @override
  @JsonKey(name: 'createdAt')
  DateTime? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime? get updatedAt;
  @override
  @JsonKey(name: '__v')
  int? get v;

  /// Create a copy of TicketId
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TicketIdImplCopyWith<_$TicketIdImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
