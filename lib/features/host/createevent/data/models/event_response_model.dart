import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_response_model.freezed.dart';
part 'event_response_model.g.dart';

@freezed
class EventResponseModel with _$EventResponseModel {
  const factory EventResponseModel({@JsonKey(name: 'newEvent') NewEvent? newEvent}) = _EventResponseModel;

  factory EventResponseModel.fromJson(Map<String, dynamic> json) => _$EventResponseModelFromJson(json);
}

@freezed
class NewEvent with _$NewEvent {
  const factory NewEvent({
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'isExternalEvent') bool? isExternalEvent,
    @JsonKey(name: 'hostname') String? hostname,
    @JsonKey(name: 'hostNumber') String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
    @JsonKey(name: 'createdBy') String? createdBy,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'location') Location? location,
    @JsonKey(name: 'tags') List<String>? tags,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'capacity') int? capacity,
    @JsonKey(name: 'tickets') List<dynamic>? tickets,
    @JsonKey(name: 'imageUrls') List<dynamic>? imageUrls,
    @JsonKey(name: 'visibility') String? visibility,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'socialLinks') SocialLinks? socialLinks,
    @JsonKey(name: 'eventType') String? eventType,
    @JsonKey(name: 'repeats') int? repeats,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
    @JsonKey(name: 'ticketsVariation') String? ticketsVariation,
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'paymentProviders') List<dynamic>? paymentProviders,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
    @JsonKey(name: 'id') String? newEventId,
  }) = _NewEvent;

  factory NewEvent.fromJson(Map<String, dynamic> json) => _$NewEventFromJson(json);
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
class SocialLinks with _$SocialLinks {
  const factory SocialLinks({
    @JsonKey(name: 'twitter') String? twitter,
    @JsonKey(name: 'instagram') String? instagram,
    @JsonKey(name: 'facebook') String? facebook,
    @JsonKey(name: 'website') String? website,
  }) = _SocialLinks;

  factory SocialLinks.fromJson(Map<String, dynamic> json) => _$SocialLinksFromJson(json);
}
