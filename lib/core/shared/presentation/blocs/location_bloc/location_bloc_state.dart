part of 'location_bloc.dart';

@freezed
sealed class LocationBlocState with _$LocationBlocState {
  const factory LocationBlocState.noLocationsYet() = _NoLocationsYet;
  const factory LocationBlocState.inProgress() = _InProgress;
  const factory LocationBlocState.locationLoadSuccess(
    List<UserLocation> locations,
  ) = _LocationLoadSuccess;
  const factory LocationBlocState.radarLocationLoadFailure() =
      _LocationLoadFailure;
  // const factory RadarLocationBlocState.noLocationsYet() = _NoLocationsYet;
}
