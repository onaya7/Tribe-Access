import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
abstract class EventModel with _$EventModel {
  const factory EventModel({DateTime? date, List<Events>? events}) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) => _$EventModelFromJson(json);
}

@freezed
abstract class Events with _$Events {
  const factory Events({
    String? imgUrl,
    String? title,
    String? event,
    String? venue,
    String? hostImgUrl,
    String? hostName,
    DateTime? eventTime,
    double? latitude,
    double? longitude,
  }) = _Events;

  factory Events.fromJson(Map<String, dynamic> json) => _$EventsFromJson(json);
}
