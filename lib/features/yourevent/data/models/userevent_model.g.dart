// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'userevent_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserEventModelImpl _$$UserEventModelImplFromJson(Map<String, dynamic> json) => _$UserEventModelImpl(
      id: json['_id'] as String?,
      user: json['user'] as String?,
      event: json['event'] == null ? null : UserEvent.fromJson(json['event'] as Map<String, dynamic>),
      status: json['status'] as String?,
      createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
      saved: json['isUserEvent'] as bool?,
    );

Map<String, dynamic> _$$UserEventModelImplToJson(_$UserEventModelImpl instance) => <String, dynamic>{
      '_id': instance.id,
      'user': instance.user,
      'event': instance.event,
      'status': instance.status,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
      'isUserEvent': instance.saved,
    };

_$UserEventImpl _$$UserEventImplFromJson(Map<String, dynamic> json) => _$UserEventImpl(
      date: json['date'] == null ? null : Date.fromJson(json['date'] as Map<String, dynamic>),
      id: json['_id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      isExternalEvent: json['isExternalEvent'] as bool?,
      hostname: json['hostname'] as String?,
      hostNumber: json['hostNumber'] as String?,
      hostEmailAddress: json['hostEmailAddress'] as String?,
      createdBy: json['createdBy'] as String?,
      location: json['location'] == null ? null : Location.fromJson(json['location'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      capacity: (json['capacity'] as num?)?.toInt(),
      tickets: (json['tickets'] as List<dynamic>?)?.map((e) => Ticket.fromJson(e as Map<String, dynamic>)).toList(),
      imageUrls: (json['imageUrls'] as List<dynamic>?)?.map((e) => e as String).toList(),
      visibility: json['visibility'] as String?,
      status: json['status'] as String?,
      createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
      hostImage: json['hostImage'] as String?,
      availableTickets: (json['availableTickets'] as num?)?.toInt(),
      eventId: json['id'] as String?,
    );

Map<String, dynamic> _$$UserEventImplToJson(_$UserEventImpl instance) => <String, dynamic>{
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
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
      'hostImage': instance.hostImage,
      'availableTickets': instance.availableTickets,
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

_$TicketImpl _$$TicketImplFromJson(Map<String, dynamic> json) => _$TicketImpl(
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      quantity: (json['quantity'] as num?)?.toInt(),
      sold: (json['sold'] as num?)?.toInt(),
      id: json['_id'] as String?,
    );

Map<String, dynamic> _$$TicketImplToJson(_$TicketImpl instance) => <String, dynamic>{
      'name': instance.name,
      'price': instance.price,
      'quantity': instance.quantity,
      'sold': instance.sold,
      '_id': instance.id,
    };
