import 'package:freezed_annotation/freezed_annotation.dart';

part 'hyourevent_model.freezed.dart';
part 'hyourevent_model.g.dart';

@freezed
class HYourEventModel with _$HYourEventModel {
  const factory HYourEventModel({
    @JsonKey(name: 'metadata') Metadata? metadata,
    @JsonKey(name: 'events') List<Event>? events,
  }) = _HYourEventModel;

  factory HYourEventModel.fromJson(Map<String, dynamic> json) => _$HYourEventModelFromJson(json);
}

@freezed
class Event with _$Event {
  const factory Event({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'location') Location? location,
    @JsonKey(name: 'tags') List<String>? tags,
    @JsonKey(name: 'capacity') int? capacity,
    @JsonKey(name: 'tickets') List<HTicket>? tickets,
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
    @JsonKey(name: 'id') String? eventId,
    @JsonKey(name: 'hostname') String? hostname,
    @JsonKey(name: 'hostImage') String? hostImage,
    @JsonKey(name: 'hostNumber') String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
  }) = _Event;

  factory Event.fromJson(Map<String, dynamic> json) => _$EventFromJson(json);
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
class HTicket with _$HTicket {
  const factory HTicket({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'ticketSchedules') List<dynamic>? ticketSchedules,
  }) = _HTicket;

  factory HTicket.fromJson(Map<String, dynamic> json) => _$HTicketFromJson(json);
}

@freezed
class Metadata with _$Metadata {
  const factory Metadata({
    @JsonKey(name: 'currentPage') int? currentPage,
    @JsonKey(name: 'totalPages') int? totalPages,
    @JsonKey(name: 'totalEvents') int? totalEvents,
    @JsonKey(name: 'limit') int? limit,
  }) = _Metadata;

  factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);
}
