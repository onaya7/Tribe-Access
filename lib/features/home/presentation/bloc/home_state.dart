part of 'home_bloc.dart';

enum HomeStatus {
  initial,
  getEventWithLimitLoading,
  getEventWithLimitSuccess,
  getEventWithLimitError,
  getEventWithDatesLoading,
  getEventWithDatesSuccess,
  getEventWithDatesError,
  getEventWithTagLoading,
  getEventWithTagSuccess,
  getEventWithTagError,
  getEventWithSearchLoading,
  getEventWithSearchSuccess,
  getEventWithSearchError,
  getEventByIdLoading,
  getEventByIdSuccess,
  getEventByIdError,
  getNotificationsLoading,
  getNotificationsSuccess,
  getNotificationsError,
}

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default(HomeStatus.initial) HomeStatus status,
    @Default('') String errorMessage,
    EventModel? exploreEventModel,
    EventModel? happenNowEventModel,
    EventModel? tagsEventModel,
    EventModel? searchModel,
    Event? event,
    List<NotificationModel>? notifications,
  }) = _HomeState;
}
