import 'package:freezed_annotation/freezed_annotation.dart';

part 'eventstats_model.freezed.dart';
part 'eventstats_model.g.dart';

@freezed
class EventStatModel with _$EventStatModel {
  const factory EventStatModel({
    @JsonKey(name: 'eventId') String? eventId,
    @JsonKey(name: 'totalTicketsSold') int? totalTicketsSold,
    @JsonKey(name: 'totalRevenue') int? totalRevenue,
    @JsonKey(name: 'totalProfit') double? totalProfit,
    @JsonKey(name: 'ticketsSoldByType') List<TicketsSoldByType>? ticketsSoldByType,
    @JsonKey(name: 'ticketsSoldByAge') List<TicketsSoldByAge>? ticketsSoldByAge,
    @JsonKey(name: 'salesTimeSeries') List<TimeSery>? salesTimeSeries,
    @JsonKey(name: 'profitTimeSeries') List<TimeSery>? profitTimeSeries,
  }) = _EventStatModel;

  factory EventStatModel.fromJson(Map<String, dynamic> json) => _$EventStatModelFromJson(json);
}

@freezed
class TimeSery with _$TimeSery {
  const factory TimeSery({
    @JsonKey(name: 'date') DateTime? date,
    @JsonKey(name: 'sales') int? sales,
    @JsonKey(name: 'profit') double? profit,
    @JsonKey(name: 'ticketsSold') int? ticketsSold,
  }) = _TimeSery;

  factory TimeSery.fromJson(Map<String, dynamic> json) => _$TimeSeryFromJson(json);
}

@freezed
class TicketsSoldByAge with _$TicketsSoldByAge {
  const factory TicketsSoldByAge({
    @JsonKey(name: 'ageRange') String? ageRange,
    @JsonKey(name: 'ticketsSold') int? ticketsSold,
    @JsonKey(name: 'revenue') int? revenue,
    @JsonKey(name: 'profit') double? profit,
  }) = _TicketsSoldByAge;

  factory TicketsSoldByAge.fromJson(Map<String, dynamic> json) => _$TicketsSoldByAgeFromJson(json);
}

@freezed
class TicketsSoldByType with _$TicketsSoldByType {
  const factory TicketsSoldByType({
    @JsonKey(name: 'ticketType') String? ticketType,
    @JsonKey(name: 'ticketName') String? ticketName,
    @JsonKey(name: 'ticketsSold') int? ticketsSold,
    @JsonKey(name: 'revenue') int? revenue,
    @JsonKey(name: 'profit') double? profit,
  }) = _TicketsSoldByType;

  factory TicketsSoldByType.fromJson(Map<String, dynamic> json) => _$TicketsSoldByTypeFromJson(json);
}
