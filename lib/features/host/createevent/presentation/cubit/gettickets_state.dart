part of 'gettickets_cubit.dart';

@freezed
class GetticketsState with _$GetticketsState {
  const factory GetticketsState.initial() = _Initial;
  const factory GetticketsState.loading() = _Loading;
  const factory GetticketsState.success(List<PaidTicket> data) = _Success;
  const factory GetticketsState.error(String message, List<PaidTicket> data) = _Error;
}
