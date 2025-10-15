part of 'deleteeventimage_cubit.dart';

@freezed
class DeleteeventimageState with _$DeleteeventimageState {
  const factory DeleteeventimageState.initial() = _Initial;
  const factory DeleteeventimageState.loading() = _Loading;
  const factory DeleteeventimageState.success() = _Success;
  const factory DeleteeventimageState.error(String message) = _Error;
}
