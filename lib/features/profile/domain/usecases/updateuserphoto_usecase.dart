import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserPhotoParams extends Equatable {
  const UpdateUserPhotoParams({
    required this.photoUrl,
  });
  final File photoUrl;

  @override
  List<Object> get props => [photoUrl];
}

@lazySingleton
class UpdateUserPhotoUsecase extends UseCase<bool, UpdateUserPhotoParams> {
  UpdateUserPhotoUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateUserPhotoParams params) {
    return repository.updateUserPhoto(
      photoUrl: params.photoUrl,
    );
  }
}
