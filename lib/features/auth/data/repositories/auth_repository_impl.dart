import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({required this.datasource, required this.localDataStorage});
  final AuthRemoteDatasource datasource;

  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, bool>> register({required String email}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.register(email: email);

        return result;
      },
    );
  }

  @override
  Future<Either<Failure, AuthModel>> verifyEmail({required String token}) {
    return EitherSafeRunner()<AuthModel>(
      safeCallback: () async {
        final result = await datasource.verifyEmail(token: token);
        final user = await localDataStorage.getUserDetails();
        final userModel = UserModel(
          id: result.user?.id,
          name: result.user?.name,
          email: result.user?.email,
          googleId: result.user?.googleId,
          picture: result.user?.picture,
          emailVerified: result.user?.emailVerified,
          phoneVerified: result.user?.phoneVerified,
          roles: result.user?.roles,
          mfaEnabled: result.user?.mfaEnabled,
          interests: result.user?.interests,
          phone: result.user?.phone,
          bio: result.user?.bio,
          dateOfBirth: result.user?.dateOfBirth,
          newEventsNearYou: result.userPreference?.notificationPreferences?.newEventsNearYou,
          eventsBasedOnInterest: result.userPreference?.notificationPreferences?.eventsBasedOnInterest,
          reminders: result.userPreference?.notificationPreferences?.reminders,
          offersDiscounts: result.userPreference?.notificationPreferences?.offersDiscounts,
          appUpdates: result.userPreference?.notificationPreferences?.appUpdates,
          userId: result.userPreference?.userId,
          languagePreference: result.userPreference?.languagePreference,
          sharePrivateData: result.userPreference?.sharePrivateData,
          useSystemlanguage: user.useSystemlanguage,
        );
        if ((user.phoneVerified ?? false) && (user.emailVerified ?? false)) {
          await localDataStorage.setIsLoggedIn(value: true);
        } else {
          await localDataStorage.setIsLoggedIn(value: false);
        }
        if ((user.phoneVerified ?? false) && (user.emailVerified ?? false)) {
          await localDataStorage.setIsLoggedIn(value: true);
        } else {
          await localDataStorage.setIsLoggedIn(value: false);
        }
        await localDataStorage.setUserDetails(value: userModel);
        await localDataStorage.setAccessToken(value: result.authToken ?? '');
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateUserPhone({required String phone}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateUserPhone(phone: phone);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> verifyPhone({required String token}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.verifyPhone(token: token);

        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateUser({
    required String name,
    required String dateOfBirth,
    required String bio,
    required List<String> interests,
  }) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateUser(
          name: name,
          dateOfBirth: dateOfBirth,
          bio: bio,
          interests: interests,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, AuthModel>> googleAuth() {
    return EitherSafeRunner()<AuthModel>(
      safeCallback: () async {
        final result = await datasource.googleAuth();
        final user = await localDataStorage.getUserDetails();
        final userModel = UserModel(
          id: result.user?.id,
          name: result.user?.name,
          email: result.user?.email,
          googleId: result.user?.googleId,
          picture: result.user?.picture,
          emailVerified: result.user?.emailVerified,
          phoneVerified: result.user?.phoneVerified,
          roles: result.user?.roles,
          mfaEnabled: result.user?.mfaEnabled,
          interests: result.user?.interests,
          phone: result.user?.phone,
          bio: result.user?.bio,
          dateOfBirth: result.user?.dateOfBirth,
          newEventsNearYou: result.userPreference?.notificationPreferences?.newEventsNearYou,
          eventsBasedOnInterest: result.userPreference?.notificationPreferences?.eventsBasedOnInterest,
          reminders: result.userPreference?.notificationPreferences?.reminders,
          offersDiscounts: result.userPreference?.notificationPreferences?.offersDiscounts,
          appUpdates: result.userPreference?.notificationPreferences?.appUpdates,
          userId: result.userPreference?.userId,
          languagePreference: result.userPreference?.languagePreference,
          sharePrivateData: result.userPreference?.sharePrivateData,
          useSystemlanguage: user.useSystemlanguage,
        );
        if ((user.phoneVerified ?? false) && (user.emailVerified ?? false)) {
          await localDataStorage.setIsLoggedIn(value: true);
        } else {
          await localDataStorage.setIsLoggedIn(value: false);
        }
        if ((user.phoneVerified ?? false) && (user.emailVerified ?? false)) {
          await localDataStorage.setIsLoggedIn(value: true);
        } else {
          await localDataStorage.setIsLoggedIn(value: false);
        }
        await localDataStorage.setUserDetails(value: userModel);
        await localDataStorage.setAccessToken(value: result.authToken ?? '');
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, AuthModel>> appleAuth() {
    return EitherSafeRunner()<AuthModel>(
      safeCallback: () async {
        final result = await datasource.appleAuth();
        final user = await localDataStorage.getUserDetails();
        final userModel = UserModel(
          id: result.user?.id,
          name: result.user?.name,
          email: result.user?.email,
          googleId: result.user?.googleId,
          picture: result.user?.picture,
          emailVerified: result.user?.emailVerified,
          phoneVerified: result.user?.phoneVerified,
          roles: result.user?.roles,
          mfaEnabled: result.user?.mfaEnabled,
          interests: result.user?.interests,
          phone: result.user?.phone,
          bio: result.user?.bio,
          dateOfBirth: result.user?.dateOfBirth,
          newEventsNearYou: result.userPreference?.notificationPreferences?.newEventsNearYou,
          eventsBasedOnInterest: result.userPreference?.notificationPreferences?.eventsBasedOnInterest,
          reminders: result.userPreference?.notificationPreferences?.reminders,
          offersDiscounts: result.userPreference?.notificationPreferences?.offersDiscounts,
          appUpdates: result.userPreference?.notificationPreferences?.appUpdates,
          userId: result.userPreference?.userId,
          languagePreference: result.userPreference?.languagePreference,
          sharePrivateData: result.userPreference?.sharePrivateData,
          useSystemlanguage: user.useSystemlanguage,
        );
        if ((user.phoneVerified ?? false) && (user.emailVerified ?? false)) {
          await localDataStorage.setIsLoggedIn(value: true);
        } else {
          await localDataStorage.setIsLoggedIn(value: false);
        }
        if ((user.phoneVerified ?? false) && (user.emailVerified ?? false)) {
          await localDataStorage.setIsLoggedIn(value: true);
        } else {
          await localDataStorage.setIsLoggedIn(value: false);
        }
        await localDataStorage.setUserDetails(value: userModel);
        await localDataStorage.setAccessToken(value: result.authToken ?? '');
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> logout() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.logout();
        await localDataStorage.setIsLoggedIn(value: false);
        await localDataStorage.setUserDetails(value: const UserModel());
        await localDataStorage.setAccessToken(value: '');
        return result;
      },
    );
  }
}
