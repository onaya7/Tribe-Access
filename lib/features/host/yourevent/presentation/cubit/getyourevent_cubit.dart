import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/yourevent/data/models/hyourevent_model.dart';
import 'package:tribe/features/host/yourevent/domain/usecases/getyourevent_usecase.dart';

part 'getyourevent_cubit.freezed.dart';
part 'getyourevent_state.dart';

@lazySingleton
class GetyoureventCubit extends Cubit<GetyoureventState> {
  GetyoureventCubit({required GetYourEventUsecase getYourEventUsecase})
    : _getYourEventUsecase = getYourEventUsecase,
      super(const GetyoureventState.initial());

  final GetYourEventUsecase _getYourEventUsecase;
  final int _limit = 10;
  final String _status = 'published';
  int _cachedPage = 1;
  HYourEventModel? _cachedData;

  Future<void> fetchYourEvents() async {
    emit(const GetyoureventState.loading());
    final result = await _getYourEventUsecase(GetYourEventParams(page: 1, limit: _limit, status: _status));
    result.fold((failure) => emit(GetyoureventState.error(ConvertFailureToString()(failure))), (data) {
      _cachedData = data;
      emit(GetyoureventState.success(data));
    });
  }

  Future<void> fetchMoreEvents() async {
    if (_cachedData?.metadata?.currentPage == _cachedData?.metadata?.totalPages) {
      return;
    }
    emit(const GetyoureventState.loadingMore());
    final nextpage = _cachedPage += 1;
    final result = await _getYourEventUsecase(GetYourEventParams(page: nextpage, limit: _limit, status: _status));
    result.fold((failure) => emit(GetyoureventState.error(ConvertFailureToString()(failure))), (data) {
      final currentEvent = _cachedData?.events ?? [];
      final newEvent = data.events ?? [];
      final combinedEvents = [...currentEvent, ...newEvent];
      final updatedData = data.copyWith(events: combinedEvents);
      _cachedData = updatedData;
      emit(GetyoureventState.success(updatedData));
    });
  }
}
