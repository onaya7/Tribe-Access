part of 'getplaces_cubit.dart';

@freezed
class GetplacesState with _$GetplacesState {
  const factory GetplacesState.initial() = _Initial;
  const factory GetplacesState.loading() = _Loading;
  const factory GetplacesState.success(List<PlacesModel> places) = _Loaded;
  const factory GetplacesState.error(String message) = _Error;
}
