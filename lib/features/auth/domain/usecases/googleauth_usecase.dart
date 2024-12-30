import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

@lazySingleton
class GoogleAuthUsecase extends UseCase<AuthModel, NoParams> {
  GoogleAuthUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, AuthModel>> call(NoParams params) {
    return repository.googleAuth();
  }
}
