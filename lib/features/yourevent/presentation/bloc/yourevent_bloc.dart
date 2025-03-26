import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/yourevent/domain/usecases/geteventdetails_usecase.dart';
import 'package:tribe/features/yourevent/domain/usecases/getuserevent_usecase.dart';
import 'package:tribe/features/yourevent/domain/usecases/saveevent_usecase.dart';
import 'package:tribe/features/yourevent/domain/usecases/unsaveevent_usecase.dart';

part 'yourevent_bloc.freezed.dart';
part 'yourevent_event.dart';
part 'yourevent_state.dart';

@lazySingleton
class YoureventBloc extends Bloc<YourEvent, YourEventState> {
  YoureventBloc({
    required this.getUserEventUsecase,
    required this.getEventDetailsUsecase,
    required this.saveEventUsecase,
    required this.unSaveEventUsecase,
  }) : super(const YourEventState()) {
    on<GetUserEvent>(getUserEvent);
    on<GetEventDetails>(getEventDetails);
    on<SaveEvent>(saveEvent);
    on<UnSaveEvent>(unSaveEvent);
  }

  final GetUserEventUsecase getUserEventUsecase;
  final GetEventDetailsUsecase getEventDetailsUsecase;
  final SaveEventUsecase saveEventUsecase;
  final UnSaveEventUsecase unSaveEventUsecase;

  // This method is called when the GetUserEvent is dispatched
  FutureOr<void> getUserEvent(GetUserEvent event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getUserEventLoading));
    final result = await getUserEventUsecase(
      GetUserEventParams(
        status: event.status,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: YourEventStatus.getUserEventError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (userEventModel) =>
          emit(state.copyWith(status: YourEventStatus.getUserEventSuccess, userEventModel: userEventModel)),
    );
  }

  // This method is called when the GetEventDetails is dispatched
  FutureOr<void> getEventDetails(GetEventDetails event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.getEventDetailsLoading));
    final result = await getEventDetailsUsecase(
      GetEventDetailsParams(
        eventId: event.eventId,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: YourEventStatus.getEventDetailsError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (eventModel) => emit(state.copyWith(status: YourEventStatus.getEventDetailsSuccess, eventDetails: eventModel)),
    );
  }

  // This method is called when the SaveEvent is dispatched
  FutureOr<void> saveEvent(SaveEvent event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.saveEventLoading));
    final result = await saveEventUsecase(
      SaveEventParams(
        eventId: event.eventId,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: YourEventStatus.saveEventError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (eventModel) => emit(state.copyWith(status: YourEventStatus.saveEventSuccess)),
    );
  }

  // This method is called when the UnSaveEvent is dispatched
  FutureOr<void> unSaveEvent(UnSaveEvent event, Emitter<YourEventState> emit) async {
    emit(state.copyWith(status: YourEventStatus.unSaveEventLoading));
    final result = await unSaveEventUsecase(
      UnSaveEventParams(
        eventId: event.eventId,
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(
        status: YourEventStatus.unSaveEventError,
        errorMessage: ConvertFailureToString()(failure),
      )),
      (eventModel) => emit(state.copyWith(status: YourEventStatus.unSaveEventSuccess)),
    );
  }
}
