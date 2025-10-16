import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_request_model.freezed.dart';
part 'event_request_model.g.dart';

@freezed
class EventRequestModel with _$EventRequestModel {
  const factory EventRequestModel({
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'isExternalEvent') bool? isExternalEvent, // <-- add this
    @JsonKey(name: 'hostname') String? hostname,
    @JsonKey(name: 'hostNumber') String? hostNumber,
    @JsonKey(name: 'hostEmailAddress') String? hostEmailAddress,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'location') Location? location,
    @JsonKey(name: 'tags') List<String>? tags,
    @JsonKey(name: 'capacity') int? capacity,
    @JsonKey(name: 'visibility') String? visibility,
    @JsonKey(name: 'socialLinks') SocialLinks? socialLinks,
    @JsonKey(name: 'paymentProviders') List<dynamic>? paymentProviders, // <-- add this
    @JsonKey(name: 'eventType') String? eventType,
    @JsonKey(name: 'repeats') int? repeats,
    @JsonKey(name: 'category') String? category,
    @JsonKey(name: 'currency') String? currency,
    @JsonKey(name: 'ticketsVariation') String? ticketsVariation,
  }) = _EventRequestModel;

  factory EventRequestModel.fromJson(Map<String, dynamic> json) => _$EventRequestModelFromJson(json);
}

@freezed
class Date with _$Date {
  const factory Date({@JsonKey(name: 'start') DateTime? start, @JsonKey(name: 'end') DateTime? end}) = _Date;

  factory Date.fromJson(Map<String, dynamic> json) => _$DateFromJson(json);
}

@freezed
class Location with _$Location {
  const factory Location({
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'type') String? type,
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
