part of 'appview_cubit.dart';

@freezed
class AppviewState with _$AppviewState {
  const factory AppviewState.initial() = _Initial;
  const factory AppviewState.setView({
    required AppView type,
  }) = _SetView;
}
