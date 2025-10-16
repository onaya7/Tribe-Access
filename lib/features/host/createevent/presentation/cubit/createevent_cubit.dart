import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart' hide Location;
import 'package:tribe/features/host/createevent/domain/usecases/createevent_usecase.dart';

part 'createevent_cubit.freezed.dart';
part 'createevent_state.dart';

@lazySingleton
class CreateeventCubit extends Cubit<CreateeventState> {
  CreateeventCubit(this._createEventUsecase) : super(const CreateeventState.initial());
  final CreateEventUsecase _createEventUsecase;

  Future<void> createEvent(EventRequestModel eventData) async {
    emit(const CreateeventState.loading());
    final result = await _createEventUsecase(CreateEventParams(body: eventData));
    result.fold(
      (failure) => emit(CreateeventState.error(ConvertFailureToString()(failure))),
      (data) => emit(CreateeventState.success(data)),
    );
  }
}
