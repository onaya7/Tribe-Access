import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';

part 'eventstate_model.freezed.dart';
part 'eventstate_model.g.dart';

@freezed
class EventstateModel with _$EventstateModel {
  const factory EventstateModel({
    @JsonKey(defaultValue: false) bool? eventStep1Completed,
    @JsonKey(defaultValue: false) bool? eventStep2Completed,
    @JsonKey(defaultValue: false) bool? eventStep3Completed,
    @JsonKey(defaultValue: 0) int? currentStep,
    @JsonKey() String? id,
    @JsonKey() String? eventName,
    @JsonKey() String? startDate,
    @JsonKey() String? endDate,
    @JsonKey() String? startTime,
    @JsonKey() String? endTime,
    @JsonKey() Location? location,
    @JsonKey() String? description,
    @JsonKey() String? categories,
    @JsonKey() List<String>? tags,
    @JsonKey() bool? isPaidEvent,
    @JsonKey() String? externalLink,
    @JsonKey() bool? isExternalEvent,
    @JsonKey() SocialLinks? socialLinks,
    @JsonKey() List<dynamic>? paymentProviders,
    @JsonKey() String? ticketsVariation,
    @JsonKey() String? visibility,
    @JsonKey() int? capacity,
    @JsonKey() int? repeats,
    @JsonKey() String? eventType,
    @JsonKey() String? currency,
  }) = _EventstateModel;

  factory EventstateModel.fromJson(Map<String, dynamic> json) => _$EventstateModelFromJson(json);
}
