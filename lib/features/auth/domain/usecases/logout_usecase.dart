import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

@lazySingleton
class LogoutUsecase extends UseCase<bool, NoParams> {
  LogoutUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) {
    return repository.logout();
  }
}
