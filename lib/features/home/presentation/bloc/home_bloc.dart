import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/home/data/models/notification_model.dart';
import 'package:tribe/features/home/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/home/domain/usecases/geteventwithdates_usecase.dart';
import 'package:tribe/features/home/domain/usecases/geteventwithlimit_usecase.dart';
import 'package:tribe/features/home/domain/usecases/geteventwithsearch_usecase.dart';
import 'package:tribe/features/home/domain/usecases/geteventwithtag_usecase.dart';
import 'package:tribe/features/home/domain/usecases/getnotificationcount_usecase.dart';
import 'package:tribe/features/home/domain/usecases/getnotifications_usecase.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

@lazySingleton
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required this.getEventWithLimitUsecase,
    required this.getEventWithDatesUsecase,
    required this.getEventWithTagUsecase,
    required this.getEventWithSearchUsecase,
    required this.getEventByIdUsecase,
    required this.getNotificationsUsecase,
    required this.getNotificationCountUsecase,
  }) : super(const HomeState()) {
    on<GetEventWithLimitEvent>(getEventWithLimit);
    on<GetEventWithDatesEvent>(getEventWithDates);
    on<GetEventWithTagEvent>(getEventWithTag);
    on<GetEventWithSearchEvent>(getEventWithSearch);
    on<GetEventByIdEvent>(getEventById);
    on<GetNotificationsEvent>(getNotifications);
    on<GetMoreNotificationsEvent>(getMoreNotifications);
    on<GetNotificationCountEvent>(getNotificationCount);
  }

  final GetEventWithLimitUsecase getEventWithLimitUsecase;
  final GetEventWithDatesUsecase getEventWithDatesUsecase;
  final GetEventWithTagUsecase getEventWithTagUsecase;
  final GetEventWithSearchUsecase getEventWithSearchUsecase;
  final GetEventByIdUsecase getEventByIdUsecase;
  final GetNotificationsUsecase getNotificationsUsecase;
  final GetNotificationCountUsecase getNotificationCountUsecase;

  int notificationPage = 1;
  NotificationData? notificationData = const NotificationData();

  // This method is called when the GetEventWithLimitEvent is dispatched
  FutureOr<void> getEventWithLimit(GetEventWithLimitEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getEventWithLimitLoading));
    final result = await getEventWithLimitUsecase(
      GetEventWithLimitParams(
        page: event.page,
        limit: event.limit,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeStatus.getEventWithLimitError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (exploreEventModel) =>
          emit(state.copyWith(status: HomeStatus.getEventWithLimitSuccess, exploreEventModel: exploreEventModel)),
    );
  }

  // This method is called when the GetEventWithDatesEvent is dispatched
  FutureOr<void> getEventWithDates(GetEventWithDatesEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getEventWithDatesLoading));
    final result = await getEventWithDatesUsecase(
      GetEventWithDatesParams(
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeStatus.getEventWithDatesError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (happenNowEventModel) =>
          emit(state.copyWith(status: HomeStatus.getEventWithDatesSuccess, happenNowEventModel: happenNowEventModel)),
    );
  }

  FutureOr<void> getEventWithTag(GetEventWithTagEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getEventWithTagLoading));
    final result = await getEventWithTagUsecase(
      GetEventWithTagParams(
        tag: event.tag,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeStatus.getEventWithTagError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (tagsEventModel) =>
          emit(state.copyWith(status: HomeStatus.getEventWithTagSuccess, tagsEventModel: tagsEventModel)),
    );
  }

  FutureOr<void> getEventWithSearch(GetEventWithSearchEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getEventWithSearchLoading));
    final result = await getEventWithSearchUsecase(
      GetEventWithSearchParams(
        search: event.search,
        page: event.page,
        limit: event.limit,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeStatus.getEventWithSearchError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (searchModel) => emit(state.copyWith(status: HomeStatus.getEventWithSearchSuccess, searchModel: searchModel)),
    );
  }

  FutureOr<void> getEventById(GetEventByIdEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getEventByIdLoading));
    final result = await getEventByIdUsecase(
      GetEventByIdParams(
        id: event.id,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeStatus.getEventByIdError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (event) => emit(state.copyWith(status: HomeStatus.getEventByIdSuccess, event: event)),
    );
  }

  FutureOr<void> getNotifications(GetNotificationsEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getNotificationsLoading));
    notificationPage = event.page;
    notificationData = const NotificationData();
    final result = await getNotificationsUsecase(GetNotificationsParams(page: event.page));
    result.fold(
        (failure) => emit(state.copyWith(
              status: HomeStatus.getNotificationsError,
              errorMessage: ConvertFailureToString()(failure),
            )), (notifications) {
      notificationData = notifications;
      emit(state.copyWith(status: HomeStatus.getNotificationsSuccess, notifications: notifications));
    });
  }

  FutureOr<void> getMoreNotifications(GetMoreNotificationsEvent event, Emitter<HomeState> emit) async {
    if (notificationData?.pagination?.page == notificationData?.pagination?.totalPages) {
      return;
    }
    emit(state.copyWith(status: HomeStatus.getMoreNotificationsLoading));
    notificationPage += 1;
    final result = await getNotificationsUsecase(GetNotificationsParams(page: notificationPage));
    result.fold(
        (failure) => emit(state.copyWith(
              status: HomeStatus.getNotificationsError,
              errorMessage: ConvertFailureToString()(failure),
            )), (notifications) {
      final currentData = notificationData?.notifications ?? [];
      final newData = notifications.notifications ?? [];
      final combinedNotifications = notifications.copyWith(
        notifications: [...currentData, ...newData],
      );
      notificationData = combinedNotifications;
      emit(state.copyWith(status: HomeStatus.getNotificationsSuccess, notifications: combinedNotifications));
    });
  }

  FutureOr<void> getNotificationCount(GetNotificationCountEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.getNotificationCountLoading));
    final result = await getNotificationCountUsecase(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: HomeStatus.getNotificationCountError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (count) => emit(state.copyWith(status: HomeStatus.getNotificationCountSuccess, notificationCount: count)),
    );
  }
}
