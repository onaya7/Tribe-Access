part of 'uploadeventimage_cubit.dart';

@freezed
class UploadeventimageState with _$UploadeventimageState {
  const factory UploadeventimageState.initial() = _Initial;
  const factory UploadeventimageState.loading() = _Loading;
  const factory UploadeventimageState.success(List<String> data) = _Success;
  const factory UploadeventimageState.error(String message, List<String> data) = _Error;
}
