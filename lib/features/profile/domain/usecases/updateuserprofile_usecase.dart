import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserProfileParams extends Equatable {
  const UpdateUserProfileParams({
    required this.name,
    required this.bio,
    required this.dateOfBirth,
  });
  final String name;
  final String bio;
  final String dateOfBirth;

  @override
  List<Object> get props => [name, bio, dateOfBirth];
}

@lazySingleton
class UpdateUserProfileUsecase extends UseCase<bool, UpdateUserProfileParams> {
  UpdateUserProfileUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateUserProfileParams params) {
    return repository.updateUser(
      name: params.name,
      bio: params.bio,
      dateOfBirth: params.dateOfBirth,
    );
  }
}
