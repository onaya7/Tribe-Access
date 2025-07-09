// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ordersummary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderSummaryModelImpl _$$OrderSummaryModelImplFromJson(Map<String, dynamic> json) => _$OrderSummaryModelImpl(
      event: json['event'] == null ? null : Event.fromJson(json['event'] as Map<String, dynamic>),
      tickets: (json['tickets'] as List<dynamic>?)?.map((e) => Ticket.fromJson(e as Map<String, dynamic>)).toList(),
      subtotal: (json['subtotal'] as num?)?.toInt(),
      fees: (json['fees'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$OrderSummaryModelImplToJson(_$OrderSummaryModelImpl instance) => <String, dynamic>{
      'event': instance.event,
      'tickets': instance.tickets,
      'subtotal': instance.subtotal,
      'fees': instance.fees,
      'total': instance.total,
    };

_$EventImpl _$$EventImplFromJson(Map<String, dynamic> json) => _$EventImpl(
      id: json['id'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      date: json['date'] == null ? null : Date.fromJson(json['date'] as Map<String, dynamic>),
      address: json['address'] as String?,
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$$EventImplToJson(_$EventImpl instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'date': instance.date,
      'address': instance.address,
      'currency': instance.currency,
    };

_$DateImpl _$$DateImplFromJson(Map<String, dynamic> json) => _$DateImpl(
      start: json['start'] == null ? null : DateTime.parse(json['start'] as String),
      end: json['end'] == null ? null : DateTime.parse(json['end'] as String),
    );

Map<String, dynamic> _$$DateImplToJson(_$DateImpl instance) => <String, dynamic>{
      'start': instance.start?.toIso8601String(),
      'end': instance.end?.toIso8601String(),
    };

_$TicketImpl _$$TicketImplFromJson(Map<String, dynamic> json) => _$TicketImpl(
      id: json['id'] as String?,
      name: json['name'] as String?,
      price: (json['price'] as num?)?.toInt(),
      priceWithFees: (json['priceWithFees'] as num?)?.toInt(),
      available: (json['available'] as num?)?.toInt(),
      purchaseLimit: (json['purchaseLimit'] as num?)?.toInt(),
      unlimited: json['unlimited'] as bool?,
      requiresApproval: json['requiresApproval'] as bool?,
      ticketType: json['ticketType'] as String?,
      perks: json['perks'] as String?,
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TicketImplToJson(_$TicketImpl instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
      'priceWithFees': instance.priceWithFees,
      'available': instance.available,
      'purchaseLimit': instance.purchaseLimit,
      'unlimited': instance.unlimited,
      'requiresApproval': instance.requiresApproval,
      'ticketType': instance.ticketType,
      'perks': instance.perks,
      'quantity': instance.quantity,
    };
