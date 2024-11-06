import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, bool>> register({
    required String email,
  });

  Future<Either<Failure, AuthModel>> verifyEmail({
    required String token,
  });

  Future<Either<Failure, bool>> updateUserPhone({
    required String phone,
  });

  Future<Either<Failure, bool>> verifyPhone({
    required String token,
  });

  Future<Either<Failure, bool>> updateUser({
    required String name,
    required String dateOfBirth,
    required String bio,
    required List<String> interests,
  });

  Future<Either<Failure, AuthModel>> googleAuth({
    required String email,
    required String googleId,
    required String name,
    required String picture,
  });
}
