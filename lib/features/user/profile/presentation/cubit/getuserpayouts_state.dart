part of 'getuserpayouts_cubit.dart';

@freezed
class GetuserpayoutsState with _$GetuserpayoutsState {
  const factory GetuserpayoutsState.initial() = _Initial;
  const factory GetuserpayoutsState.loading() = _Loading;
  const factory GetuserpayoutsState.loaded(List<Payoutmodel> payouts) = _Loaded;
  const factory GetuserpayoutsState.error(String message) = _Error;
}
