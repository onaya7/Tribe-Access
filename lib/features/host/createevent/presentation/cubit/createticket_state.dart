part of 'createticket_cubit.dart';

@freezed
class CreateticketState with _$CreateticketState {
  const factory CreateticketState.initial() = _Initial;
  const factory CreateticketState.loading() = _Loading;
  const factory CreateticketState.loaded() = _Loaded;
  const factory CreateticketState.error(String message) = _Error;
}
