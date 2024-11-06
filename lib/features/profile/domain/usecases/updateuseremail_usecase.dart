import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserEmailParams extends Equatable {
  const UpdateUserEmailParams({
    required this.email,
  });
  final String email;

  @override
  List<Object> get props => [email];
}

@lazySingleton
class UpdateUserEmailUsecase extends UseCase<bool, UpdateUserEmailParams> {
  UpdateUserEmailUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateUserEmailParams params) {
    return repository.updateUserEmail(
      email: params.email,
    );
  }
}
