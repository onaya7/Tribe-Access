part of 'yourevent_bloc.dart';

enum YourEventStatus {
  initial,
  getUserEventLoading,
  getUserEventSuccess,
  getUserEventError,
}

@freezed
class YourEventState with _$YourEventState {
  const factory YourEventState({
    @Default(YourEventStatus.initial) YourEventStatus status,
    @Default('') String errorMessage,
    List<Event>? userEventModel,
  }) = _YourEventState;
}
