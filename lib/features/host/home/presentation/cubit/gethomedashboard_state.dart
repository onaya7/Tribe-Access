part of 'gethomedashboard_cubit.dart';

@freezed
class GethomedashboardState with _$GethomedashboardState {
  const factory GethomedashboardState.initial() = _Initial;
  const factory GethomedashboardState.loading() = _Loading;
  const factory GethomedashboardState.success(HostDashboardModel data) = _Success;
  const factory GethomedashboardState.error(String message) = _Error;
}
