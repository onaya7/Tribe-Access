// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paidticket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaidTicketImpl _$$PaidTicketImplFromJson(Map<String, dynamic> json) =>
    _$PaidTicketImpl(
      id: json['_id'] as String?,
      userId: json['userId'] as String?,
      ticketId: json['ticketId'] == null
          ? null
          : TicketId.fromJson(json['ticketId'] as Map<String, dynamic>),
      eventId: json['eventId'] == null
          ? null
          : EventId.fromJson(json['eventId'] as Map<String, dynamic>),
      paymentId: json['paymentId'] as String?,
      claimed: json['claimed'] as bool?,
      code: json['code'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PaidTicketImplToJson(_$PaidTicketImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'userId': instance.userId,
      'ticketId': instance.ticketId,
      'eventId': instance.eventId,
      'paymentId': instance.paymentId,
      'claimed': instance.claimed,
      'code': instance.code,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
    };

_$EventIdImpl _$$EventIdImplFromJson(Map<String, dynamic> json) =>
    _$EventIdImpl(
      date: json['date'] == null
          ? null
          : Date.fromJson(json['date'] as Map<String, dynamic>),
      id: json['_id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      isExternalEvent: json['isExternalEvent'] as bool?,
      hostname: json['hostname'] as String?,
      hostNumber: json['hostNumber'] as String?,
      hostEmailAddress: json['hostEmailAddress'] as String?,
      createdBy: json['createdBy'] as String?,
      location: json['location'] == null
          ? null
          : Location.fromJson(json['location'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      capacity: (json['capacity'] as num?)?.toInt(),
      tickets: (json['tickets'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      imageUrls: json['imageUrls'] as List<dynamic>?,
      visibility: json['visibility'] as String?,
      status: json['status'] as String?,
      socialLinks: json['socialLinks'] == null
          ? null
          : SocialLinks.fromJson(json['socialLinks'] as Map<String, dynamic>),
      paymentProviders: (json['paymentProviders'] as List<dynamic>?)
          ?.map((e) => PaymentProvider.fromJson(e as Map<String, dynamic>))
          .toList(),
      eventType: json['eventType'] as String?,
      repeats: (json['repeats'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      totalTicketsSold: (json['totalTicketsSold'] as num?)?.toInt(),
      ticketsVariation: json['ticketsVariation'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
      eventIdId: json['id'] as String?,
    );

Map<String, dynamic> _$$EventIdImplToJson(_$EventIdImpl instance) =>
    <String, dynamic>{
      'date': instance.date,
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'isExternalEvent': instance.isExternalEvent,
      'hostname': instance.hostname,
      'hostNumber': instance.hostNumber,
      'hostEmailAddress': instance.hostEmailAddress,
      'createdBy': instance.createdBy,
      'location': instance.location,
      'tags': instance.tags,
      'capacity': instance.capacity,
      'tickets': instance.tickets,
      'imageUrls': instance.imageUrls,
      'visibility': instance.visibility,
      'status': instance.status,
      'socialLinks': instance.socialLinks,
      'paymentProviders': instance.paymentProviders,
      'eventType': instance.eventType,
      'repeats': instance.repeats,
      'currency': instance.currency,
      'totalTicketsSold': instance.totalTicketsSold,
      'ticketsVariation': instance.ticketsVariation,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
      'id': instance.eventIdId,
    };

_$DateImpl _$$DateImplFromJson(Map<String, dynamic> json) => _$DateImpl(
  start: json['start'] == null ? null : DateTime.parse(json['start'] as String),
  end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
);

Map<String, dynamic> _$$DateImplToJson(_$DateImpl instance) =>
    <String, dynamic>{
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
    };

_$LocationImpl _$$LocationImplFromJson(Map<String, dynamic> json) =>
    _$LocationImpl(
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      address: json['address'] as String?,
      placeName: json['placeName'] as String?,
    );

Map<String, dynamic> _$$LocationImplToJson(_$LocationImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
      'address': instance.address,
      'placeName': instance.placeName,
    };

_$PaymentProviderImpl _$$PaymentProviderImplFromJson(
  Map<String, dynamic> json,
) => _$PaymentProviderImpl(type: json['type'] as String?);

Map<String, dynamic> _$$PaymentProviderImplToJson(
  _$PaymentProviderImpl instance,
) => <String, dynamic>{'type': instance.type};

_$SocialLinksImpl _$$SocialLinksImplFromJson(Map<String, dynamic> json) =>
    _$SocialLinksImpl(
      twitter: json['twitter'] as String?,
      instagram: json['instagram'] as String?,
      facebook: json['facebook'] as String?,
      website: json['website'] as String?,
    );

Map<String, dynamic> _$$SocialLinksImplToJson(_$SocialLinksImpl instance) =>
    <String, dynamic>{
      'twitter': instance.twitter,
      'instagram': instance.instagram,
      'facebook': instance.facebook,
      'website': instance.website,
    };

_$TicketIdImpl _$$TicketIdImplFromJson(Map<String, dynamic> json) =>
    _$TicketIdImpl(
      id: json['_id'] as String?,
      event: json['event'] as String?,
      about: json['about'] as String?,
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      status: json['status'] as String?,
      limit: (json['limit'] as num?)?.toInt(),
      purchaseLimit: (json['purchaseLimit'] as num?)?.toInt(),
      sold: (json['sold'] as num?)?.toInt(),
      unlimited: json['unlimited'] as bool?,
      inviteOnly: json['inviteOnly'] as bool?,
      inviteesMessage: json['inviteesMessage'] as String?,
      transferFees: json['transferFees'] as bool?,
      ticketType: json['ticketType'] as String?,
      perks: json['perks'] as String?,
      requiresApproval: json['requiresApproval'] as bool?,
      ticketSchedules: json['ticketSchedules'] as List<dynamic>?,
      customFields: json['customFields'] as List<dynamic>?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TicketIdImplToJson(_$TicketIdImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'event': instance.event,
      'about': instance.about,
      'name': instance.name,
      'price': instance.price,
      'status': instance.status,
      'limit': instance.limit,
      'purchaseLimit': instance.purchaseLimit,
      'sold': instance.sold,
      'unlimited': instance.unlimited,
      'inviteOnly': instance.inviteOnly,
      'inviteesMessage': instance.inviteesMessage,
      'transferFees': instance.transferFees,
      'ticketType': instance.ticketType,
      'perks': instance.perks,
      'requiresApproval': instance.requiresApproval,
      'ticketSchedules': instance.ticketSchedules,
      'customFields': instance.customFields,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
    };
