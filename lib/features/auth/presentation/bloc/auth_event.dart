part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.register({
    required String email,
  }) = RegisterEvent;

  const factory AuthEvent.verifyEmail({
    required String token,
  }) = VerifyEmailEvent;

  const factory AuthEvent.updateUserPhone({
    required String phone,
  }) = UpdateUserPhoneEvent;

  const factory AuthEvent.verifyPhone({
    required String token,
  }) = VerifyPhoneEvent;

  const factory AuthEvent.updateUser({
    required String name,
    required String dateOfBirth,
    required String bio,
    required List<String> interests,
  }) = UpdateUserEvent;

  const factory AuthEvent.saveUser({
    required String name,
    required String dateOfBirth,
    required String bio,
  }) = SaveUserEvent;

  const factory AuthEvent.googleAuth() = GoogleAuthEvent;
  const factory AuthEvent.appleAuth() = AppleAuthEvent;
  const factory AuthEvent.logout() = LogoutEvent;
}
