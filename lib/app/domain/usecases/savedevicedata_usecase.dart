import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/app/domain/repositories/app_repository.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';

@lazySingleton
class SaveDeviceUsecase extends UseCase<bool, NoParams> {
  SaveDeviceUsecase({
    required this.repository,
  });
  final AppRepository repository;

  @override
  Future<Either<Failure, bool>> call(NoParams params) {
    return repository.saveDeviceData();
  }
}
