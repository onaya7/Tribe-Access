part of 'radar_bloc.dart';

enum RadarStatus {
  initial,
  getEventWithCoordinatesLoading,
  getEventWithCoordinatesSuccess,
  getEventWithCoordinatesError,
  getEventByIdLoading,
  getEventByIdSuccess,
  getEventByIdError,
  getEventsByFilterLoading,
  getEventsByFilterSuccess,
  getEventsByFilterError,
  getEventsWithCurrentLocationLoading,
  getEventsWithCurrentLocationSuccess,
  getEventsWithCurrentLocationError,
}

@freezed
class RadarState with _$RadarState {
  const factory RadarState.dataLoaded({
    @Default(RadarStatus.initial) RadarStatus status,
    @Default('') String errorMessage,
    EventModel? coordinateEventModel,
    Event? event,
  }) = _DataLoadedRadarState;
}
