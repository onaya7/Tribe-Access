part of 'getyourevent_cubit.dart';

@freezed
class GetyoureventState with _$GetyoureventState {
  const factory GetyoureventState.initial() = _Initial;
  const factory GetyoureventState.loading() = _Loading;
  const factory GetyoureventState.success(HYourEventModel data) = _Success;
  const factory GetyoureventState.error(String message) = _Error;
  const factory GetyoureventState.loadingMore() = _LoadingMore;
}
