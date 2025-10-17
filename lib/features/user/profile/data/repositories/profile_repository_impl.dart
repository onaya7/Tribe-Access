import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/features/user/profile/data/datasources/profile_remote_datasource.dart';
import 'package:tribe/features/user/profile/data/models/payout_model.dart';
import 'package:tribe/features/user/profile/domain/repositories/profile_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl({required this.datasource, required this.localDataStorage});
  final ProfileRemoteDatasource datasource;

  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, bool>> deletePhoto() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.deletePhoto();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateUserPhoto({required File photoUrl}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateUserPhoto(photoUrl: photoUrl);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateUser({required String name, required String bio, required String dateOfBirth}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateUser(name: name, bio: bio, dateOfBirth: dateOfBirth);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateUserEmail({required String email}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateUserEmail(email: email);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> verifyUserEmail({required String token}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.verifyUserEmail(token: token);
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
  Future<Either<Failure, bool>> verifyUserPhone({required String token}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.verifyUserPhone(token: token);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateUserInterests({required List<String> interests}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateUserInterests(interests: interests);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateNotificationPreference({required String preferenceName, required bool value}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateNotificationPreference(preferenceName: preferenceName, value: value);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateLanguagePreference({required String languagePreference}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateLanguagePreference(languagePreference: languagePreference);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> updateSharePrivateData({required bool sharePrivateData}) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.updateSharePrivateData(sharePrivateData: sharePrivateData);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, AuthModel>> getUser() {
    return EitherSafeRunner()<AuthModel>(
      safeCallback: () async {
        final result = await datasource.getUser();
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
        await localDataStorage.setUserDetails(value: userModel);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> deleteUser() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.deleteUser();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, List<Payoutmodel>>> getUserPayouts() {
    return EitherSafeRunner()<List<Payoutmodel>>(
      safeCallback: () async {
        final result = await datasource.getUserPayouts();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> getStripeOnboardingStatus() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.getStripeOnboardingStatus();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, String>> connectToStripe() {
    return EitherSafeRunner()<String>(
      safeCallback: () async {
        final result = await datasource.connectToStripe();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, String>> connectExistingStripe() {
    return EitherSafeRunner()<String>(
      safeCallback: () async {
        final result = await datasource.connectExistingStripe();
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> disconnectFromStripe() {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.disconnectFromStripe();
        return result;
      },
    );
  }
}
