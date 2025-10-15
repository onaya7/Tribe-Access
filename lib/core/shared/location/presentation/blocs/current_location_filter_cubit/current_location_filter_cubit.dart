import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/location/domain/usecases/get_current_location_usecase.dart';
import 'package:tribe/core/usecase/usecase.dart';

part 'current_location_filter_cubit.freezed.dart';
part 'current_location_filter_state.dart';

@injectable
class CurrentLocationFilterCubit extends Cubit<CurrentLocationFilterState> {
  CurrentLocationFilterCubit(this._getCurrent)
    : super(const CurrentLocationFilterState.initial());
  final GetCurrentLocationUsecase _getCurrent;

  Future<void> loadCurrentLocation() async {
    emit(state.copyWith(isLocating: true));
    final result = await _getCurrent(NoParams());
    result.fold((failure) => emit(state.copyWith(isLocating: false)), (loc) {
      final nearme = FilterLocation(
        name: 'Near Me',
        coordinates: [loc.longitude, loc.latitude],
        type: LocationFilterType.coordinates,
      );
      emit(state.copyWith(selected: nearme, isLocating: false));
    });
  }

  void selectPreset(FilterLocation loc) {
    emit(state.copyWith(selected: loc, isLocating: false));
  }

  void selectCustom(FilterLocation loc) {
    emit(state.copyWith(selected: loc, isLocating: false));
  }
}
