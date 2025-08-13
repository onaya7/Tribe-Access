import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/features/auth/domain/usecases/appleauth_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/googleauth_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/logout_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/register_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/updateuser_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/updateuserphone_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/verifyemail_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/verifyphone_usecase.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

@lazySingleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required RegisterUsecase registerUsecase,
    required VerifyemailUsecase verifyemailUsecase,
    required UpdateUserPhoneUsecase updateUserPhoneUsecase,
    required VerifyphoneUsecase verifyphoneUsecase,
    required UpdateUserUsecase updateUserUsecase,
    required GoogleAuthUsecase googleAuthUsecase,
    required AppleAuthUsecase appleAuthUsecase,
    required LogoutUsecase logoutUsecase,
  }) : _registerUsecase = registerUsecase,
       _verifyemailUsecase = verifyemailUsecase,
       _updateUserPhoneUsecase = updateUserPhoneUsecase,
       _verifyphoneUsecase = verifyphoneUsecase,
       _updateUserUsecase = updateUserUsecase,
       _googleAuthUsecase = googleAuthUsecase,
       _appleAuthUsecase = appleAuthUsecase,
       _logoutUsecase = logoutUsecase,
       super(const AuthState()) {
    on<RegisterEvent>(_registerEvent);
    on<VerifyEmailEvent>(_verifyEmailEvent);
    on<UpdateUserPhoneEvent>(_updateUserPhoneEvent);
    on<VerifyPhoneEvent>(_verifyphoneEvent);
    on<UpdateUserEvent>(_updateUserEvent);
    on<SaveUserEvent>(_saveUserEvent);
    on<GoogleAuthEvent>(_googleAuthEvent);
    on<AppleAuthEvent>(_appleAuthEvent);
    on<LogoutEvent>(_logoutEvent);
  }
  final RegisterUsecase _registerUsecase;

  final VerifyemailUsecase _verifyemailUsecase;

  final UpdateUserPhoneUsecase _updateUserPhoneUsecase;

  final VerifyphoneUsecase _verifyphoneUsecase;

  final UpdateUserUsecase _updateUserUsecase;

  final GoogleAuthUsecase _googleAuthUsecase;

  final AppleAuthUsecase _appleAuthUsecase;

  final LogoutUsecase _logoutUsecase;

  // This method is called when the RegisterEvent is dispatched
  FutureOr<void> _registerEvent(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.registerLoading));
    final result = await _registerUsecase(RegisterParams(email: event.email));
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.registerError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.registerSuccess));
      },
    );
  }

  // This method is called when the VerifyEmailEvent is dispatched
  FutureOr<void> _verifyEmailEvent(VerifyEmailEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.verifyEmailLoading));
    final result = await _verifyemailUsecase(VerifyEmailParams(token: event.token));
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.verifyEmailError, errorMessage: ConvertFailureToString()(failure)));
      },
      (authModel) {
        emit(state.copyWith(status: AuthStatus.verifyEmailSuccess, authModel: authModel));
      },
    );
  }

  // This method is called when the UpdateUserPhoneEvent is dispatched
  FutureOr<void> _updateUserPhoneEvent(UpdateUserPhoneEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.updateUserPhoneLoading));
    final result = await _updateUserPhoneUsecase(UpdateUserPhoneParams(phone: event.phone));
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.updateUserPhoneError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.updateUserPhoneSuccess));
      },
    );
  }

  // This method is called when the VerifyPhoneEvent is dispatched
  FutureOr<void> _verifyphoneEvent(VerifyPhoneEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.verifyPhoneLoading));
    final result = await _verifyphoneUsecase(VerifyphoneParams(token: event.token));
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.verifyPhoneError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.verifyPhoneSuccess));
      },
    );
  }

  // This method is called when the UpdateUserEvent is dispatched
  FutureOr<void> _updateUserEvent(UpdateUserEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.updateUserLoading));
    final result = await _updateUserUsecase(
      UpdateUserParams(name: event.name, dateOfBirth: event.dateOfBirth, bio: event.bio, interests: event.interests),
    );
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.updateUserError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.updateUserSuccess));
      },
    );
  }

  // This method is called when the SaveUserEvent is dispatched
  FutureOr<void> _saveUserEvent(SaveUserEvent event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        name: event.name,
        dateOfBirth: event.dateOfBirth,
        bio: event.bio,
        status: AuthStatus.saveUserSuccess,
      ),
    );
  }

  // This method is called when the GoogleAuthEvent is dispatched
  FutureOr<void> _googleAuthEvent(GoogleAuthEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.googleAuthLoading));

    final result = await _googleAuthUsecase(NoParams());

    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.googleAuthError, errorMessage: ConvertFailureToString()(failure)));
      },
      (authModel) {
        emit(state.copyWith(status: AuthStatus.googleAuthSuccess, authModel: authModel));
      },
    );
  }

  // This method is called when the AppleAuthEvent is dispatched
  FutureOr<void> _appleAuthEvent(AppleAuthEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.appleAuthLoading));

    final result = await _appleAuthUsecase(NoParams());

    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.appleAuthError, errorMessage: ConvertFailureToString()(failure)));
      },
      (authModel) {
        emit(state.copyWith(status: AuthStatus.appleAuthSuccess, authModel: authModel));
      },
    );
  }

  // This method is called when the LogoutEvent is dispatched
  FutureOr<void> _logoutEvent(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.logoutLoading));
    final result = await _logoutUsecase(NoParams());
    result.fold(
      (failure) {
        emit(state.copyWith(status: AuthStatus.logoutError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.logoutSuccess));
      },
    );
  }
}
