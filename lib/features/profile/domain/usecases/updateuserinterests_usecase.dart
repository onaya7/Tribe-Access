import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserInterestsParams extends Equatable {
  const UpdateUserInterestsParams({
    required this.interests,
  });
  final List<String> interests;

  @override
  List<Object> get props => [interests];
}

@lazySingleton
class UpdateUserInterestsUsecase
    extends UseCase<bool, UpdateUserInterestsParams> {
  UpdateUserInterestsUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateUserInterestsParams params) {
    return repository.updateUserInterests(
      interests: params.interests,
    );
  }
}
