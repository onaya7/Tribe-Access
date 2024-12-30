part of 'radar_bloc.dart';

enum RadarStatus {
  initial,
  getEventWithCoordinatesLoading,
  getEventWithCoordinatesSuccess,
  getEventWithCoordinatesError,
  getEventByIdLoading,
  getEventByIdSuccess,
  getEventByIdError,
}

@freezed
class RadarState with _$RadarState {
  const factory RadarState({
    @Default(RadarStatus.initial) RadarStatus status,
    @Default('') String errorMessage,
    EventModel? coordinateEventModel,
    Event? event,
  }) = _RadarState;
}
