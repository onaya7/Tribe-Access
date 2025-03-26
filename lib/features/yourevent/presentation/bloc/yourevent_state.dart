part of 'yourevent_bloc.dart';

enum YourEventStatus {
  initial,
  getUserEventLoading,
  getUserEventSuccess,
  getUserEventError,
  getEventDetailsLoading,
  getEventDetailsSuccess,
  getEventDetailsError,
  saveEventLoading,
  saveEventSuccess,
  saveEventError,
  unSaveEventLoading,
  unSaveEventSuccess,
  unSaveEventError,
}

@freezed
class YourEventState with _$YourEventState {
  const factory YourEventState({
    @Default(YourEventStatus.initial) YourEventStatus status,
    @Default('') String errorMessage,
    List<UserEventModel>? userEventModel,
    UserEventModel? eventDetails,
  }) = _YourEventState;
}
