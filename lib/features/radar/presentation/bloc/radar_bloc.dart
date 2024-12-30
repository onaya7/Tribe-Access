import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/radar/domain/usecases/geteventbyid_usecase.dart';
import 'package:tribe/features/radar/domain/usecases/geteventwithcoordinate_usecase.dart';

part 'radar_bloc.freezed.dart';
part 'radar_event.dart';
part 'radar_state.dart';

@lazySingleton
class RadarBloc extends Bloc<RadarEvent, RadarState> {
  RadarBloc({
    required this.getEventWithCoordinateUsecase,
    required this.getEventByIdUsecase,
  }) : super(const RadarState()) {
    on<GetEventWithCoordinateEvent>(getEventWithCoordinate);
    on<GetEventByIdEvent>(getEventById);
  }

  final GetEventWithCoordinateUsecase getEventWithCoordinateUsecase;
  final GetEventByIdUsecase getEventByIdUsecase;

  // This method is called when the GetEventWithCoordinateEvent is dispatched
  FutureOr<void> getEventWithCoordinate(GetEventWithCoordinateEvent event, Emitter<RadarState> emit) async {
    emit(state.copyWith(status: RadarStatus.getEventWithCoordinatesLoading));
    final result = await getEventWithCoordinateUsecase(
      GetEventWithCoordinateParams(
        longitude: event.longitude,
        latitude: event.latitude,
        radius: event.radius,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: RadarStatus.getEventWithCoordinatesError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (coordinateEventModel) => emit(state.copyWith(
          status: RadarStatus.getEventWithCoordinatesSuccess, coordinateEventModel: coordinateEventModel)),
    );
  }

  // This method is called when the GetEventByIdEvent is dispatched
  FutureOr<void> getEventById(GetEventByIdEvent event, Emitter<RadarState> emit) async {
    emit(state.copyWith(status: RadarStatus.getEventByIdLoading));
    final result = await getEventByIdUsecase(
      GetEventByIdParams(
        id: event.id,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: RadarStatus.getEventByIdError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (event) => emit(state.copyWith(status: RadarStatus.getEventByIdSuccess, event: event)),
    );
  }
}
