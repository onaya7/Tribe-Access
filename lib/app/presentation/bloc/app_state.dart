part of 'app_bloc.dart';

enum AppStatus {
  initial,
  saveDeviceDataLoading,
  saveDeviceDataSuccess,
  saveDeviceDataError,
}

@freezed
abstract class AppState with _$AppState {
  const factory AppState({
    @Default(AppStatus.initial) AppStatus status,
    @Default('') String errorMessage,
  }) = _AppState;
}
