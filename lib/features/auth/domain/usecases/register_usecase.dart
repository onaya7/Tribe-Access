import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

class RegisterParams extends Equatable {
  const RegisterParams({
    required this.email,
  });
  final String email;

  @override
  List<Object> get props => [email];
}

@lazySingleton
class RegisterUsecase extends UseCase<bool, RegisterParams> {
  RegisterUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, bool>> call(RegisterParams params) {
    return repository.register(
      email: params.email,
    );
  }
}
