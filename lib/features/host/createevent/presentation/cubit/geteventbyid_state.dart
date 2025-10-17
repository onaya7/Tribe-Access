part of 'geteventbyid_cubit.dart';

@freezed
class GeteventbyidState with _$GeteventbyidState {
  const factory GeteventbyidState.initial() = _Initial;
  const factory GeteventbyidState.loading() = _Loading;
  const factory GeteventbyidState.success(UserEventModel data) = _Success;
  const factory GeteventbyidState.error(String message) = _Error;
}
