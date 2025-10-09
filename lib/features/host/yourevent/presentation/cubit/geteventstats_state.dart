part of 'geteventstats_cubit.dart';

@freezed
class GeteventstatsState with _$GeteventstatsState {
  const factory GeteventstatsState.initial() = _Initial;
  const factory GeteventstatsState.loading() = _Loading;
  const factory GeteventstatsState.success(EventStatModel data) = _Success;
  const factory GeteventstatsState.error(String message) = _Error;
}
