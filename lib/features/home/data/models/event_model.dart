import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
class EventModel with _$EventModel {
  const factory EventModel({
    @JsonKey(name: 'events') List<Event>? events,
    @JsonKey(name: 'metadata') Metadata? metadata,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) => _$EventModelFromJson(json);
}

@freezed
class Event with _$Event {
  const factory Event({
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
    @JsonKey(name: 'tickets') List<Ticket>? tickets,
    @JsonKey(name: 'imageUrls') List<String>? imageUrls,
    @JsonKey(name: 'visibility') String? visibility,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
    @JsonKey(name: 'availableTickets') int? availableTickets,
    @JsonKey(name: 'id') String? eventId,
    @JsonKey(name: 'hostImage') String? hostImage,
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
class Ticket with _$Ticket {
  const factory Ticket({
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'quantity') int? quantity,
    @JsonKey(name: 'sold') int? sold,
    @JsonKey(name: '_id') String? id,
  }) = _Ticket;

  factory Ticket.fromJson(Map<String, dynamic> json) => _$TicketFromJson(json);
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
