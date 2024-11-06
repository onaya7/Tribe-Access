import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateNotificationPreferenceParams extends Equatable {
  const UpdateNotificationPreferenceParams({
    required this.preferenceName,
    required this.value,
  });
  final String preferenceName;
  final bool value;

  @override
  List<Object> get props => [
        preferenceName,
        value,
      ];
}

@lazySingleton
class UpdateNotificationPreferenceUsecase
    extends UseCase<bool, UpdateNotificationPreferenceParams> {
  UpdateNotificationPreferenceUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(
      UpdateNotificationPreferenceParams params) {
    return repository.updateNotificationPreference(
      preferenceName: params.preferenceName,
      value: params.value,
    );
  }
}
