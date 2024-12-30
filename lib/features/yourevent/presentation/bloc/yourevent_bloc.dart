import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/yourevent/domain/usecases/getuserevent_usecase.dart';

part 'yourevent_bloc.freezed.dart';
part 'yourevent_event.dart';
part 'yourevent_state.dart';

@lazySingleton
class YoureventBloc extends Bloc<YourEvent, YourEventState> {
  YoureventBloc({
    required this.getUserEventUsecase,
  }) : super(const YourEventState()) {
    on<GetUserEvent>(getUserEvent);
  }

  final GetUserEventUsecase getUserEventUsecase;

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
}
