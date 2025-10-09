import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/usecase/usecase.dart';
import 'package:tribe/features/host/home/data/models/hostdashboard_model.dart';
import 'package:tribe/features/host/home/domain/repositories/hhome_repository.dart';

@lazySingleton
class GetHostDashboardUsecase extends UseCase<HostDashboardModel, NoParams> {
  GetHostDashboardUsecase({required this.repository});
  final HHomeRepository repository;

  @override
  Future<Either<Failure, HostDashboardModel>> call(NoParams params) {
    return repository.getHostDashboard();
  }
}
