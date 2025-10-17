import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/createevent/data/models/cticket_request_model.dart';
import 'package:tribe/features/host/createevent/domain/usecases/createticket_usecase.dart';

part 'createticket_cubit.freezed.dart';
part 'createticket_state.dart';

@lazySingleton
class CreateticketCubit extends Cubit<CreateticketState> {
  CreateticketCubit(this._createTicketUsecase) : super(const CreateticketState.initial());

  final CreateTicketUsecase _createTicketUsecase;

  Future<void> createTicket(CTicketRequestModel params) async {
    emit(const CreateticketState.loading());
    final result = await _createTicketUsecase(CreateTicketParams(body: params));
    result.fold(
      (failure) => emit(CreateticketState.error(ConvertFailureToString()(failure))),
      (success) => emit(const CreateticketState.loaded()),
    );
  }
}
