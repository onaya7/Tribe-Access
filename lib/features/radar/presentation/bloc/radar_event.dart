part of 'radar_bloc.dart';

@freezed
class RadarEvent with _$RadarEvent {
  const factory RadarEvent.getEventWithCoordinate({
    required String longitude,
    required String latitude,
    required String radius,
  }) = GetEventWithCoordinateEvent;

  const factory RadarEvent.getEventById({
    required String id,
  }) = GetEventByIdEvent;
}
