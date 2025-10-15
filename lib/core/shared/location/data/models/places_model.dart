import 'package:freezed_annotation/freezed_annotation.dart';

part 'places_model.freezed.dart';
part 'places_model.g.dart';

@freezed
class PlacesModel with _$PlacesModel {
  const factory PlacesModel({
    @JsonKey(name: 'description') String? description,
    @JsonKey(name: 'place_id') String? placeId,
    @JsonKey(name: 'matched_substrings') List<MatchedSubstring>? matchedSubstrings,
    @JsonKey(name: 'structured_formatting') StructuredFormatting? structuredFormatting,
    @JsonKey(name: 'terms') List<Term>? terms,
  }) = _PlacesModel;

  factory PlacesModel.fromJson(Map<String, dynamic> json) => _$PlacesModelFromJson(json);
}

@freezed
class MatchedSubstring with _$MatchedSubstring {
  const factory MatchedSubstring({@JsonKey(name: 'length') int? length, @JsonKey(name: 'offset') int? offset}) =
      _MatchedSubstring;

  factory MatchedSubstring.fromJson(Map<String, dynamic> json) => _$MatchedSubstringFromJson(json);
}

@freezed
class StructuredFormatting with _$StructuredFormatting {
  const factory StructuredFormatting({
    @JsonKey(name: 'main_text') String? mainText,
    @JsonKey(name: 'main_text_matched_substrings') List<MatchedSubstring>? mainTextMatchedSubstrings,
    @JsonKey(name: 'secondary_text') String? secondaryText,
    @JsonKey(name: 'secondary_text_matched_substrings') List<MatchedSubstring>? secondaryTextMatchedSubstrings,
  }) = _StructuredFormatting;

  factory StructuredFormatting.fromJson(Map<String, dynamic> json) => _$StructuredFormattingFromJson(json);
}

@freezed
class Term with _$Term {
  const factory Term({@JsonKey(name: 'offset') int? offset, @JsonKey(name: 'value') String? value}) = _Term;

  factory Term.fromJson(Map<String, dynamic> json) => _$TermFromJson(json);
}
