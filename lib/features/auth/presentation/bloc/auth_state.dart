part of 'auth_bloc.dart';

enum AuthStatus {
  initial,
  registerLoading,
  registerSuccess,
  registerError,
  verifyEmailLoading,
  verifyEmailSuccess,
  verifyEmailError,
  updateUserPhoneLoading,
  updateUserPhoneSuccess,
  updateUserPhoneError,
  verifyPhoneLoading,
  verifyPhoneSuccess,
  verifyPhoneError,
  updateUserLoading,
  updateUserSuccess,
  updateUserError,
  saveUserSuccess,
  googleAuthLoading,
  googleAuthSuccess,
  googleAuthError,
  appleAuthLoading,
  appleAuthSuccess,
  appleAuthError,
  logoutLoading,
  logoutSuccess,
  logoutError,
}

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    @Default('') String name,
    @Default('') String dateOfBirth,
    @Default('') String bio,
    @Default('') String errorMessage,
    AuthModel? authModel,
    UserModel? userModel,
  }) = _AuthState;
}
