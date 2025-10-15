import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/location/domain/usecases/get_current_location_usecase.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/user/radar/domain/usecases/geteventwithcoordinate_usecase.dart';
import 'package:tribe/features/user/radar/domain/usecases/getradareventsbyfilter_usecase.dart';

part 'radar_bloc.freezed.dart';
part 'radar_event.dart';
part 'radar_state.dart';

@lazySingleton
class RadarBloc extends Bloc<RadarEvent, RadarState> {
  RadarBloc({
    required GetEventWithCoordinateUsecase getEventWithCoordinateUsecase,
    required GetEventByIdUsecase getEventByIdUsecase,
    required GetRadarEventsByFilterUsecase getRadarEventsByFilterUsecase,
    required GetCurrentLocationUsecase getCurrentLocationUsecase,
  }) : _getRadarEventsByFilterUsecase = getRadarEventsByFilterUsecase,
       _getEventByIdUsecase = getEventByIdUsecase,
       _getEventWithCoordinateUsecase = getEventWithCoordinateUsecase,
       _getCurrentLocationUsecase = getCurrentLocationUsecase,
       super(const RadarState.dataLoaded()) {
    on<GetEventWithCoordinateEvent>(_getEventWithCoordinate);
    on<GetEventByIdEvent>(_getEventById);
    on<GetEventsByFilterEvent>(_getEventsByFilter);
    on<GetEventsWithCurrentLocationEvent>(_getEventsWithCurrentLocation);
  }

  final GetEventWithCoordinateUsecase _getEventWithCoordinateUsecase;
  final GetEventByIdUsecase _getEventByIdUsecase;
  final GetRadarEventsByFilterUsecase _getRadarEventsByFilterUsecase;
  final GetCurrentLocationUsecase _getCurrentLocationUsecase;

  // This method is called when the GetEventWithCoordinateEvent is dispatched
  FutureOr<void> _getEventWithCoordinate(
    GetEventWithCoordinateEvent event,
    Emitter<RadarState> emit,
  ) async {
    emit(state.copyWith(status: RadarStatus.getEventWithCoordinatesLoading));
    final result = await _getEventWithCoordinateUsecase(
      GetEventWithCoordinateParams(
        longitude: event.longitude,
        latitude: event.latitude,
        radius: event.radius,
      ),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: RadarStatus.getEventWithCoordinatesError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (coordinateEventModel) => emit(
        state.copyWith(
          status: RadarStatus.getEventWithCoordinatesSuccess,
          coordinateEventModel: coordinateEventModel,
        ),
      ),
    );
  }

  // This method is called when the GetEventByIdEvent is dispatched
  FutureOr<void> _getEventById(
    GetEventByIdEvent event,
    Emitter<RadarState> emit,
  ) async {
    emit(state.copyWith(status: RadarStatus.getEventByIdLoading));
    final result = await _getEventByIdUsecase(GetEventByIdParams(id: event.id));
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: RadarStatus.getEventByIdError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (event) => emit(
        RadarState.dataLoaded(
          coordinateEventModel: state.coordinateEventModel,
          status: RadarStatus.getEventByIdSuccess,
          event: event,
        ),
      ),
    );
  }

  FutureOr<void> _getEventsByFilter(
    GetEventsByFilterEvent event,
    Emitter<RadarState> emit,
  ) async {
    emit(state.copyWith(status: RadarStatus.getEventsByFilterLoading));
    final result = await _getRadarEventsByFilterUsecase(
      GetRadarEventsByFilterParams(
        startDate: event.startDate,
        endDate: event.endDate,
        location: event.location,
        priceRangeMin: event.priceRangeMin,
        priceRangeMax: event.priceRangeMax,
        searchRadiusKm: event.searchRadiusKm,
      ),
    );
    return result.fold(
      (failure) => emit(
        state.copyWith(
          status: RadarStatus.getEventsByFilterError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (successData) => emit(
        RadarState.dataLoaded(
          status: RadarStatus.getEventsByFilterSuccess,
          coordinateEventModel: successData,
        ),
      ),
    );
  }

  // This method gets events using current location
  FutureOr<void> _getEventsWithCurrentLocation(
    GetEventsWithCurrentLocationEvent event,
    Emitter<RadarState> emit,
  ) async {
    emit(
      state.copyWith(status: RadarStatus.getEventsWithCurrentLocationLoading),
    );

    // First get current location
    final locationResult = await _getCurrentLocationUsecase(NoParams());

    await locationResult.fold(
      (failure) async => emit(
        state.copyWith(
          status: RadarStatus.getEventsWithCurrentLocationError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (userLocation) async {
        // Then get events with the current location coordinates
        final eventsResult = await _getEventWithCoordinateUsecase(
          GetEventWithCoordinateParams(
            longitude: userLocation.longitude.toString(),
            latitude: userLocation.latitude.toString(),
            radius: event.radius,
          ),
        );

        eventsResult.fold(
          (failure) => emit(
            state.copyWith(
              status: RadarStatus.getEventsWithCurrentLocationError,
              errorMessage: ConvertFailureToString()(failure),
            ),
          ),
          (coordinateEventModel) => emit(
            state.copyWith(
              status: RadarStatus.getEventsWithCurrentLocationSuccess,
              coordinateEventModel: coordinateEventModel,
            ),
          ),
        );
      },
    );
  }
}
