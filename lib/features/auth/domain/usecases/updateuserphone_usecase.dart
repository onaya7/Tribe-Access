import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/auth/domain/repositories/auth_repository.dart';

class UpdateUserPhoneParams extends Equatable {
  const UpdateUserPhoneParams({
    required this.phone,
  });
  final String phone;

  @override
  List<Object> get props => [phone];
}

@lazySingleton
class UpdateUserPhoneUsecase extends UseCase<bool, UpdateUserPhoneParams> {
  UpdateUserPhoneUsecase({
    required this.repository,
  });
  final AuthRepository repository;

  @override
  Future<Either<Failure, bool>> call(
    UpdateUserPhoneParams params,
  ) {
    return repository.updateUserPhone(
      phone: params.phone,
    );
  }
}
