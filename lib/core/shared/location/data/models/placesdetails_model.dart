import 'package:freezed_annotation/freezed_annotation.dart';

part 'placesdetails_model.freezed.dart';
part 'placesdetails_model.g.dart';

@freezed
class PlaceDetails with _$PlaceDetails {
  const factory PlaceDetails({
    @JsonKey(name: 'html_attributions') List<dynamic>? htmlAttributions,
    Result? result,
    String? status,
  }) = _PlaceDetails;

  factory PlaceDetails.fromJson(Map<String, dynamic> json) => _$PlaceDetailsFromJson(json);
}

@freezed
class Result with _$Result {
  const factory Result({
    @JsonKey(name: 'address_components') List<AddressComponent>? addressComponents,
    @JsonKey(name: 'adr_address') String? adrAddress,
    @JsonKey(name: 'formatted_address') String? formattedAddress,
    Geometry? geometry,
    String? icon,
    @JsonKey(name: 'icon_background_color') String? iconBackgroundColor,
    @JsonKey(name: 'icon_mask_base_uri') String? iconMaskBaseUri,
    String? name,
    @JsonKey(name: 'place_id') String? placeId,
    @JsonKey(name: 'plus_code') PlusCode? plusCode,
    String? reference,
    List<String>? types,
    String? url,
    @JsonKey(name: 'utc_offset') int? utcOffset,
    String? vicinity,
  }) = _Result;

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);
}

@freezed
class AddressComponent with _$AddressComponent {
  const factory AddressComponent({
    @JsonKey(name: 'long_name') String? longName,
    @JsonKey(name: 'short_name') String? shortName,
    List<String>? types,
  }) = _AddressComponent;

  factory AddressComponent.fromJson(Map<String, dynamic> json) => _$AddressComponentFromJson(json);
}

@freezed
class Geometry with _$Geometry {
  const factory Geometry({Location? location, Viewport? viewport}) = _Geometry;

  factory Geometry.fromJson(Map<String, dynamic> json) => _$GeometryFromJson(json);
}

@freezed
class Location with _$Location {
  const factory Location({double? lat, double? lng}) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
}

@freezed
class Viewport with _$Viewport {
  const factory Viewport({Location? northeast, Location? southwest}) = _Viewport;

  factory Viewport.fromJson(Map<String, dynamic> json) => _$ViewportFromJson(json);
}

@freezed
class PlusCode with _$PlusCode {
  const factory PlusCode({
    @JsonKey(name: 'compound_code') String? compoundCode,
    @JsonKey(name: 'global_code') String? globalCode,
  }) = _PlusCode;

  factory PlusCode.fromJson(Map<String, dynamic> json) => _$PlusCodeFromJson(json);
}
