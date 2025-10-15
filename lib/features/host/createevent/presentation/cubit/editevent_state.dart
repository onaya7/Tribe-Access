part of 'editevent_cubit.dart';

@freezed
class EditeventState with _$EditeventState {
  const factory EditeventState.initial() = _Initial;
  const factory EditeventState.loading() = _Loading;
  const factory EditeventState.success(EventResponseModel data) = _Success;
  const factory EditeventState.error(String message) = _Error;
}
