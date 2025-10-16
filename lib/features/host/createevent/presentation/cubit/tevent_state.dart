part of 'tevent_cubit.dart';

@freezed
class TeventState with _$TeventState {
  const factory TeventState.initial() = _Initial;
  const factory TeventState.updateState({EventstateModel? data}) = _UpdateState;
}
