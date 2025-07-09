import 'package:freezed_annotation/freezed_annotation.dart';

part 'orderdetails_model.freezed.dart';
part 'orderdetails_model.g.dart';

@freezed
class OrderDetails with _$OrderDetails {
  const factory OrderDetails({
    @JsonKey(name: 'event') Event? event,
    @JsonKey(name: 'order') Order? order,
  }) = _OrderDetails;

  factory OrderDetails.fromJson(Map<String, dynamic> json) => _$OrderDetailsFromJson(json);
}

@freezed
class Event with _$Event {
  const factory Event({
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'info') String? info,
    @JsonKey(name: 'timeDate') TimeDate? timeDate,
    @JsonKey(name: 'address') Address? address,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}

@freezed
class Address with _$Address {
  const factory Address({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
}

@freezed
class TimeDate with _$TimeDate {
  const factory TimeDate({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  }) = _TimeDate;

  factory TimeDate.fromJson(Map<String, dynamic> json) => _$TimeDateFromJson(json);
}

@freezed
class Order with _$Order {
  const factory Order({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'purchaseDate') String? purchaseDate,
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'totalAmount') int? totalAmount,
    @JsonKey(name: 'platformFee') int? platformFee,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

@freezed
class Ticket with _$Ticket {
  const factory Ticket({
    @JsonKey(name: 'ticketId') TicketId? ticketId,
    @JsonKey(name: 'quantity') int? quantity,
    @JsonKey(name: 'price') int? price,
  }) = _Ticket;

  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);
}

@freezed
class TicketId with _$TicketId {
  const factory TicketId({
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
  }) = _TicketId;

  factory TicketId.fromJson(Map<String, dynamic> json) => _$TicketIdFromJson(json);
}
