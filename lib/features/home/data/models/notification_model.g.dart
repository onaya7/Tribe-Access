// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationDataImpl _$$NotificationDataImplFromJson(Map<String, dynamic> json) => _$NotificationDataImpl(
      notifications: (json['notifications'] as List<dynamic>?)
          ?.map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null ? null : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
      v: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$NotificationDataImplToJson(_$NotificationDataImpl instance) => <String, dynamic>{
      'notifications': instance.notifications,
      'pagination': instance.pagination,
      '__v': instance.v,
    };

_$NotificationModelImpl _$$NotificationModelImplFromJson(Map<String, dynamic> json) => _$NotificationModelImpl(
      id: json['_id'] as String?,
      user: json['user'] as String?,
      type: json['type'] as String?,
      title: json['title'] as String?,
      message: json['message'] as String?,
      status: json['status'] as String?,
      metadata: json['metadata'] == null ? null : Metadata.fromJson(json['metadata'] as Map<String, dynamic>),
      createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
      v: (json['__v'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$NotificationModelImplToJson(_$NotificationModelImpl instance) => <String, dynamic>{
      '_id': instance.id,
      'user': instance.user,
      'type': instance.type,
      'title': instance.title,
      'message': instance.message,
      'status': instance.status,
      'metadata': instance.metadata,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      '__v': instance.v,
    };

_$MetadataImpl _$$MetadataImplFromJson(Map<String, dynamic> json) => _$MetadataImpl(
      type: json['type'] as String?,
      screen: json['screen'] as String?,
      eventId: json['eventId'] as String?,
      userId: json['userId'] as String?,
      action: json['action'] as String?,
      priority: json['priority'] as String?,
      startTime: json['startTime'] == null ? null : DateTime.parse(json['startTime'] as String),
    );

Map<String, dynamic> _$$MetadataImplToJson(_$MetadataImpl instance) => <String, dynamic>{
      'type': instance.type,
      'screen': instance.screen,
      'eventId': instance.eventId,
      'userId': instance.userId,
      'action': instance.action,
      'priority': instance.priority,
      'startTime': instance.startTime?.toIso8601String(),
    };

_$PaginationImpl _$$PaginationImplFromJson(Map<String, dynamic> json) => _$PaginationImpl(
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      totalCount: (json['totalCount'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PaginationImplToJson(_$PaginationImpl instance) => <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'totalCount': instance.totalCount,
      'totalPages': instance.totalPages,
    };
