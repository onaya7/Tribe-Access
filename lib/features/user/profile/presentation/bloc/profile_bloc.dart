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
import 'package:tribe/features/user/profile/domain/usecases/deletephoto_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/deleteuser_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/getuser_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updatelanguagepreference_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updatenotificationpreference_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updateshareprivatedata_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updateuseremail_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updateuserinterests_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updateuserphoto_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/updateuserprofile_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/verifyuseremail_usecase.dart';
import 'package:tribe/features/user/profile/domain/usecases/verifyuserphone_usecase.dart';
import 'package:tribe/utils/logger.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

@lazySingleton
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required DeletePhotoUsecase deletePhotoUsecase,
    required UpdateUserPhotoUsecase updateUserPhotoUsecase,
    required UpdateUserProfileUsecase updateUserUsecase,
    required UpdateUserEmailUsecase updateUserEmailUsecase,
    required VerifyUserEmailUsecase verifyUserEmailUsecase,
    required UpdateUserPhoneUsecase updateUserPhoneUsecase,
    required VerifyUserPhoneUsecase verifyUserPhoneUsecase,
    required UpdateUserInterestsUsecase updateUserInterestsUsecase,
    required UpdateNotificationPreferenceUsecase updateNotificationPreferenceUsecase,
    required UpdateLanguagePreferenceUsecase updateLanguagePreferenceUsecase,
    required UpdateSharePrivateDataUsecase updateSharePrivateDataUsecase,
    required GetUserUsecase getUserUsecase,
    required DeleteUserUsecase deleteUserUsecase,
    required LocalDataStorage localDataStorage,
  }) : _localDataStorage = localDataStorage,
       _deleteUserUsecase = deleteUserUsecase,
       _getUserUsecase = getUserUsecase,
       _updateSharePrivateDataUsecase = updateSharePrivateDataUsecase,
       _updateLanguagePreferenceUsecase = updateLanguagePreferenceUsecase,
       _updateNotificationPreferenceUsecase = updateNotificationPreferenceUsecase,
       _updateUserInterestsUsecase = updateUserInterestsUsecase,
       _verifyUserPhoneUsecase = verifyUserPhoneUsecase,
       _updateUserPhoneUsecase = updateUserPhoneUsecase,
       _verifyUserEmailUsecase = verifyUserEmailUsecase,
       _updateUserEmailUsecase = updateUserEmailUsecase,
       _updateUserUsecase = updateUserUsecase,
       _updateUserPhotoUsecase = updateUserPhotoUsecase,
       _deletePhotoUsecase = deletePhotoUsecase,
       super(const ProfileState()) {
    on<DeletePhotoEvent>(_deletePhoto);
    on<UpdateUserPhotoEvent>(_updateUserPhoto);
    on<UpdateUserEvent>(_updateUser);
    on<UpdateUserEmailEvent>(_updateUserEmail);
    on<VerifyUserEmailEvent>(_verifyUserEmail);
    on<UpdateUserPhoneEvent>(_updateUserPhone);
    on<VerifyUserPhoneEvent>(_verifyUserPhone);
    on<UpdateUserInterestsEvent>(_updateUserInterests);
    on<UpdateNotificationPreferenceEvent>(_updateNotificationPreference);
    on<UpdateLanguagePreferenceEvent>(_updateLanguagePreference);
    on<UpdateSharePrivateDataEvent>(_updateSharePrivateData);
    on<GetUserEvent>(_getUser);
    on<DeleteUserEvent>(_deleteUser);
    on<SaveUserEvent>(_saveUser);
    on<SaveEmailPhoneEvent>(_saveEmailPhone);
    on<SetLocaleEvent>(_setLocale);
  }

  final DeletePhotoUsecase _deletePhotoUsecase;

  final UpdateUserPhotoUsecase _updateUserPhotoUsecase;

  final UpdateUserProfileUsecase _updateUserUsecase;

  final UpdateUserEmailUsecase _updateUserEmailUsecase;

  final VerifyUserEmailUsecase _verifyUserEmailUsecase;

  final UpdateUserPhoneUsecase _updateUserPhoneUsecase;

  final VerifyUserPhoneUsecase _verifyUserPhoneUsecase;

  final UpdateUserInterestsUsecase _updateUserInterestsUsecase;

  final UpdateNotificationPreferenceUsecase _updateNotificationPreferenceUsecase;

  final UpdateLanguagePreferenceUsecase _updateLanguagePreferenceUsecase;

  final UpdateSharePrivateDataUsecase _updateSharePrivateDataUsecase;

  final GetUserUsecase _getUserUsecase;

  final DeleteUserUsecase _deleteUserUsecase;

  final LocalDataStorage _localDataStorage;

  // This method is called when the DeletePhotoEvent is dispatched
  FutureOr<void> _deletePhoto(DeletePhotoEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.deletePhotoLoading));
    final result = await _deletePhotoUsecase(NoParams());
    result.fold(
      (failure) {
        emit(state.copyWith(status: ProfileStatus.deletePhotoError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.deletePhotoSuccess));
      },
    );
  }

  // This method is called when the UpdateUserPhotoEvent is dispatched
  FutureOr<void> _updateUserPhoto(UpdateUserPhotoEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserPhotoLoading));
    final result = await _updateUserPhotoUsecase(UpdateUserPhotoParams(photoUrl: event.photoUrl));
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: ProfileStatus.updateUserPhotoError, errorMessage: ConvertFailureToString()(failure)),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateUserPhotoSuccess));
      },
    );
  }

  // This method is called when the UpdateUserEvent is dispatched
  FutureOr<void> _updateUser(UpdateUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserLoading));
    final result = await _updateUserUsecase(
      UpdateUserProfileParams(name: event.name, dateOfBirth: event.dateOfBirth, bio: event.bio),
    );
    result.fold(
      (failure) {
        emit(state.copyWith(status: ProfileStatus.updateUserError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateUserSuccess));
      },
    );
  }

  // This method is called when the UpdateUserEmailEvent is dispatched
  FutureOr<void> _updateUserEmail(UpdateUserEmailEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserEmailLoading));
    final result = await _updateUserEmailUsecase(UpdateUserEmailParams(email: event.email));
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: ProfileStatus.updateUserEmailError, errorMessage: ConvertFailureToString()(failure)),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateUserEmailSuccess));
      },
    );
  }

  // This method is called when the VerifyUserEmailEvent is dispatched
  FutureOr<void> _verifyUserEmail(VerifyUserEmailEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.verifyUserEmailLoading));
    final result = await _verifyUserEmailUsecase(VerifyUserEmailParams(token: event.token));
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: ProfileStatus.verifyUserEmailError, errorMessage: ConvertFailureToString()(failure)),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.verifyUserEmailSuccess));
      },
    );
  }

  // This method is called when the UpdateUserPhoneEvent is dispatched
  FutureOr<void> _updateUserPhone(UpdateUserPhoneEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserPhoneLoading));
    final result = await _updateUserPhoneUsecase(UpdateUserPhoneParams(phone: event.phone));
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: ProfileStatus.updateUserPhoneError, errorMessage: ConvertFailureToString()(failure)),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateUserPhoneSuccess));
      },
    );
  }

  // This method is called when the VerifyUserPhoneEvent is dispatched
  FutureOr<void> _verifyUserPhone(VerifyUserPhoneEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.verifyUserPhoneLoading));
    final result = await _verifyUserPhoneUsecase(VerifyUserPhoneParams(token: event.token));
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: ProfileStatus.verifyUserPhoneError, errorMessage: ConvertFailureToString()(failure)),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.verifyUserPhoneSuccess));
      },
    );
  }

  // This method is called when the UpdateUserInterestsEvent is dispatched
  FutureOr<void> _updateUserInterests(UpdateUserInterestsEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateUserInterestsLoading));
    final result = await _updateUserInterestsUsecase(UpdateUserInterestsParams(interests: event.interests));
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ProfileStatus.updateUserInterestsError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateUserInterestsSuccess));
      },
    );
  }

  // This method is called when the UpdateNotificationPreferenceEvent is dispatched
  FutureOr<void> _updateNotificationPreference(
    UpdateNotificationPreferenceEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(status: ProfileStatus.updateNotificationPreferenceLoading));
    final result = await _updateNotificationPreferenceUsecase(
      UpdateNotificationPreferenceParams(preferenceName: event.preferenceName, value: event.value),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ProfileStatus.updateNotificationPreferenceError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateNotificationPreferenceSuccess));
      },
    );
  }

  // This method is called when the UpdateLanguagePreferenceEvent is dispatched
  FutureOr<void> _updateLanguagePreference(UpdateLanguagePreferenceEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateLanguagePreferenceLoading));
    final result = await _updateLanguagePreferenceUsecase(
      UpdateLanguagePreferenceParams(languagePreference: event.languagePreference),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ProfileStatus.updateLanguagePreferenceError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateLanguagePreferenceSuccess));
      },
    );
  }

  // This method is called when the UpdateSharePrivateDataEvent is dispatched
  FutureOr<void> _updateSharePrivateData(UpdateSharePrivateDataEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.updateSharePrivateDataLoading));
    final result = await _updateSharePrivateDataUsecase(
      UpdateSharePrivateDataParams(sharePrivateData: event.sharePrivateData),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: ProfileStatus.updateSharePrivateDataError,
            errorMessage: ConvertFailureToString()(failure),
          ),
        );
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.updateSharePrivateDataSuccess));
      },
    );
  }

  // This method is called when the GetUserEvent is dispatched
  FutureOr<void> _getUser(GetUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.getUserLoading));
    final result = await _getUserUsecase(NoParams());
    final updatedUser = await _localDataStorage.getUserDetails();
    result.fold(
      (failure) {
        emit(state.copyWith(status: ProfileStatus.getUserError, errorMessage: ConvertFailureToString()(failure)));
      },
      (user) {
        emit(state.copyWith(status: ProfileStatus.getUserSuccess, user: updatedUser));
      },
    );
  }

  // This method is called when the DeleteUserEvent is dispatched
  FutureOr<void> _deleteUser(DeleteUserEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.deleteUserLoading));
    final result = await _deleteUserUsecase(NoParams());
    await _localDataStorage.clear();
    result.fold(
      (failure) {
        emit(state.copyWith(status: ProfileStatus.deleteUserError, errorMessage: ConvertFailureToString()(failure)));
      },
      (success) {
        emit(state.copyWith(status: ProfileStatus.deleteUserSuccess));
      },
    );
  }

  // This method is called when the SaveUserEvent is dispatched
  FutureOr<void> _saveUser(SaveUserEvent event, Emitter<ProfileState> emit) async {
    final user = await _localDataStorage.getUserDetails();
    emit(state.copyWith(status: ProfileStatus.saveUser, user: user));
  }

  // This method is called when the SaveEmailPhoneEvent is dispatched
  FutureOr<void> _saveEmailPhone(SaveEmailPhoneEvent event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.saveEmailPhone, email: event.email ?? '', phone: event.phone ?? ''));
  }

  // This method is called when the SetLocaleEvent is dispatched
  FutureOr<void> _setLocale(SetLocaleEvent event, Emitter<ProfileState> emit) {
    Locale? locale;
    if (state.user.useSystemlanguage == false) {
      logger.d('Language: ${state.user.languagePreference}');
      locale = Locale(state.user.languagePreference!);
    } else {
      locale = null;
    }
    emit(state.copyWith(status: ProfileStatus.setLocaleSuccess, locale: locale));
  }
}
