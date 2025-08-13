import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/domain/usecases/appleauth_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/googleauth_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/logout_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/register_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/updateuser_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/updateuserphone_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/verifyemail_usecase.dart';
import 'package:tribe/features/auth/domain/usecases/verifyphone_usecase.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';

// Mock classes
class MockRegisterUsecase extends Mock implements RegisterUsecase {}

class MockVerifyemailUsecase extends Mock implements VerifyemailUsecase {}

class MockUpdateUserPhoneUsecase extends Mock implements UpdateUserPhoneUsecase {}

class MockVerifyphoneUsecase extends Mock implements VerifyphoneUsecase {}

class MockUpdateUserUsecase extends Mock implements UpdateUserUsecase {}

class MockGoogleAuthUsecase extends Mock implements GoogleAuthUsecase {}

class MockAppleAuthUsecase extends Mock implements AppleAuthUsecase {}

class MockLogoutUsecase extends Mock implements LogoutUsecase {}

void main() {
  late AuthBloc authBloc;
  late MockRegisterUsecase mockRegisterUsecase;
  late MockVerifyemailUsecase mockVerifyEmailUsecase;
  late MockUpdateUserPhoneUsecase mockUpdateUserPhoneUsecase;
  late MockVerifyphoneUsecase mockVerifyPhoneUsecase;
  late MockUpdateUserUsecase mockUpdateUserUsecase;
  late MockGoogleAuthUsecase mockGoogleAuthUsecase;
  late MockLogoutUsecase mockLogoutUsecase;
  late MockAppleAuthUsecase mockAppleAuthUsecase;

  setUp(() {
    // Initializing the mock use cases
    mockRegisterUsecase = MockRegisterUsecase();
    mockVerifyEmailUsecase = MockVerifyemailUsecase();
    mockUpdateUserPhoneUsecase = MockUpdateUserPhoneUsecase();
    mockVerifyPhoneUsecase = MockVerifyphoneUsecase();
    mockUpdateUserUsecase = MockUpdateUserUsecase();
    mockGoogleAuthUsecase = MockGoogleAuthUsecase();
    mockAppleAuthUsecase = MockAppleAuthUsecase();
    mockLogoutUsecase = MockLogoutUsecase();

    // Initialize the Bloc with mocked use cases
    authBloc = AuthBloc(
      registerUsecase: mockRegisterUsecase,
      verifyemailUsecase: mockVerifyEmailUsecase,
      updateUserPhoneUsecase: mockUpdateUserPhoneUsecase,
      verifyphoneUsecase: mockVerifyPhoneUsecase,
      updateUserUsecase: mockUpdateUserUsecase,
      googleAuthUsecase: mockGoogleAuthUsecase,
      appleAuthUsecase: mockAppleAuthUsecase,
      logoutUsecase: mockLogoutUsecase,
    );
  });

  tearDown(() {
    authBloc.close();
  });

  group('AuthBloc full tests', () {
    test('initial state is correct', () {
      expect(authBloc.state.status, AuthStatus.initial);
    });

    test('emit [registerLoading, registerSuccess] when RegisterEvent is added', () async {
      // Arrange: Return a successful registration response
      when(() => mockRegisterUsecase(const RegisterParams(email: 'test@example.com')))
          .thenAnswer((_) async => const Right(true));

      // Act: Add the RegisterEvent to the BLoC
      authBloc.add(const RegisterEvent(email: 'test@example.com'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.registerLoading),
          const AuthState(status: AuthStatus.registerSuccess),
        ]),
      );
    });

    test('emit [registerError] when RegisterEvent fails', () async {
      // Arrange: Simulate a failed registration (e.g., server error)
      when(() => mockRegisterUsecase(const RegisterParams(email: 'test@example.com')))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the RegisterEvent to the BLoC
      authBloc.add(const RegisterEvent(email: 'test@example.com'));

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.registerLoading),
          const AuthState(status: AuthStatus.registerError, errorMessage: 'Server Failure'),
        ]),
      );
    });

    test('emit [verifyEmailLoading, verifyEmailSuccess] when VerifyEmailEvent is added', () async {
      // Arrange: Mock the VerifyEmailUsecase to return a successful response
      const authModel = AuthModel();
      when(() => mockVerifyEmailUsecase(const VerifyEmailParams(token: 'token')))
          .thenAnswer((_) async => const Right(authModel));

      // Act: Add the VerifyEmailEvent to the BLoC
      authBloc.add(const VerifyEmailEvent(token: 'token'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.verifyEmailLoading),
          const AuthState(status: AuthStatus.verifyEmailSuccess, authModel: authModel),
        ]),
      );
    });

    test('emit [verifyEmailError] when VerifyEmailEvent fails', () async {
      // Arrange: Simulate a failed email verification (e.g., invalid token)
      when(() => mockVerifyEmailUsecase(const VerifyEmailParams(token: 'token')))
          .thenAnswer((_) async => const Left(Failure.serverError('Invalid Token')));

      // Act: Add the VerifyEmailEvent to the BLoC
      authBloc.add(const VerifyEmailEvent(token: 'token'));

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.verifyEmailLoading),
          const AuthState(status: AuthStatus.verifyEmailError, errorMessage: 'Invalid Token'),
        ]),
      );
    });

    test('emit [updateUserPhoneLoading, updateUserPhoneSuccess] when UpdateUserPhoneEvent is added', () async {
      // Arrange: Mock the UpdateUserPhoneUsecase to return a successful response
      when(() => mockUpdateUserPhoneUsecase(const UpdateUserPhoneParams(phone: '1234567890')))
          .thenAnswer((_) async => const Right(true));

      // Act: Add the UpdateUserPhoneEvent to the BLoC
      authBloc.add(const UpdateUserPhoneEvent(phone: '1234567890'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.updateUserPhoneLoading),
          const AuthState(status: AuthStatus.updateUserPhoneSuccess),
        ]),
      );
    });

    test('emit [updateUserPhoneError] when UpdateUserPhoneEvent fails', () async {
      // Arrange: Simulate a failed phone update (e.g., invalid phone number)
      when(() => mockUpdateUserPhoneUsecase(const UpdateUserPhoneParams(phone: '1234567890')))
          .thenAnswer((_) async => const Left(Failure.serverError('Invalid Phone Number')));

      // Act: Add the UpdateUserPhoneEvent to the BLoC
      authBloc.add(const UpdateUserPhoneEvent(phone: '1234567890'));

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.updateUserPhoneLoading),
          const AuthState(status: AuthStatus.updateUserPhoneError, errorMessage: 'Invalid Phone Number'),
        ]),
      );
    });

    test('emit [verifyPhoneLoading, verifyPhoneSuccess] when VerifyPhoneEvent is added', () async {
      // Arrange: Mock the VerifyPhoneUsecase to return a successful response
      when(() => mockVerifyPhoneUsecase(const VerifyphoneParams(token: 'token')))
          .thenAnswer((_) async => const Right(true));

      // Act: Add the VerifyPhoneEvent to the BLoC
      authBloc.add(const VerifyPhoneEvent(token: 'token'));

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.verifyPhoneLoading),
          const AuthState(status: AuthStatus.verifyPhoneSuccess),
        ]),
      );
    });

    test('emit [verifyPhoneError] when VerifyPhoneEvent fails', () async {
      // Arrange: Simulate a failed phone verification (e.g., invalid token)
      when(() => mockVerifyPhoneUsecase(const VerifyphoneParams(token: 'token')))
          .thenAnswer((_) async => const Left(Failure.serverError('Invalid Token')));

      // Act: Add the VerifyPhoneEvent to the BLoC
      authBloc.add(const VerifyPhoneEvent(token: 'token'));

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.verifyPhoneLoading),
          const AuthState(status: AuthStatus.verifyPhoneError, errorMessage: 'Invalid Token'),
        ]),
      );
    });

    test('emit [updateUserLoading, updateUserSuccess] when UpdateUserEvent is added', () async {
      // Arrange: Mock the UpdateUserUsecase to return a successful response
      when(() => mockUpdateUserUsecase(const UpdateUserParams(
            name: 'John Doe',
            dateOfBirth: '01-01-2000',
            bio: 'Hello, World!',
            interests: ['Coding', 'Testing'],
          ),),).thenAnswer((_) async => const Right(true));

      // Act: Add the UpdateUserEvent to the BLoC
      authBloc.add(const UpdateUserEvent(
        name: 'John Doe',
        dateOfBirth: '01-01-2000',
        bio: 'Hello, World!',
        interests: ['Coding', 'Testing'],
      ),);

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.updateUserLoading),
          const AuthState(status: AuthStatus.updateUserSuccess),
        ]),
      );
    });

    test('emit [updateUserError] when UpdateUserEvent fails', () async {
      // Arrange: Simulate a failed user update (e.g., invalid data)
      when(() => mockUpdateUserUsecase(const UpdateUserParams(
            name: 'John Doe',
            dateOfBirth: '01-01-2000',
            bio: 'Hello, World!',
            interests: ['Coding', 'Testing'],
          ),),).thenAnswer((_) async => const Left(Failure.serverError('Invalid Data')));

      // Act: Add the UpdateUserEvent to the BLoC
      authBloc.add(const UpdateUserEvent(
        name: 'John Doe',
        dateOfBirth: '01-01-2000',
        bio: 'Hello, World!',
        interests: ['Coding', 'Testing'],
      ),);

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.updateUserLoading),
          const AuthState(status: AuthStatus.updateUserError, errorMessage: 'Invalid Data'),
        ]),
      );
    });

    test('emit [googleAuthLoading, googleAuthSuccess] when GoogleAuthEvent is added', () async {
      // Arrange: Mock the GoogleAuthUsecase to return a successful response
      const authModel = AuthModel();
      when(() => mockGoogleAuthUsecase(NoParams())).thenAnswer((_) async => const Right(authModel));

      // Act: Add the GoogleAuthEvent to the BLoC
      authBloc.add(const GoogleAuthEvent());

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.googleAuthLoading),
          const AuthState(status: AuthStatus.googleAuthSuccess, authModel: authModel),
        ]),
      );
    });

    test('emit [googleAuthError] when GoogleAuthEvent fails', () async {
      // Arrange: Simulate a failed Google authentication (e.g., user not found)
      when(() => mockGoogleAuthUsecase(NoParams()))
          .thenAnswer((_) async => const Left(Failure.serverError('User Not Found')));

      // Act: Add the GoogleAuthEvent to the BLoC
      authBloc.add(const GoogleAuthEvent());

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.googleAuthLoading),
          const AuthState(status: AuthStatus.googleAuthError, errorMessage: 'User Not Found'),
        ]),
      );
    });

    test('emit [appleAuthLoading, appleAuthSuccess] when AppleAuthEvent is added', () async {
      // Arrange: Mock the AppleAuthUsecase to return a successful response
      const authModel = AuthModel();
      when(() => mockAppleAuthUsecase(NoParams())).thenAnswer((_) async => const Right(authModel));

      // Act: Add the AppleAuthEvent to the BLoC
      authBloc.add(const AppleAuthEvent());

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.appleAuthLoading),
          const AuthState(status: AuthStatus.appleAuthSuccess, authModel: authModel),
        ]),
      );
    });

    test('emit [appleAuthError] when AppleAuthEvent fails', () async {
      // Arrange: Simulate a failed Apple authentication (e.g., user not found)
      when(() => mockAppleAuthUsecase(NoParams()))
          .thenAnswer((_) async => const Left(Failure.serverError('User Not Found')));

      // Act: Add the AppleAuthEvent to the BLoC
      authBloc.add(const AppleAuthEvent());

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.appleAuthLoading),
          const AuthState(status: AuthStatus.appleAuthError, errorMessage: 'User Not Found'),
        ]),
      );
    });

    test('emit [logoutLoading, logoutSuccess] when LogoutEvent is added', () async {
      // Arrange: Mock the LogoutUsecase to return a successful response
      when(() => mockLogoutUsecase(NoParams())).thenAnswer((_) async => const Right(true));

      // Act: Add the LogoutEvent to the BLoC
      authBloc.add(const LogoutEvent());

      // Assert: Expect the correct sequence of states
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.logoutLoading),
          const AuthState(status: AuthStatus.logoutSuccess),
        ]),
      );
    });

    test('emit [logoutError] when LogoutEvent fails', () async {
      // Arrange: Simulate a failed logout (e.g., server error)
      when(() => mockLogoutUsecase(NoParams()))
          .thenAnswer((_) async => const Left(Failure.serverError('Server Failure')));

      // Act: Add the LogoutEvent to the BLoC
      authBloc.add(const LogoutEvent());

      // Assert: Expect the error state after loading state
      await expectLater(
        authBloc.stream,
        emitsInOrder([
          const AuthState(status: AuthStatus.logoutLoading),
          const AuthState(status: AuthStatus.logoutError, errorMessage: 'Server Failure'),
        ]),
      );
    });
  });
}
