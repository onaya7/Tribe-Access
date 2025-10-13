import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/home/data/models/eventstats_model.dart';
import 'package:tribe/features/host/yourevent/domain/usecases/geteventstats_usecase.dart';

part 'geteventstats_cubit.freezed.dart';
part 'geteventstats_state.dart';

@lazySingleton
class GeteventstatsCubit extends Cubit<GeteventstatsState> {
  GeteventstatsCubit({required GetEventStatsUsecase getEventStatsUsecase})
    : _getEventStatsUsecase = getEventStatsUsecase,
      super(const GeteventstatsState.initial());
  final GetEventStatsUsecase _getEventStatsUsecase;

  Future<void> fetchEventStats(String eventId) async {
    emit(const GeteventstatsState.loading());
    final result = await _getEventStatsUsecase(GetEventStatsParams(eventId: eventId));
    result.fold(
      (failure) => emit(GeteventstatsState.error(ConvertFailureToString()(failure))),
      (data) => emit(GeteventstatsState.success(data)),
    );
  }
}
