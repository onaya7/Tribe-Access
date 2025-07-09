// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventModelImpl _$$EventModelImplFromJson(Map<String, dynamic> json) => _$EventModelImpl(
      events: (json['events'] as List<dynamic>?)?.map((e) => Event.fromJson(e as Map<String, dynamic>)).toList(),
      metadata: json['metadata'] == null ? null : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$EventModelImplToJson(_$EventModelImpl instance) => <String, dynamic>{
      'events': instance.events,
      'metadata': instance.metadata,
    };

_$EventImpl _$$EventImplFromJson(Map<String, dynamic> json) => _$EventImpl(
      date: json['date'] == null ? null : Date.fromJson(json['date'] as Map<String, dynamic>),
      id: json['_id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      isExternalEvent: json['isExternalEvent'] as bool?,
      hostImage: json['hostImage'] as String?,
      hostname: json['hostname'] as String?,
      hostNumber: json['hostNumber'] as String?,
      hostEmailAddress: json['hostEmailAddress'] as String?,
      createdBy: json['createdBy'] as String?,
      location: json['location'] == null ? null : Location.fromJson(json['location'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      capacity: (json['capacity'] as num?)?.toInt(),
      tickets: (json['tickets'] as List<dynamic>?)?.map((e) => e as String).toList(),
      imageUrls: (json['imageUrls'] as List<dynamic>?)?.map((e) => e as String).toList(),
      visibility: json['visibility'] as String?,
      status: json['status'] as String?,
      socialLinks:
          json['socialLinks'] == null ? null : SocialLinks.fromJson(json['socialLinks'] as Map<String, dynamic>),
      paymentProviders: (json['paymentProviders'] as List<dynamic>?)
          ?.map((e) => PaymentProvider.fromJson(e as Map<String, dynamic>))
          .toList(),
      eventType: json['eventType'] as String?,
      repeats: (json['repeats'] as num?)?.toInt(),
      currency: json['currency'] as String?,
      totalTicketsSold: (json['totalTicketsSold'] as num?)?.toInt(),
      ticketsVariation: json['ticketsVariation'] as String?,
      createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
      eventId: json['id'] as String?,
    );

Map<String, dynamic> _$$EventImplToJson(_$EventImpl instance) => <String, dynamic>{
      'date': instance.date,
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'isExternalEvent': instance.isExternalEvent,
      'hostImage': instance.hostImage,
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
      'id': instance.eventId,
    };

_$DateImpl _$$DateImplFromJson(Map<String, dynamic> json) => _$DateImpl(
      start: json['start'] == null ? null : DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
    );

Map<String, dynamic> _$$DateImplToJson(_$DateImpl instance) => <String, dynamic>{
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
    };

_$LocationImpl _$$LocationImplFromJson(Map<String, dynamic> json) => _$LocationImpl(
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List<dynamic>?)?.map((e) => (e as num).toDouble()).toList(),
      address: json['address'] as String?,
      placeName: json['placeName'] as String?,
    );

Map<String, dynamic> _$$LocationImplToJson(_$LocationImpl instance) => <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
      'address': instance.address,
      'placeName': instance.placeName,
    };

_$PaymentProviderImpl _$$PaymentProviderImplFromJson(Map<String, dynamic> json) => _$PaymentProviderImpl(
      type: json['type'] as String?,
    );

Map<String, dynamic> _$$PaymentProviderImplToJson(_$PaymentProviderImpl instance) => <String, dynamic>{
      'type': instance.type,
    };

_$SocialLinksImpl _$$SocialLinksImplFromJson(Map<String, dynamic> json) => _$SocialLinksImpl(
      twitter: json['twitter'] as String?,
      instagram: json['instagram'] as String?,
      facebook: json['facebook'] as String?,
      website: json['website'] as String?,
    );

Map<String, dynamic> _$$SocialLinksImplToJson(_$SocialLinksImpl instance) => <String, dynamic>{
      'twitter': instance.twitter,
      'instagram': instance.instagram,
      'facebook': instance.facebook,
      'website': instance.website,
    };

_$MetadataImpl _$$MetadataImplFromJson(Map<String, dynamic> json) => _$MetadataImpl(
      currentPage: (json['currentPage'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
      totalEvents: (json['totalEvents'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$MetadataImplToJson(_$MetadataImpl instance) => <String, dynamic>{
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'totalEvents': instance.totalEvents,
      'limit': instance.limit,
    };
