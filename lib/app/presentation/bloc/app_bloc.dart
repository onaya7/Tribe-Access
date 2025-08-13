import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/app/domain/usecases/savedevicedata_usecase.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';

part 'app_bloc.freezed.dart';
part 'app_event.dart';
part 'app_state.dart';

@lazySingleton
class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc({required SaveDeviceUsecase saveDeviceUsecase})
    : _saveDeviceUsecase = saveDeviceUsecase,
      super(const AppState()) {
    on<SaveDeviceDataEvent>(_saveDeviceDataEvent);
  }

  final SaveDeviceUsecase _saveDeviceUsecase;

  // This method is called when the SaveDeviceData is dispatched
  FutureOr<void> _saveDeviceDataEvent(
    SaveDeviceDataEvent event,
    Emitter<AppState> emit,
  ) async {
    emit(state.copyWith(status: AppStatus.saveDeviceDataLoading));
    final result = await _saveDeviceUsecase(NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: AppStatus.saveDeviceDataError,
          errorMessage: ConvertFailureToString()(failure),
        ),
      ),
      (userEventModel) =>
          emit(state.copyWith(status: AppStatus.saveDeviceDataSuccess)),
    );
  }
}
