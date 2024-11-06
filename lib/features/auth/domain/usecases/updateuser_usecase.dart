import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

class UpdateUserParams extends Equatable {
  const UpdateUserParams({
    required this.name,
    required this.dateOfBirth,
    required this.bio,
    required this.interests,
  });
  final String name;
  final String dateOfBirth;
  final String bio;
  final List<String> interests;

  @override
  List<Object> get props => [name, dateOfBirth, bio, interests];
}

@lazySingleton
class UpdateUserUsecase extends UseCase<bool, UpdateUserParams> {
  UpdateUserUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateUserParams params) {
    return repository.updateUser(
      name: params.name,
      dateOfBirth: params.dateOfBirth,
      bio: params.bio,
      interests: params.interests,
    );
  }
}
