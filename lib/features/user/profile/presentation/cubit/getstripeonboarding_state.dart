part of 'getstripeonboarding_cubit.dart';

@freezed
class GetstripeonboardingState with _$GetstripeonboardingState {
  const factory GetstripeonboardingState.initial() = _Initial;
  const factory GetstripeonboardingState.loading() = _Loading;
  const factory GetstripeonboardingState.loaded({bool? data}) = _Loaded;
  const factory GetstripeonboardingState.error(String message) = _Error;
}
