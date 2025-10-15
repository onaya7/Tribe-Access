part of 'location_bloc.dart';

@freezed
sealed class LocationBlocEvent with _$LocationBlocEvent {
  const factory LocationBlocEvent.locationQueryChanged(String query) =
      _LocationQueryChanged;
}
