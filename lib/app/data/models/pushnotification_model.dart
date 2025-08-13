import 'package:freezed_annotation/freezed_annotation.dart';

part 'pushnotification_model.freezed.dart';
part 'pushnotification_model.g.dart';

@freezed
abstract class PushNotificationModel with _$PushNotificationModel {
  const factory PushNotificationModel({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'screen') String? screen,
    @JsonKey(name: 'eventId') String? eventId,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'image') String? image,
    @JsonKey(name: 'action') String? action,
    @JsonKey(name: 'priority') String? priority,
    @JsonKey(name: 'startTime') String? startTime,
  }) = _PushNotificationModel;

  factory PushNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$PushNotificationModelFromJson(json);
}
