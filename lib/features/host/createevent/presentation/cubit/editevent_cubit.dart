import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart';
import 'package:tribe/features/host/createevent/domain/usecases/editevent_usecase.dart';

part 'editevent_cubit.freezed.dart';
part 'editevent_state.dart';

@lazySingleton
class EditeventCubit extends Cubit<EditeventState> {
  EditeventCubit(this._editEventUsecase) : super(const EditeventState.initial());
  final EditEventUsecase _editEventUsecase;

  Future<void> editEvent({required String eventId, required EventRequestModel body}) async {
    emit(const EditeventState.loading());
    final result = await _editEventUsecase(EditEventParams(eventId: eventId, body: body));
    result.fold(
      (failure) => emit(EditeventState.error(ConvertFailureToString()(failure))),
      (data) => emit(EditeventState.success(data)),
    );
  }
}
