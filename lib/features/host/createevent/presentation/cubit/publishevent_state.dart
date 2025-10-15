part of 'publishevent_cubit.dart';

@freezed
class PublisheventState with _$PublisheventState {
  const factory PublisheventState.initial() = _Initial;
  const factory PublisheventState.loading() = _Loading;
  const factory PublisheventState.success() = _Success;
  const factory PublisheventState.error(String message) = _Error;
}
