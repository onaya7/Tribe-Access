part of 'current_location_filter_cubit.dart';

@freezed
class CurrentLocationFilterState with _$CurrentLocationFilterState {
  const factory CurrentLocationFilterState.initial({
    @Default(FilterLocation(name: 'Vancouver', type: LocationFilterType.string))
    FilterLocation selected,
    @Default(false) bool isLocating,
  }) = _Initial;

  const factory CurrentLocationFilterState.loaded({
    required FilterLocation selected,
    required bool isLocating,
  }) = _Loaded;
}
