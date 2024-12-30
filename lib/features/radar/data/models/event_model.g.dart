// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventModelImpl _$$EventModelImplFromJson(Map<String, dynamic> json) => _$EventModelImpl(
      date: json['date'] == null ? null : DateTime.parse(json['date'] as String),
      events: (json['events'] as List<dynamic>?)?.map((e) => Events.fromJson(e as Map<String, dynamic>)).toList(),
    );

Map<String, dynamic> _$$EventModelImplToJson(_$EventModelImpl instance) => <String, dynamic>{
      'date': instance.date?.toIso8601String(),
      'events': instance.events,
    };

_$EventsImpl _$$EventsImplFromJson(Map<String, dynamic> json) => _$EventsImpl(
      imgUrl: json['imgUrl'] as String?,
      title: json['title'] as String?,
      event: json['event'] as String?,
      venue: json['venue'] as String?,
      hostImgUrl: json['hostImgUrl'] as String?,
      hostName: json['hostName'] as String?,
      eventTime: json['eventTime'] == null ? null : DateTime.parse(json['eventTime'] as String),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$EventsImplToJson(_$EventsImpl instance) => <String, dynamic>{
      'imgUrl': instance.imgUrl,
      'title': instance.title,
      'event': instance.event,
      'venue': instance.venue,
      'hostImgUrl': instance.hostImgUrl,
      'hostName': instance.hostName,
      'eventTime': instance.eventTime?.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
