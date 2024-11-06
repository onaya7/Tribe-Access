import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class GetUserUsecase extends UseCase<AuthModel, NoParams> {
  GetUserUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, AuthModel>> call(NoParams params) {
    return repository.getUser();
  }
}
