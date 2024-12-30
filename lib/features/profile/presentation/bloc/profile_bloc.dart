import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/features/auth/domain/usecases/updateuserphone_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/deletephoto_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/deleteuser_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/getuser_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updatelanguagepreference_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updatenotificationpreference_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updateshareprivatedata_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updateuseremail_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updateuserinterests_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updateuserphoto_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/updateuserprofile_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/verifyuseremail_usecase.dart';
import 'package:tribe/features/profile/domain/usecases/verifyuserphone_usecase.dart';
import 'package:tribe/utils/logger.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

@lazySingleton
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required this.deletePhotoUsecase,
    required this.updateUserPhotoUsecase,
    required this.updateUserUsecase,
    required this.updateUserEmailUsecase,
    required this.verifyUserEmailUsecase,
    required this.updateUserPhoneUsecase,
    required this.verifyUserPhoneUsecase,
    required this.updateUserInterestsUsecase,
    required this.updateNotificationPreferenceUsecase,
    required this.updateLanguagePreferenceUsecase,
    required this.updateSharePrivateDataUsecase,
    required this.getUserUsecase,
    required this.deleteUserUsecase,
    required this.localDataStorage,
  }) : super(const ProfileState()) {
    on<DeletePhotoEvent>(deletePhoto);
    on<UpdateUserPhotoEvent>(updateUserPhoto);
    on<UpdateUserEvent>(updateUser);
    on<UpdateUserEmailEvent>(updateUserEmail);
    on<VerifyUserEmailEvent>(verifyUserEmail);
    on<UpdateUserPhoneEvent>(updateUserPhone);
    on<VerifyUserPhoneEvent>(verifyUserPhone);
    on<UpdateUserInterestsEvent>(updateUserInterests);
    on<UpdateNotificationPreferenceEvent>(updateNotificationPreference);
    on<UpdateLanguagePreferenceEvent>(updateLanguagePreference);
    on<UpdateSharePrivateDataEvent>(updateSharePrivateData);
    on<GetUserEvent>(getUser);
    on<DeleteUserEvent>(deleteUser);
    on<SaveUserEvent>(saveUser);
    on<SaveEmailPhoneEvent>(saveEmailPhone);
    on<SetLocaleEvent>(setLocale);
  }

  final DeletePhotoUsecase deletePhotoUsecase;
  final UpdateUserPhotoUsecase updateUserPhotoUsecase;
  final UpdateUserProfileUsecase updateUserUsecase;
  final UpdateUserEmailUsecase updateUserEmailUsecase;
  final VerifyUserEmailUsecase verifyUserEmailUsecase;
  final UpdateUserPhoneUsecase updateUserPhoneUsecase;
  final VerifyUserPhoneUsecase verifyUserPhoneUsecase;
  final UpdateUserInterestsUsecase updateUserInterestsUsecase;
  final UpdateNotificationPreferenceUsecase updateNotificationPreferenceUsecase;
  final UpdateLanguagePreferenceUsecase updateLanguagePreferenceUsecase;
  final UpdateSharePrivateDataUsecase updateSharePrivateDataUsecase;
  final GetUserUsecase getUserUsecase;
  final DeleteUserUsecase deleteUserUsecase;
  final LocalDataStorage localDataStorage;

  // This method is called when the DeletePhotoEvent is dispatched
  FutureOr<void> deletePhoto(DeletePhotoEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.deletePhotoLoading));
    final result = await deletePhotoUsecase(NoParams());
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.deletePhotoError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.deletePhotoSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateUserPhotoEvent is dispatched
  FutureOr<void> updateUserPhoto(UpdateUserPhotoEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserPhotoLoading));
    final result = await updateUserPhotoUsecase(UpdateUserPhotoParams(
      photoUrl: event.photoUrl,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserPhotoError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserPhotoSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateUserEvent is dispatched
  FutureOr<void> updateUser(UpdateUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserLoading));
    final result = await updateUserUsecase(UpdateUserProfileParams(
      name: event.name,
      dateOfBirth: event.dateOfBirth,
      bio: event.bio,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateUserEmailEvent is dispatched
  FutureOr<void> updateUserEmail(UpdateUserEmailEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserEmailLoading));
    final result = await updateUserEmailUsecase(UpdateUserEmailParams(
      email: event.email,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserEmailError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserEmailSuccess,
        ));
      },
    );
  }

  // This method is called when the VerifyUserEmailEvent is dispatched
  FutureOr<void> verifyUserEmail(VerifyUserEmailEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.verifyUserEmailLoading));
    final result = await verifyUserEmailUsecase(VerifyUserEmailParams(
      token: event.token,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.verifyUserEmailError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.verifyUserEmailSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateUserPhoneEvent is dispatched
  FutureOr<void> updateUserPhone(UpdateUserPhoneEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserPhoneLoading));
    final result = await updateUserPhoneUsecase(UpdateUserPhoneParams(
      phone: event.phone,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserPhoneError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserPhoneSuccess,
        ));
      },
    );
  }

  // This method is called when the VerifyUserPhoneEvent is dispatched
  FutureOr<void> verifyUserPhone(VerifyUserPhoneEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.verifyUserPhoneLoading));
    final result = await verifyUserPhoneUsecase(VerifyUserPhoneParams(
      token: event.token,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.verifyUserPhoneError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.verifyUserPhoneSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateUserInterestsEvent is dispatched
  FutureOr<void> updateUserInterests(UpdateUserInterestsEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserInterestsLoading));
    final result = await updateUserInterestsUsecase(UpdateUserInterestsParams(
      interests: event.interests,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserInterestsError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateUserInterestsSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateNotificationPreferenceEvent is dispatched
  FutureOr<void> updateNotificationPreference(
      UpdateNotificationPreferenceEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateNotificationPreferenceLoading));
    final result = await updateNotificationPreferenceUsecase(UpdateNotificationPreferenceParams(
      preferenceName: event.preferenceName,
      value: event.value,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateNotificationPreferenceError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateNotificationPreferenceSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateLanguagePreferenceEvent is dispatched
  FutureOr<void> updateLanguagePreference(UpdateLanguagePreferenceEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateLanguagePreferenceLoading));
    final result = await updateLanguagePreferenceUsecase(UpdateLanguagePreferenceParams(
      languagePreference: event.languagePreference,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateLanguagePreferenceError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateLanguagePreferenceSuccess,
        ));
      },
    );
  }

  // This method is called when the UpdateSharePrivateDataEvent is dispatched
  FutureOr<void> updateSharePrivateData(UpdateSharePrivateDataEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateSharePrivateDataLoading));
    final result = await updateSharePrivateDataUsecase(UpdateSharePrivateDataParams(
      sharePrivateData: event.sharePrivateData,
    ));
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.updateSharePrivateDataError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.updateSharePrivateDataSuccess,
        ));
      },
    );
  }

  // This method is called when the GetUserEvent is dispatched
  FutureOr<void> getUser(GetUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.getUserLoading));
    final result = await getUserUsecase(NoParams());
    final updatedUser = await localDataStorage.getUserDetails();
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.getUserError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (user) {
        emit(state.copyWith(
          status: ProfileStatus.getUserSuccess,
          user: updatedUser,
        ));
      },
    );
  }

  // This method is called when the DeleteUserEvent is dispatched
  FutureOr<void> deleteUser(DeleteUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.deleteUserLoading));
    final result = await deleteUserUsecase(NoParams());
    await localDataStorage.clear();
    result.fold(
      (failure) {
        emit(state.copyWith(
          status: ProfileStatus.deleteUserError,
          errorMessage: ConvertFailureToString()(failure),
        ));
      },
      (success) {
        emit(state.copyWith(
          status: ProfileStatus.deleteUserSuccess,
        ));
      },
    );
  }

  // This method is called when the SaveUserEvent is dispatched
  FutureOr<void> saveUser(SaveUserEvent event, Emitter<ProfileState> emit) async {
    final user = await localDataStorage.getUserDetails();
    emit(state.copyWith(
      status: ProfileStatus.saveUser,
      user: user,
    ));
  }

  // This method is called when the SaveEmailPhoneEvent is dispatched
  FutureOr<void> saveEmailPhone(SaveEmailPhoneEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(
      status: ProfileStatus.saveEmailPhone,
      email: event.email ?? '',
      phone: event.phone ?? '',
    ));
  }

  // This method is called when the SetLocaleEvent is dispatched
  FutureOr<void> setLocale(SetLocaleEvent event, Emitter<ProfileState> emit) {
    Locale? locale;
    if (state.user.useSystemlanguage == false) {
      logger.d('Language: ${state.user.languagePreference}');
      locale = Locale(state.user.languagePreference!);
    } else {
      locale = null;
    }
    emit(state.copyWith(
      status: ProfileStatus.setLocaleSuccess,
      locale: locale,
    ));
  }
}
