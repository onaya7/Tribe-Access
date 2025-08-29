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
  getMoreNotificationsLoading,
  getNotificationCountLoading,
  getNotificationCountSuccess,
  getNotificationCountError,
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
    // EventModel? filteredEventsModel,
    Event? event,
    NotificationData? notifications,
    @Default(0) int notificationCount,
  }) = _HomeState;
}
