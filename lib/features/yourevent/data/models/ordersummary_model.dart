import 'package:freezed_annotation/freezed_annotation.dart';

part 'ordersummary_model.freezed.dart';
part 'ordersummary_model.g.dart';

@freezed
class OrderSummaryModel with _$OrderSummaryModel {
  const factory OrderSummaryModel({
    @JsonKey(name: 'event') Event? event,
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'subtotal') int? subtotal,
    @JsonKey(name: 'fees') int? fees,
    @JsonKey(name: 'total') int? total,
  }) = _OrderSummaryModel;

  factory OrderSummaryModel.fromJson(Map<String, dynamic> json) => _$OrderSummaryModelFromJson(json);
}

@freezed
class Event with _$Event {
  const factory Event({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'currency') String? currency,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
}

@freezed
class Date with _$Date {
  const factory Date({
    @JsonKey(name: 'start') DateTime? start,
    @JsonKey(name: 'end') DateTime? end,
  }) = _Date;

  factory Date.fromJson(Map<String, dynamic> json) => _$DateFromJson(json);
}

@freezed
class Ticket with _$Ticket {
  const factory Ticket({
    @JsonKey(name: 'id') String? id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'priceWithFees') int? priceWithFees,
    @JsonKey(name: 'available') int? available,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
    @JsonKey(name: 'unlimited') bool? unlimited,
    @JsonKey(name: 'requiresApproval') bool? requiresApproval,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'perks') String? perks,
    @JsonKey(name: 'quantity') int? quantity,
  }) = _Ticket;

  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);
}
