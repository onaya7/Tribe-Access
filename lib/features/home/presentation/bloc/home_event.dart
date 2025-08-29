part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.getEventWithLimit({
    required String page,
    required String limit,
  }) = GetEventWithLimitEvent;

  const factory HomeEvent.getEventWithDates({
    required DateTime startDate,
    required DateTime endDate,
  }) = GetEventWithDatesEvent;

  const factory HomeEvent.getEventWithTag({required String tag}) =
      GetEventWithTagEvent;

  const factory HomeEvent.getEventWithSearch({
    required String search,
    required String page,
    required String limit,
  }) = GetEventWithSearchEvent;

  const factory HomeEvent.getEventById({required String id}) =
      GetEventByIdEvent;

  const factory HomeEvent.getEventsByFilter({
    required String startDate,
    required String endDate,
    required FilterLocation location,
    required double priceRangeMax,
    required double searchRadiusKm,
    @Default(0.0) double priceRangeMin,
  }) = GetEventsByFilterEvent;
  const factory HomeEvent.getNotifications({required int page}) =
      GetNotificationsEvent;

  const factory HomeEvent.getMoreNotifications() = GetMoreNotificationsEvent;
  const factory HomeEvent.getNotificationCount() = GetNotificationCountEvent;
}
