import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/data/models/notification_model.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventsbyfilter_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithdates_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithlimit_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithsearch_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventwithtag_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/getnotificationcount_usecase.dart';
import 'package:tribe/features/user/home/domain/usecases/getnotifications_usecase.dart';

part 'home_bloc.freezed.dart';
part 'home_event.dart';
part 'home_state.dart';

@lazySingleton
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc({
    required GetEventWithLimitUsecase getEventWithLimitUsecase,
    required GetEventWithDatesUsecase getEventWithDatesUsecase,
    required GetEventWithTagUsecase getEventWithTagUsecase,
    required GetEventWithSearchUsecase getEventWithSearchUsecase,
    required GetEventByIdUsecase getEventByIdUsecase,
    required GetEventsByFilterUsecase getEventsByFilterUsecase,
    required GetNotificationsUsecase getNotificationsUsecase,
    required GetNotificationCountUsecase getNotificationCountUsecase,
  }) : _getNotificationCountUsecase = getNotificationCountUsecase,
       _getNotificationsUsecase = getNotificationsUsecase,
       _getEventByIdUsecase = getEventByIdUsecase,
       _getEventWithSearchUsecase = getEventWithSearchUsecase,
       _getEventWithTagUsecase = getEventWithTagUsecase,
       _getEventsByFilterUsecase = getEventsByFilterUsecase,
       _getEventWithDatesUsecase = getEventWithDatesUsecase,
       _getEventWithLimitUsecase = getEventWithLimitUsecase,
       super(const HomeState()) {
    on<GetEventWithLimitEvent>(_getEventWithLimit);
    on<GetEventWithDatesEvent>(_getEventWithDates);
    on<GetEventWithTagEvent>(_getEventWithTag);
    on<GetEventWithSearchEvent>(_getEventWithSearch);
    on<GetEventByIdEvent>(_getEventById);
    on<GetNotificationsEvent>(_getNotifications);
    on<GetMoreNotificationsEvent>(_getMoreNotifications);
    on<GetNotificationCountEvent>(_getNotificationCount);
    on<GetEventsByFilterEvent>(_getEventsByFilter);
  }

  final GetEventWithLimitUsecase _getEventWithLimitUsecase;

  final GetEventWithDatesUsecase _getEventWithDatesUsecase;

  final GetEventWithTagUsecase _getEventWithTagUsecase;

  final GetEventWithSearchUsecase _getEventWithSearchUsecase;

  final GetEventByIdUsecase _getEventByIdUsecase;

  final GetEventsByFilterUsecase _getEventsByFilterUsecase;
  final GetNotificationsUsecase _getNotificationsUsecase;

  final GetNotificationCountUsecase _getNotificationCountUsecase;

  int _notificationPage = 1;
  NotificationData? _notificationData = const NotificationData();

  // This method is called when the GetEventWithLimitEvent is dispatched
  FutureOr<void> _getEventWithLimit(
    GetEventWithLimitEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getEventWithLimitLoading));
    final result = await _getEventWithLimitUsecase(
      GetEventWithLimitParams(page: event.page, limit: event.limit),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithLimitError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (exploreEventModel) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithLimitSuccess,
          exploreEventModel: exploreEventModel,
        ),
      ),
    );
  }

  // This method is called when the GetEventWithDatesEvent is dispatched
  FutureOr<void> _getEventWithDates(
    GetEventWithDatesEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getEventWithDatesLoading));
    final result = await _getEventWithDatesUsecase(
      GetEventWithDatesParams(
        startDate: event.startDate,
        endDate: event.endDate,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithDatesError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (happenNowEventModel) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithDatesSuccess,
          happenNowEventModel: happenNowEventModel,
        ),
      ),
    );
  }

  FutureOr<void> _getEventWithTag(
    GetEventWithTagEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getEventWithTagLoading));
    final result = await _getEventWithTagUsecase(
      GetEventWithTagParams(tag: event.tag),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithTagError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (tagsEventModel) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithTagSuccess,
          tagsEventModel: tagsEventModel,
        ),
      ),
    );
  }

  FutureOr<void> _getEventWithSearch(
    GetEventWithSearchEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getEventWithSearchLoading));
    final result = await _getEventWithSearchUsecase(
      GetEventWithSearchParams(
        search: event.search,
        page: event.page,
        limit: event.limit,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithSearchError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (searchModel) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithSearchSuccess,
          searchModel: searchModel,
        ),
      ),
    );
  }

  FutureOr<void> _getEventById(
    GetEventByIdEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getEventByIdLoading));
    final result = await _getEventByIdUsecase(GetEventByIdParams(id: event.id));
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getEventByIdError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (event) => emit(
        state.copyWith(status: HomeStatus.getEventByIdSuccess, event: event),
      ),
    );
  }

  FutureOr<void> _getNotifications(
    GetNotificationsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getNotificationsLoading));
    _notificationPage = event.page;
    _notificationData = const NotificationData();
    final result = await _getNotificationsUsecase(
      GetNotificationsParams(page: event.page),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getNotificationsError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (notifications) {
        _notificationData = notifications;
        emit(
          state.copyWith(
            status: HomeStatus.getNotificationsSuccess,
            notifications: notifications,
          ),
        );
      },
    );
  }

  FutureOr<void> _getMoreNotifications(
    GetMoreNotificationsEvent event,
    Emitter<HomeState> emit,
  ) async {
    if (_notificationData?.pagination?.page ==
        _notificationData?.pagination?.totalPages) {
      return;
    }
    emit(state.copyWith(status: HomeStatus.getMoreNotificationsLoading));
    _notificationPage += 1;
    final result = await _getNotificationsUsecase(
      GetNotificationsParams(page: _notificationPage),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getNotificationsError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (notifications) {
        final currentData = _notificationData?.notifications ?? [];
        final newData = notifications.notifications ?? [];
        final combinedNotifications = notifications.copyWith(
          notifications: [...currentData, ...newData],
        );
        _notificationData = combinedNotifications;
        emit(
          state.copyWith(
            status: HomeStatus.getNotificationsSuccess,
            notifications: combinedNotifications,
          ),
        );
      },
    );
  }

  FutureOr<void> _getNotificationCount(
    GetNotificationCountEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getNotificationCountLoading));
    final result = await _getNotificationCountUsecase(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getNotificationCountError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (count) => emit(
        state.copyWith(
          status: HomeStatus.getNotificationCountSuccess,
          notificationCount: count,
        ),
      ),
    );
  }

  FutureOr<void> _getEventsByFilter(
    GetEventsByFilterEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(status: HomeStatus.getEventWithLimitLoading));
    final result = await _getEventsByFilterUsecase(
      GetEventsByFilterParams(
        startDate: event.startDate,
        endDate: event.endDate,
        location: event.location,
        priceRangeMin: event.priceRangeMin,
        priceRangeMax: event.priceRangeMax,
        searchRadiusKm: event.searchRadiusKm,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithLimitError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (exploreEventModel) => emit(
        state.copyWith(
          status: HomeStatus.getEventWithLimitSuccess,
          exploreEventModel: exploreEventModel,
        ),
      ),
    );
  }
}
