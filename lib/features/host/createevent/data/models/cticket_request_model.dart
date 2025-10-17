import 'package:freezed_annotation/freezed_annotation.dart';

part 'cticket_request_model.freezed.dart';
part 'cticket_request_model.g.dart';

@freezed
class CTicketRequestModel with _$CTicketRequestModel {
  const factory CTicketRequestModel({
    @JsonKey(name: 'event') String? event,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'about') String? about,
    @JsonKey(name: 'price') int? price,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'limit') int? limit,
    @JsonKey(name: 'purchaseLimit') int? purchaseLimit,
  }) = _CTicketRequestModel;

  factory CTicketRequestModel.fromJson(Map<String, dynamic> json) => _$CTicketRequestModelFromJson(json);
}
