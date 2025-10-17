part of 'disconnectfromstripe_cubit.dart';

@freezed
class DisconnectfromstripeState with _$DisconnectfromstripeState {
  const factory DisconnectfromstripeState.initial() = _Initial;
  const factory DisconnectfromstripeState.loading() = _Loading;
  const factory DisconnectfromstripeState.loaded({bool? data}) = _Loaded;
  const factory DisconnectfromstripeState.error(String message) = _Error;
}
