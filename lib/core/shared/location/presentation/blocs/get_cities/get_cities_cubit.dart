import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/usecases/get_cities_for_country_usecase.dart';
import 'package:tribe/core/usecase/usecase.dart';

part 'get_cities_cubit.freezed.dart';
part 'get_cities_state.dart';

@injectable
class GetCitiesCubit extends Cubit<GetCitiesState> {
  GetCitiesCubit({
    required GetCitiesForCountryUsecase getCitiesForCountryUsecase,
  }) : _getCitiesForCountryUsecase = getCitiesForCountryUsecase,
       super(const GetCitiesState.empty());

  final GetCitiesForCountryUsecase _getCitiesForCountryUsecase;

  Future<void> getCities() async {
    emit(const GetCitiesState.searching());
    final result = await _getCitiesForCountryUsecase(NoParams());

    return result.fold(
      (fail) {
        emit(GetCitiesState.failedSearch(errorDescription: fail.toString()));
      },
      (foundCities) {
        emit(GetCitiesState.found(cities: foundCities));
      },
    );
  }
}
