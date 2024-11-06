import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/features/auth/domain/usecases/googleauth_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/register_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/updateuser_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/updateuserphone_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/verifyemail_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/verifyphone_usecase.dart';
import 'package:tribe/utils/logger.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

@lazySingleton
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this.registerUsecase,
    required this.verifyemailUsecase,
    required this.updateUserPhoneUsecase,
    required this.verifyphoneUsecase,
    required this.updateUserUsecase,
    required this.googleAuthUsecase,
    required this.googleSignIn,
  }) : super(const AuthState()) {
    on<RegisterEvent>(registerEvent);
    on<VerifyEmailEvent>(verifyEmailEvent);
    on<UpdateUserPhoneEvent>(updateUserPhoneEvent);
    on<VerifyPhoneEvent>(verifyphoneEvent);
    on<UpdateUserEvent>(updateUserEvent);
    on<SaveUserEvent>(saveUserEvent);
    on<GoogleAuthEvent>(googleAuthEvent);
  }
  final RegisterUsecase registerUsecase;
  final VerifyemailUsecase verifyemailUsecase;
  final UpdateUserPhoneUsecase updateUserPhoneUsecase;
  final VerifyphoneUsecase verifyphoneUsecase;
  final UpdateUserUsecase updateUserUsecase;
  final GoogleAuthUsecase googleAuthUsecase;
  final GoogleSignIn googleSignIn;

  // This method is called when the RegisterEvent is dispatched
  FutureOr<void> registerEvent(
    RegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.registerLoading));
    final result = await registerUsecase(
      RegisterParams(
        email: event.email,
      ),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AuthStatus.registerError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.registerSuccess));
      },
    );
  }

  // This method is called when the VerifyEmailEvent is dispatched
  FutureOr<void> verifyEmailEvent(
    VerifyEmailEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.verifyEmailLoading));
    final result = await verifyemailUsecase(
      VerifyEmailParams(
        token: event.token,
      ),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AuthStatus.verifyEmailError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (authModel) {
        emit(state.copyWith(
            status: AuthStatus.verifyEmailSuccess, authModel: authModel));
      },
    );
  }

  // This method is called when the UpdateUserPhoneEvent is dispatched
  FutureOr<void> updateUserPhoneEvent(
    UpdateUserPhoneEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.updateUserPhoneLoading));
    final result = await updateUserPhoneUsecase(
      UpdateUserPhoneParams(
        phone: event.phone,
      ),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AuthStatus.updateUserPhoneError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.updateUserPhoneSuccess));
      },
    );
  }

  // This method is called when the VerifyPhoneEvent is dispatched
  FutureOr<void> verifyphoneEvent(
    VerifyPhoneEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.verifyPhoneLoading));
    final result = await verifyphoneUsecase(
      VerifyphoneParams(
        token: event.token,
      ),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AuthStatus.verifyPhoneError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.verifyPhoneSuccess));
      },
    );
  }

  // This method is called when the UpdateUserEvent is dispatched
  FutureOr<void> updateUserEvent(
    UpdateUserEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.updateUserLoading));
    final result = await updateUserUsecase(
      UpdateUserParams(
        name: event.name,
        dateOfBirth: event.dateOfBirth,
        bio: event.bio,
        interests: event.interests,
      ),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: AuthStatus.updateUserError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: AuthStatus.updateUserSuccess));
      },
    );
  }

// This method is called when the SaveUserEvent is dispatched
  FutureOr<void> saveUserEvent(SaveUserEvent event, Emitter<AuthState> emit) {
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
  FutureOr<void> googleAuthEvent(
      GoogleAuthEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.googleAuthLoading));

    try {
      final user = await googleSignIn.signIn();
      if (user == null) {
        throw Exception('Google sign-in aborted');
      }

      final googleAuth = await user.authentication;
      logger.i(googleAuth.idToken);

      final result = await googleAuthUsecase(
        GoogleAuthParams(
          email: user.email,
          googleId: user.id,
          name: user.displayName ?? '',
          picture: user.photoUrl ?? '',
        ),
      );

      result.fold(
        (failure) {
          emit(
            state.copyWith(
              status: AuthStatus.googleAuthError,
              errorMessage: ConvertFailureToString()(failure),
            ),
          );
        },
        (authModel) {
          emit(state.copyWith(
            status: AuthStatus.googleAuthSuccess,
            authModel: authModel,
          ));
        },
      );
    } catch (e) {
      logger.e(e);
      emit(
        state.copyWith(
          status: AuthStatus.googleAuthError,
          errorMessage: 'Google Auth Error',
        ),
      );
    }
  }
}
