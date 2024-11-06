import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

class VerifyphoneParams extends Equatable {
  const VerifyphoneParams({
    required this.token,
  });
  final String token;

  @override
  List<Object> get props => [token];
}

@lazySingleton
class VerifyphoneUsecase extends UseCase<bool, VerifyphoneParams> {
  VerifyphoneUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, bool>> call(VerifyphoneParams params) {
    return repository.verifyPhone(
      token: params.token,
    );
  }
}
