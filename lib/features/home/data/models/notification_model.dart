import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
class NotificationData with _$NotificationData {
  const factory NotificationData({
    @JsonKey(name: 'notifications') List<NotificationModel>? notifications,
    @JsonKey(name: 'pagination') Pagination? pagination,
    @JsonKey(name: '__v') int? v,
  }) = _NotificationData;

  factory NotificationData.fromJson(Map<String, dynamic> json) => _$NotificationDataFromJson(json);
}

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'user') String? user,
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'message') String? message,
    @JsonKey(name: 'status') String? status,
    @JsonKey(name: 'metadata') Metadata? metadata,
    @JsonKey(name: 'createdAt') DateTime? createdAt,
    @JsonKey(name: 'updatedAt') DateTime? updatedAt,
    @JsonKey(name: '__v') int? v,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
}

@freezed
class Metadata with _$Metadata {
  const factory Metadata({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'screen') String? screen,
    @JsonKey(name: 'eventId') String? eventId,
    @JsonKey(name: 'userId') String? userId,
    @JsonKey(name: 'action') String? action,
    @JsonKey(name: 'priority') String? priority,
    @JsonKey(name: 'startTime') DateTime? startTime,
  }) = _Metadata;

  factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);
}

@freezed
class Pagination with _$Pagination {
  const factory Pagination({
    @JsonKey(name: 'page') int? page,
    @JsonKey(name: 'limit') int? limit,
    @JsonKey(name: 'totalCount') int? totalCount,
    @JsonKey(name: 'totalPages') int? totalPages,
  }) = _Pagination;

  factory Pagination.fromJson(Map<String, dynamic> json) => _$PaginationFromJson(json);
}
