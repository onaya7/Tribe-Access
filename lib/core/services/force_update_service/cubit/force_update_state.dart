part of 'force_update_cubit.dart';

@freezed
class ForceUpdateState with _$ForceUpdateState {
  const factory ForceUpdateState.initial() = InitialForceUpdate;

  const factory ForceUpdateState.recommended() = RecommendedForceUpdate;

  const factory ForceUpdateState.required() = RequiredForceUpdate;
}
