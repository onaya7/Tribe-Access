part of 'yourevent_bloc.dart';

@freezed
class YourEvent with _$YourEvent {
  const factory YourEvent.getUserEvent({
    required String status,
  }) = GetUserEvent;

  const factory YourEvent.getEventDetails({
    required String eventId,
  }) = GetEventDetails;

  const factory YourEvent.saveEvent({
    required String eventId,
  }) = SaveEvent;

  const factory YourEvent.unSaveEvent({
    required String eventId,
  }) = UnSaveEvent;
}
