import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/helpers/bloc_transformers.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/usecases/custom_location_usecase.dart';

part 'location_bloc.freezed.dart';
part 'location_bloc_event.dart';
part 'location_bloc_state.dart';

@injectable
class LocationBloc extends Bloc<LocationBlocEvent, LocationBlocState> {
  LocationBloc({required CustomLocationSearchUsecase customSearchUsecase})
    : _customSearchUsecase = customSearchUsecase,
      super(const _NoLocationsYet()) {
    on<_LocationQueryChanged>((e, emit) async {
      emit(const LocationBlocState.inProgress());
      final results = await _customSearchUsecase(
        CustomLocationSearchParams(query: e.query),
      );

      return results.fold(
        (failure) => emit(const LocationBlocState.radarLocationLoadFailure()),
        (locations) => emit(LocationBlocState.locationLoadSuccess(locations)),
      );
    }, transformer: debounce(const Duration(milliseconds: 500)));
  }
  final CustomLocationSearchUsecase _customSearchUsecase;
}
