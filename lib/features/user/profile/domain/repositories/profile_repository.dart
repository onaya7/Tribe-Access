import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/user/profile/data/models/payout_model.dart';

abstract class ProfileRepository {
  Future<Either<Failure, bool>> deletePhoto();

  Future<Either<Failure, bool>> updateUserPhoto({required File photoUrl});

  Future<Either<Failure, bool>> updateUser({required String name, required String bio, required String dateOfBirth});

  Future<Either<Failure, bool>> updateUserEmail({required String email});

  Future<Either<Failure, bool>> verifyUserEmail({required String token});

  Future<Either<Failure, bool>> updateUserPhone({required String phone});

  Future<Either<Failure, bool>> verifyUserPhone({required String token});

  Future<Either<Failure, bool>> updateUserInterests({required List<String> interests});

  Future<Either<Failure, bool>> updateNotificationPreference({required String preferenceName, required bool value});

  Future<Either<Failure, bool>> updateLanguagePreference({required String languagePreference});

  Future<Either<Failure, bool>> updateSharePrivateData({required bool sharePrivateData});

  Future<Either<Failure, AuthModel>> getUser();

  Future<Either<Failure, bool>> deleteUser();

  Future<Either<Failure, List<Payoutmodel>>> getUserPayouts();

  Future<Either<Failure, bool>> getStripeOnboardingStatus();

  Future<Either<Failure, String>> connectToStripe();

  Future<Either<Failure, String>> connectExistingStripe();

  Future<Either<Failure, bool>> disconnectFromStripe();
}
