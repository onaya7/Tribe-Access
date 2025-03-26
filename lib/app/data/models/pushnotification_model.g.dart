// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pushnotification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PushNotificationModelImpl _$$PushNotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PushNotificationModelImpl(
      type: json['type'] as String?,
      screen: json['screen'] as String?,
      eventId: json['eventId'] as String?,
      userId: json['userId'] as String?,
      image: json['image'] as String?,
      action: json['action'] as String?,
      priority: json['priority'] as String?,
      startTime: json['startTime'] as String?,
    );

Map<String, dynamic> _$$PushNotificationModelImplToJson(
        _$PushNotificationModelImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'screen': instance.screen,
      'eventId': instance.eventId,
      'userId': instance.userId,
      'image': instance.image,
      'action': instance.action,
      'priority': instance.priority,
      'startTime': instance.startTime,
    };
