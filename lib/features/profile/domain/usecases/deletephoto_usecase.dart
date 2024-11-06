import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class DeletePhotoUsecase extends UseCase<bool, NoParams> {
  DeletePhotoUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) {
    return repository.deletePhoto();
  }
}
