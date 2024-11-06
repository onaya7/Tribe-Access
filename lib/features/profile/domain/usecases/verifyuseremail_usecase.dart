import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class VerifyUserEmailParams extends Equatable {
  const VerifyUserEmailParams({
    required this.token,
  });
  final String token;

  @override
  List<Object> get props => [token];
}

@lazySingleton
class VerifyUserEmailUsecase extends UseCase<bool, VerifyUserEmailParams> {
  VerifyUserEmailUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(VerifyUserEmailParams params) {
    return repository.verifyUserEmail(
      token: params.token,
    );
  }
}
