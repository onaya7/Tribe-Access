part of 'yourevent_bloc.dart';

@freezed
class YourEvent with _$YourEvent {
  const factory YourEvent.getUserEvent({
    required String status,
  }) = GetUserEvent;
}
