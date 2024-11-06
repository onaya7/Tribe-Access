import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/profile/domain/repositories/profile_repository.dart';

class UpdateSharePrivateDataParams extends Equatable {
  const UpdateSharePrivateDataParams({
    required this.sharePrivateData,
  });
  final bool sharePrivateData;

  @override
  List<Object> get props => [sharePrivateData];
}

@lazySingleton
class UpdateSharePrivateDataUsecase
    extends UseCase<bool, UpdateSharePrivateDataParams> {
  UpdateSharePrivateDataUsecase({
    required this.repository,
  });
  final ProfileRepository repository;

  @override
  Future<Either<Failure, bool>> call(UpdateSharePrivateDataParams params) {
    return repository.updateSharePrivateData(
      sharePrivateData: params.sharePrivateData,
    );
  }
}
