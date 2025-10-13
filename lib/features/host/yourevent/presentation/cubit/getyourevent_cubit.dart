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

  Future<void> fetchYourEvents({required int page, required int limit, required String status}) async {
    emit(const GetyoureventState.loading());
    final result = await _getYourEventUsecase(GetYourEventParams(page: page, limit: limit, status: status));
    result.fold(
      (failure) => emit(GetyoureventState.error(ConvertFailureToString()(failure))),
      (data) => emit(GetyoureventState.success(data)),
    );
  }
}
