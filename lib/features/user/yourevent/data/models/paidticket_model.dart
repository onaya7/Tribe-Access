import 'package:freezed_annotation/freezed_annotation.dart';

part 'paidticket_model.freezed.dart';
part 'paidticket_model.g.dart';

@freezed
class PaidTicket with _$PaidTicket {
  const factory PaidTicket({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'ticketId') TicketId? ticketId,
    @JsonKey(name: 'rsvp') bool? rsvp,
    @JsonKey(name: 'eventId') EventId? eventId,
    @JsonKey(name: 'paymentId') String? paymentId,
    @JsonKey(name: 'claimed') bool? claimed,
    @JsonKey(name: 'code') String? code,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  }) = _PaidTicket;

  factory PaidTicket.fromJson(Map<String, dynamic> json) => _$PaidTicketFromJson(json);
}

@freezed  
class EventId with _$EventId {
  const factory EventId({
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
  }) = _EventId;

  factory EventId.fromJson(Map<String, dynamic> json) => _$EventIdFromJson(json);
}

@freezed
class Date with _$Date {
  const factory Date({@JsonKey(name: 'start') DateTime? start, @JsonKey(name: 'end') DateTime? end}) = _Date;

  factory Date.fromJson(Map<String, dynamic> json) => _$DateFromJson(json);
}

@freezed
class Location with _$Location {
  const factory Location({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  }) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
}

@freezed
class PaymentProvider with _$PaymentProvider {
  const factory PaymentProvider({@JsonKey(name: 'type') String? type}) = _PaymentProvider;

  factory PaymentProvider.fromJson(Map<String, dynamic> json) => _$PaymentProviderFromJson(json);
}

@freezed
class SocialLinks with _$SocialLinks {
  const factory SocialLinks({
    @JsonKey(name: 'twitter') String? twitter,
    @JsonKey(name: 'instagram') String? instagram,
    @JsonKey(name: 'facebook') String? facebook,
    @JsonKey(name: 'website') String? website,
  }) = _SocialLinks;

  factory SocialLinks.fromJson(Map<String, dynamic> json) => _$SocialLinksFromJson(json);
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
