import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/usecase/usecase.dart';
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
import 'package:tribe/features/user/profile/presentation/bloc/profile_bloc.dart';

// Mock classes
class MockDeletePhotoUsecase extends Mock implements DeletePhotoUsecase {}

class MockUpdateUserPhotoUsecase extends Mock implements UpdateUserPhotoUsecase {}

class MockUpdateUserProfileUsecase extends Mock implements UpdateUserProfileUsecase {}

class MockUpdateUserEmailUsecase extends Mock implements UpdateUserEmailUsecase {}

class MockVerifyUserEmailUsecase extends Mock implements VerifyUserEmailUsecase {}

class MockUpdateUserPhoneUsecase extends Mock implements UpdateUserPhoneUsecase {}

class MockVerifyUserPhoneUsecase extends Mock implements VerifyUserPhoneUsecase {}

class MockUpdateUserInterestsUsecase extends Mock implements UpdateUserInterestsUsecase {}

class MockUpdateNotificationPreferenceUsecase extends Mock implements UpdateNotificationPreferenceUsecase {}

class MockUpdateLanguagePreferenceUsecase extends Mock implements UpdateLanguagePreferenceUsecase {}

class MockUpdateSharePrivateDataUsecase extends Mock implements UpdateSharePrivateDataUsecase {}

class MockGetUserUsecase extends Mock implements GetUserUsecase {}

class MockDeleteUserUsecase extends Mock implements DeleteUserUsecase {}

class MockLocalStorage extends Mock implements LocalDataStorage {}

void main() {
  late ProfileBloc profileBloc;
  late MockDeletePhotoUsecase mockDeletePhotoUsecase;
  late MockUpdateUserPhotoUsecase mockUpdateUserPhotoUsecase;
  late MockUpdateUserProfileUsecase mockUpdateUserProfileUsecase;
  late MockUpdateUserEmailUsecase mockUpdateUserEmailUsecase;
  late MockVerifyUserEmailUsecase mockVerifyUserEmailUsecase;
  late MockUpdateUserPhoneUsecase mockUpdateUserPhoneUsecase;
  late MockVerifyUserPhoneUsecase mockVerifyUserPhoneUsecase;
  late MockUpdateUserInterestsUsecase mockUpdateUserInterestsUsecase;
  late MockUpdateNotificationPreferenceUsecase mockUpdateNotificationPreferenceUsecase;
  late MockUpdateLanguagePreferenceUsecase mockUpdateLanguagePreferenceUsecase;
  late MockUpdateSharePrivateDataUsecase mockUpdateSharePrivateDataUsecase;
  late MockGetUserUsecase mockGetUserUsecase;
  late MockDeleteUserUsecase mockDeleteUserUsecase;
  late MockLocalStorage mockLocalStorage;

  setUp(() {
    mockDeletePhotoUsecase = MockDeletePhotoUsecase();
    mockUpdateUserPhotoUsecase = MockUpdateUserPhotoUsecase();
    mockUpdateUserProfileUsecase = MockUpdateUserProfileUsecase();
    mockUpdateUserEmailUsecase = MockUpdateUserEmailUsecase();
    mockVerifyUserEmailUsecase = MockVerifyUserEmailUsecase();
    mockUpdateUserPhoneUsecase = MockUpdateUserPhoneUsecase();
    mockVerifyUserPhoneUsecase = MockVerifyUserPhoneUsecase();
    mockUpdateUserInterestsUsecase = MockUpdateUserInterestsUsecase();
    mockUpdateNotificationPreferenceUsecase = MockUpdateNotificationPreferenceUsecase();
    mockUpdateLanguagePreferenceUsecase = MockUpdateLanguagePreferenceUsecase();
    mockUpdateSharePrivateDataUsecase = MockUpdateSharePrivateDataUsecase();
    mockGetUserUsecase = MockGetUserUsecase();
    mockDeleteUserUsecase = MockDeleteUserUsecase();
    mockLocalStorage = MockLocalStorage();

    profileBloc = ProfileBloc(
        deletePhotoUsecase: mockDeletePhotoUsecase,
        updateUserPhotoUsecase: mockUpdateUserPhotoUsecase,
        updateUserUsecase: mockUpdateUserProfileUsecase,
        updateUserEmailUsecase: mockUpdateUserEmailUsecase,
        verifyUserEmailUsecase: mockVerifyUserEmailUsecase,
        updateUserPhoneUsecase: mockUpdateUserPhoneUsecase,
        verifyUserPhoneUsecase: mockVerifyUserPhoneUsecase,
        updateUserInterestsUsecase: mockUpdateUserInterestsUsecase,
        updateNotificationPreferenceUsecase: mockUpdateNotificationPreferenceUsecase,
        updateLanguagePreferenceUsecase: mockUpdateLanguagePreferenceUsecase,
        updateSharePrivateDataUsecase: mockUpdateSharePrivateDataUsecase,
        getUserUsecase: mockGetUserUsecase,
        deleteUserUsecase: mockDeleteUserUsecase,
        localDataStorage: mockLocalStorage,);
  });

  tearDown(() {
    profileBloc.close();
  });

  group('ProfileBloc full tests', () {
    test('initial state is correct', () {
      expect(profileBloc.state.status, ProfileStatus.initial);
    });

    test('emit [deletePhotoLoading, deletePhotoSuccess] when DeletePhotoEvent is added', () async {
      when(() => mockDeletePhotoUsecase(NoParams())).thenAnswer((_) async => const Right(true));

      profileBloc.add(const DeletePhotoEvent());

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.deletePhotoLoading),
          const ProfileState(status: ProfileStatus.deletePhotoSuccess),
        ]),
      );
    });

    test('emit [deletePhotoError] when DeletePhotoEvent fails', () async {
      when(() => mockDeletePhotoUsecase(NoParams()))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const DeletePhotoEvent());

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.deletePhotoLoading),
          const ProfileState(status: ProfileStatus.deletePhotoError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    // test('emit [updateUserPhotoLoading, updateUserPhotoSuccess] when UpdateUserPhotoEvent is added', () async {
    //   when(() => mockUpdateUserPhotoUsecase(UpdateUserPhotoParams(photoUrl: File(''))))
    //       .thenAnswer((_) async => const Right(true));

    //   profileBloc.add(UpdateUserPhotoEvent(photoUrl: File('')));

    //   await expectLater(
    //     profileBloc.stream,
    //     emitsInOrder([
    //       const ProfileState(status: ProfileStatus.updateUserPhotoLoading),
    //       const ProfileState(status: ProfileStatus.updateUserPhotoSuccess),
    //     ]),
    //   );
    // });

    // test('emit [updateUserPhotoError] when UpdateUserPhotoEvent fails', () async {
    //   when(() => mockUpdateUserPhotoUsecase(UpdateUserPhotoParams(photoUrl: File(''))))
    //       .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

    //   profileBloc.add(UpdateUserPhotoEvent(photoUrl: File('')));

    //   await expectLater(
    //     profileBloc.stream,
    //     emitsInOrder([
    //       const ProfileState(status: ProfileStatus.updateUserPhotoLoading),
    //       const ProfileState(status: ProfileStatus.updateUserPhotoError, errorMessage: 'Server Failure'),
    //     ]),
    //   );
    // });

    test('emit [updateUserLoading, updateUserSuccess] when UpdateUserEvent is added', () async {
      when(() => mockUpdateUserProfileUsecase(
              const UpdateUserProfileParams(name: 'John Doe', dateOfBirth: '01-01-2000', bio: 'Hello, World!'),),)
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateUserEvent(name: 'John Doe', dateOfBirth: '01-01-2000', bio: 'Hello, World!'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserLoading),
          const ProfileState(status: ProfileStatus.updateUserSuccess),
        ]),
      );
    });

    test('emit [updateUserError] when UpdateUserEvent fails', () async {
      when(() => mockUpdateUserProfileUsecase(
              const UpdateUserProfileParams(name: 'John Doe', dateOfBirth: '01-01-2000', bio: 'Hello, World!'),),)
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateUserEvent(name: 'John Doe', dateOfBirth: '01-01-2000', bio: 'Hello, World!'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserLoading),
          const ProfileState(status: ProfileStatus.updateUserError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [updateUserEmailLoading, updateUserEmailSuccess] when UpdateUserEmailEvent is added', () async {
      when(() => mockUpdateUserEmailUsecase(const UpdateUserEmailParams(email: 'test@example.com')))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateUserEmailEvent(email: 'test@example.com'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserEmailLoading),
          const ProfileState(status: ProfileStatus.updateUserEmailSuccess),
        ]),
      );
    });

    test('emit [updateUserEmailError] when UpdateUserEmailEvent fails', () async {
      when(() => mockUpdateUserEmailUsecase(const UpdateUserEmailParams(email: 'test@example.com')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateUserEmailEvent(email: 'test@example.com'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserEmailLoading),
          const ProfileState(status: ProfileStatus.updateUserEmailError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [verifyUserEmailLoading, verifyUserEmailSuccess] when VerifyUserEmailEvent is added', () async {
      when(() => mockVerifyUserEmailUsecase(const VerifyUserEmailParams(token: 'token')))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const VerifyUserEmailEvent(token: 'token'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.verifyUserEmailLoading),
          const ProfileState(status: ProfileStatus.verifyUserEmailSuccess),
        ]),
      );
    });

    test('emit [verifyUserEmailError] when VerifyUserEmailEvent fails', () async {
      when(() => mockVerifyUserEmailUsecase(const VerifyUserEmailParams(token: 'token')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const VerifyUserEmailEvent(token: 'token'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.verifyUserEmailLoading),
          const ProfileState(status: ProfileStatus.verifyUserEmailError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [updateUserPhoneLoading, updateUserPhoneSuccess] when UpdateUserPhoneEvent is added', () async {
      when(() => mockUpdateUserPhoneUsecase(const UpdateUserPhoneParams(phone: '1234567890')))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateUserPhoneEvent(phone: '1234567890'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserPhoneLoading),
          const ProfileState(status: ProfileStatus.updateUserPhoneSuccess),
        ]),
      );
    });

    test('emit [updateUserPhoneError] when UpdateUserPhoneEvent fails', () async {
      when(() => mockUpdateUserPhoneUsecase(const UpdateUserPhoneParams(phone: '1234567890')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateUserPhoneEvent(phone: '1234567890'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserPhoneLoading),
          const ProfileState(status: ProfileStatus.updateUserPhoneError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [verifyUserPhoneLoading, verifyUserPhoneSuccess] when VerifyUserPhoneEvent is added', () async {
      when(() => mockVerifyUserPhoneUsecase(const VerifyUserPhoneParams(token: 'token')))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const VerifyUserPhoneEvent(token: 'token'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.verifyUserPhoneLoading),
          const ProfileState(status: ProfileStatus.verifyUserPhoneSuccess),
        ]),
      );
    });

    test('emit [verifyUserPhoneError] when VerifyUserPhoneEvent fails', () async {
      when(() => mockVerifyUserPhoneUsecase(const VerifyUserPhoneParams(token: 'token')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const VerifyUserPhoneEvent(token: 'token'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.verifyUserPhoneLoading),
          const ProfileState(status: ProfileStatus.verifyUserPhoneError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [updateUserInterestsLoading, updateUserInterestsSuccess] when UpdateUserInterestsEvent is added',
        () async {
      when(() => mockUpdateUserInterestsUsecase(const UpdateUserInterestsParams(interests: ['Coding', 'Testing'])))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateUserInterestsEvent(interests: ['Coding', 'Testing']));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserInterestsLoading),
          const ProfileState(status: ProfileStatus.updateUserInterestsSuccess),
        ]),
      );
    });

    test('emit [updateUserInterestsError] when UpdateUserInterestsEvent fails', () async {
      when(() => mockUpdateUserInterestsUsecase(const UpdateUserInterestsParams(interests: ['Coding', 'Testing'])))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateUserInterestsEvent(interests: ['Coding', 'Testing']));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateUserInterestsLoading),
          const ProfileState(status: ProfileStatus.updateUserInterestsError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test(
        'emit [updateNotificationPreferenceLoading, updateNotificationPreferenceSuccess] when UpdateNotificationPreferenceEvent is added',
        () async {
      when(() => mockUpdateNotificationPreferenceUsecase(
              const UpdateNotificationPreferenceParams(preferenceName: 'email', value: true),),)
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateNotificationPreferenceEvent(preferenceName: 'email', value: true));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateNotificationPreferenceLoading),
          const ProfileState(status: ProfileStatus.updateNotificationPreferenceSuccess),
        ]),
      );
    });

    test('emit [updateNotificationPreferenceError] when UpdateNotificationPreferenceEvent fails', () async {
      when(() => mockUpdateNotificationPreferenceUsecase(
              const UpdateNotificationPreferenceParams(preferenceName: 'email', value: true),),)
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateNotificationPreferenceEvent(preferenceName: 'email', value: true));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateNotificationPreferenceLoading),
          const ProfileState(status: ProfileStatus.updateNotificationPreferenceError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test(
        'emit [updateLanguagePreferenceLoading, updateLanguagePreferenceSuccess] when UpdateLanguagePreferenceEvent is added',
        () async {
      when(() => mockUpdateLanguagePreferenceUsecase(const UpdateLanguagePreferenceParams(languagePreference: 'en')))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateLanguagePreferenceEvent(languagePreference: 'en'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateLanguagePreferenceLoading),
          const ProfileState(status: ProfileStatus.updateLanguagePreferenceSuccess),
        ]),
      );
    });

    test('emit [updateLanguagePreferenceError] when UpdateLanguagePreferenceEvent fails', () async {
      when(() => mockUpdateLanguagePreferenceUsecase(const UpdateLanguagePreferenceParams(languagePreference: 'en')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateLanguagePreferenceEvent(languagePreference: 'en'));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateLanguagePreferenceLoading),
          const ProfileState(status: ProfileStatus.updateLanguagePreferenceError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test(
        'emit [updateSharePrivateDataLoading, updateSharePrivateDataSuccess] when UpdateSharePrivateDataEvent is added',
        () async {
      when(() => mockUpdateSharePrivateDataUsecase(const UpdateSharePrivateDataParams(sharePrivateData: true)))
          .thenAnswer((_) async => const Right(true));

      profileBloc.add(const UpdateSharePrivateDataEvent(sharePrivateData: true));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateSharePrivateDataLoading),
          const ProfileState(status: ProfileStatus.updateSharePrivateDataSuccess),
        ]),
      );
    });

    test('emit [updateSharePrivateDataError] when UpdateSharePrivateDataEvent fails', () async {
      when(() => mockUpdateSharePrivateDataUsecase(const UpdateSharePrivateDataParams(sharePrivateData: true)))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      profileBloc.add(const UpdateSharePrivateDataEvent(sharePrivateData: true));

      await expectLater(
        profileBloc.stream,
        emitsInOrder([
          const ProfileState(status: ProfileStatus.updateSharePrivateDataLoading),
          const ProfileState(status: ProfileStatus.updateSharePrivateDataError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    // test('emit [getUserLoading, getUserSuccess] when GetUserEvent is added', () async {
    //   when(() => mockGetUserUsecase(NoParams())).thenAnswer((_) async => const Right(UserModel()));
    // });
  });
}
