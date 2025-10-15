import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/shared/location/data/models/places_model.dart';
import 'package:tribe/core/shared/location/domain/usecases/getplaces_usecase.dart';

part 'getplaces_cubit.freezed.dart';
part 'getplaces_state.dart';

@lazySingleton
class GetplacesCubit extends Cubit<GetplacesState> {
  GetplacesCubit({required GetPlacesUsecase getPlacesUsecase})
    : _getPlacesUsecase = getPlacesUsecase,
      super(const GetplacesState.initial());

  final GetPlacesUsecase _getPlacesUsecase;
  Timer? _debounceTimer;

  static const Duration _debounceDuration = Duration(milliseconds: 500);

  Future<void> getPlaces(String query) async {
    _debounceTimer?.cancel();
    if (query.trim().isEmpty) {
      emit(const GetplacesState.initial());
      return;
    }

    _debounceTimer = Timer(_debounceDuration, () async {
      emit(const GetplacesState.loading());
      final result = await _getPlacesUsecase(GetPlacesParams(query: query));
      result.fold(
        (failure) => emit(GetplacesState.error(failure.toString())),
        (places) => emit(GetplacesState.success(places)),
      );
    });
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
