part of 'radar_bloc.dart';

@freezed
sealed class RadarEvent with _$RadarEvent {
  const factory RadarEvent.getEventWithCoordinate({
    required String longitude,
    required String latitude,
    required String radius,
  }) = GetEventWithCoordinateEvent;

  const factory RadarEvent.getEventById({required String id}) =
      GetEventByIdEvent;

  const factory RadarEvent.getEventsByFilter({
    required String startDate,
    required String endDate,
    required FilterLocation location,
    required double priceRangeMax,
    required double searchRadiusKm,
    @Default(0.0) double priceRangeMin,
  }) = GetEventsByFilterEvent;

  const factory RadarEvent.getEventsWithCurrentLocation({
    @Default('100') String radius,
  }) = GetEventsWithCurrentLocationEvent;
}
