// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orderdetails_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderDetailsImpl _$$OrderDetailsImplFromJson(Map<String, dynamic> json) =>
    _$OrderDetailsImpl(
      event: json['event'] == null
          ? null
          : Event.fromJson(json['event'] as Map<String, dynamic>),
      order: json['order'] == null
          ? null
          : Order.fromJson(json['order'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OrderDetailsImplToJson(_$OrderDetailsImpl instance) =>
    <String, dynamic>{'event': instance.event, 'order': instance.order};

_$EventImpl _$$EventImplFromJson(Map<String, dynamic> json) => _$EventImpl(
  name: json['name'] as String?,
  info: json['info'] as String?,
  timeDate: json['timeDate'] == null
      ? null
      : TimeDate.fromJson(json['timeDate'] as Map<String, dynamic>),
  address: json['address'] == null
      ? null
      : Address.fromJson(json['address'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$EventImplToJson(_$EventImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'info': instance.info,
      'timeDate': instance.timeDate,
      'address': instance.address,
    };

_$AddressImpl _$$AddressImplFromJson(Map<String, dynamic> json) =>
    _$AddressImpl(
      type: json['type'] as String?,
      coordinates: (json['coordinates'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      address: json['address'] as String?,
      placeName: json['placeName'] as String?,
    );

Map<String, dynamic> _$$AddressImplToJson(_$AddressImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'coordinates': instance.coordinates,
      'address': instance.address,
      'placeName': instance.placeName,
    };

_$TimeDateImpl _$$TimeDateImplFromJson(Map<String, dynamic> json) =>
    _$TimeDateImpl(
      start: json['start'] == null
          ? null
          : DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
    );

Map<String, dynamic> _$$TimeDateImplToJson(_$TimeDateImpl instance) =>
    <String, dynamic>{
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
    };

_$OrderImpl _$$OrderImplFromJson(Map<String, dynamic> json) => _$OrderImpl(
  id: json['id'] as String?,
  purchaseDate: json['purchaseDate'] as String?,
  tickets: (json['tickets'] as List<dynamic>?)
      ?.map((e) => Ticket.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalAmount: (json['totalAmount'] as num?)?.toInt(),
  platformFee: (json['platformFee'] as num?)?.toInt(),
);

Map<String, dynamic> _$$OrderImplToJson(_$OrderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'purchaseDate': instance.purchaseDate,
      'tickets': instance.tickets,
      'totalAmount': instance.totalAmount,
      'platformFee': instance.platformFee,
    };

_$TicketImpl _$$TicketImplFromJson(Map<String, dynamic> json) => _$TicketImpl(
  ticketId: json['ticketId'] == null
      ? null
      : TicketId.fromJson(json['ticketId'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num?)?.toInt(),
  price: (json['price'] as num?)?.toInt(),
);

Map<String, dynamic> _$$TicketImplToJson(_$TicketImpl instance) =>
    <String, dynamic>{
      'ticketId': instance.ticketId,
      'quantity': instance.quantity,
      'price': instance.price,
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
