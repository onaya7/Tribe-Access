import 'package:freezed_annotation/freezed_annotation.dart';

part 'hostdashboard_model.freezed.dart';
part 'hostdashboard_model.g.dart';

@freezed
class HostDashboardModel with _$HostDashboardModel {
  const factory HostDashboardModel({
    @JsonKey(name: 'totalEvents') int? totalEvents,
    @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
    @JsonKey(name: 'totalRevenue') int? totalRevenue,
    @JsonKey(name: 'totalProfit') int? totalProfit,
    @JsonKey(name: 'nextEvent') NextEvent? nextEvent,
  }) = _HostDashboardModel;

  factory HostDashboardModel.fromJson(Map<String, dynamic> json) => _$HostDashboardModelFromJson(json);
}

@freezed
class NextEvent with _$NextEvent {
  const factory NextEvent({
    @JsonKey(name: '_id') String? id,
    @JsonKey(name: 'title') String? title,
    @JsonKey(name: 'date') Date? date,
    @JsonKey(name: 'location') Location? location,
    @JsonKey(name: 'hostImage') dynamic hostImage,
    @JsonKey(name: 'imageUrls') List<String>? imageUrls,
    @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
    @JsonKey(name: 'totalRevenue') int? totalRevenue,
  }) = _NextEvent;

  factory NextEvent.fromJson(Map<String, dynamic> json) => _$NextEventFromJson(json);
}

@freezed
class Date with _$Date {
  const factory Date({@JsonKey(name: 'start') DateTime? start, @JsonKey(name: 'end') DateTime? end}) = _Date;

  factory Date.fromJson(Map<String, dynamic> json) => _$DateFromJson(json);
}

@freezed
class Location with _$Location {
  const factory Location({
    @JsonKey(name: 'type') String? type,
    @JsonKey(name: 'coordinates') List<double>? coordinates,
    @JsonKey(name: 'address') String? address,
    @JsonKey(name: 'placeName') String? placeName,
  }) = _Location;

  factory Location.fromJson(Map<String, dynamic> json) => _$LocationFromJson(json);
}
