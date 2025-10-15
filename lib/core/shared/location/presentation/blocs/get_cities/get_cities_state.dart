part of 'get_cities_cubit.dart';

@freezed
class GetCitiesState with _$GetCitiesState {
  const factory GetCitiesState.empty() = _Empty;
  const factory GetCitiesState.searching() = _Searching;
  const factory GetCitiesState.found({required List<UserLocation> cities}) =
      _Found;
  const factory GetCitiesState.failedSearch({
    required String errorDescription,
  }) = _FailedSearch;
}
