part of 'createevent_cubit.dart';

@freezed
class CreateeventState with _$CreateeventState {
  const factory CreateeventState.initial() = _Initial;
  const factory CreateeventState.loading() = _Loading;
  const factory CreateeventState.success(EventResponseModel data) = _Success;
  const factory CreateeventState.error(String message) = _Error;
}
