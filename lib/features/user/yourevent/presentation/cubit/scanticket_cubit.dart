import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/user/yourevent/data/models/scanticket_model.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/scanticket_usecase.dart';

part 'scanticket_cubit.freezed.dart';
part 'scanticket_state.dart';

@lazySingleton
class ScanticketCubit extends Cubit<ScanticketState> {
  ScanticketCubit({required ScanTicketUsecase scanTicketUsecase})
    : _scanTicketUsecase = scanTicketUsecase,
      super(const ScanticketState.initial());

  final ScanTicketUsecase _scanTicketUsecase;

  Future<void> scanTicket({required String id}) async {
    emit(const ScanticketState.loading());
    final result = await _scanTicketUsecase(ScanTicketParams(id: id));
    result.fold(
      (failure) => emit(ScanticketState.failure(message: ConvertFailureToString()(failure))),
      (ticket) => emit(ScanticketState.success(ticket: ticket)),
    );
  }
}
