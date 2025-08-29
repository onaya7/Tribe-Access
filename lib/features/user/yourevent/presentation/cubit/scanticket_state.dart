part of 'scanticket_cubit.dart';

@freezed
class ScanticketState with _$ScanticketState {
  const factory ScanticketState.initial() = _Initial;
  const factory ScanticketState.loading() = _Loading;
  const factory ScanticketState.success({required ScanTicketModel ticket}) = _Success;
  const factory ScanticketState.failure({required String message}) = _Failure;
}
