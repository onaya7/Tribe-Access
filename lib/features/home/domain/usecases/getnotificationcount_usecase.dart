import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/home/domain/repositories/home_repository.dart';

@lazySingleton
class GetNotificationCountUsecase extends UseCase<int, NoParams> {
  GetNotificationCountUsecase({
    required this.repository,
  });
  final HomeRepository repository;

  @override
  Future<Either<Failure, int>> call(NoParams params) {
    return repository.getNotificationCount();
  }
}
