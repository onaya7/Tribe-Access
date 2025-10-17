part of 'connecttostripe_cubit.dart';

@freezed
class ConnecttostripeState with _$ConnecttostripeState {
  const factory ConnecttostripeState.initial() = _Initial;
  const factory ConnecttostripeState.loading() = _Loading;
  const factory ConnecttostripeState.loaded(String data) = _Loaded;
  const factory ConnecttostripeState.error(String message) = _Error;
}
