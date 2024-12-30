part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.deletePhoto() = DeletePhotoEvent;

  const factory ProfileEvent.updateUserPhoto({
    required File photoUrl,
  }) = UpdateUserPhotoEvent;

  const factory ProfileEvent.updateUser({
    required String name,
    required String dateOfBirth,
    required String bio,
  }) = UpdateUserEvent;

  const factory ProfileEvent.updateUserEmail({
    required String email,
  }) = UpdateUserEmailEvent;

  const factory ProfileEvent.verifyUserEmail({
    required String token,
  }) = VerifyUserEmailEvent;

  const factory ProfileEvent.updateUserPhone({
    required String phone,
  }) = UpdateUserPhoneEvent;

  const factory ProfileEvent.verifyUserPhone({
    required String token,
  }) = VerifyUserPhoneEvent;

  const factory ProfileEvent.updateUserInterests({
    required List<String> interests,
  }) = UpdateUserInterestsEvent;

  const factory ProfileEvent.updateNotificationPreference({
    required String preferenceName,
    required bool value,
  }) = UpdateNotificationPreferenceEvent;

  const factory ProfileEvent.updateLanguagePreference({
    required String languagePreference,
  }) = UpdateLanguagePreferenceEvent;

  const factory ProfileEvent.updateSharePrivateData({
    required bool sharePrivateData,
  }) = UpdateSharePrivateDataEvent;

  const factory ProfileEvent.getUser() = GetUserEvent;

  const factory ProfileEvent.deleteUser() = DeleteUserEvent;

  const factory ProfileEvent.saveUser() = SaveUserEvent;

  const factory ProfileEvent.saveEmailPhone({
    String? email,
    String? phone,
  }) = SaveEmailPhoneEvent;

  const factory ProfileEvent.setLocale() = SetLocaleEvent;
}
