import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

class VerifyEmailParams extends Equatable {
  const VerifyEmailParams({
    required this.token,
  });
  final String token;

  @override
  List<Object> get props => [token];
}

@lazySingleton
class VerifyemailUsecase extends UseCase<AuthModel, VerifyEmailParams> {
  VerifyemailUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, AuthModel>> call(VerifyEmailParams params) {
    return repository.verifyEmail(
      token: params.token,
    );
  }
}
