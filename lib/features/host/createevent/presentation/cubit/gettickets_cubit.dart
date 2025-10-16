import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/user/yourevent/domain/usecases/getusertickets_usecase.dart';

part 'gettickets_cubit.freezed.dart';
part 'gettickets_state.dart';

@lazySingleton
class GetticketsCubit extends Cubit<GetticketsState> {
  GetticketsCubit(this._getUserTicketsUsecase) : super(const GetticketsState.initial());

  final GetUserTicketsUsecase _getUserTicketsUsecase;

  Future<void> getUserTickets() async {
    emit(const GetticketsState.loading());
    final result = await _getUserTicketsUsecase(NoParams());
    result.fold((failure) {
      final currentData = state.maybeWhen(orElse: () => <PaidTicket>[], success: (data) => data);
      emit(GetticketsState.error(ConvertFailureToString()(failure), currentData));
    }, (data) => emit(GetticketsState.success(data)));
  }
}
