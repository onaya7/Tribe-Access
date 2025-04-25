import 'package:freezed_annotation/freezed_annotation.dart';

part 'userevent_model.freezed.dart';
part 'userevent_model.g.dart';

@freezed
class UserEventModel with _$UserEventModel {
  const factory UserEventModel({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'user') String? user,
    @JsonKey(name: 'event') UserEvent? event,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
    @JsonKey(name: 'isUserEvent') bool? saved,
  }) = _UserEventModel;

  factory UserEventModel.fromJson(Map<String, dynamic> json) => _$UserEventModelFromJson(json);
}

@freezed
class UserEvent with _$UserEvent {
  const factory UserEvent({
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
    @JsonKey(name: 'hostImage') String? hostImage,
    @JsonKey(name: 'availableTickets') int? availableTickets,
    @JsonKey(name: 'id') String? eventId,
  }) = _UserEvent;

  factory UserEvent.fromJson(Map<String, dynamic> json) => _$UserEventFromJson(json);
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
