part of 'connectexistingstripe_cubit.dart';

@freezed
class ConnectexistingstripeState with _$ConnectexistingstripeState {
  const factory ConnectexistingstripeState.initial() = _Initial;
  const factory ConnectexistingstripeState.loading() = _Loading;
  const factory ConnectexistingstripeState.loaded(String data) = _Loaded;
  const factory ConnectexistingstripeState.error(String message) = _Error;
}
