import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class VerifyUserPhoneParams extends Equatable {
  const VerifyUserPhoneParams({
    required this.token,
  });
  final String token;

  @override
  List<Object> get props => [token];
}

@lazySingleton
class VerifyUserPhoneUsecase extends UseCase<bool, VerifyUserPhoneParams> {
  VerifyUserPhoneUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(VerifyUserPhoneParams params) {
    return repository.verifyUserPhone(
      token: params.token,
    );
  }
}
