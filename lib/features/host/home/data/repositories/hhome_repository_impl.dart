import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/host/home/data/datasources/hhome_remote_datasource.dart';
import 'package:tribe/features/host/home/data/models/hostdashboard_model.dart';
import 'package:tribe/features/host/home/domain/repositories/hhome_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: HHomeRepository)
class HHomeRepositoryImpl implements HHomeRepository {
  const HHomeRepositoryImpl({required this.datasource, required this.localDataStorage});
  final HHomeRemoteDatasource datasource;
  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, HostDashboardModel>> getHostDashboard() {
    return EitherSafeRunner()<HostDashboardModel>(
      safeCallback: () async {
        final result = await datasource.getHostDashboard();
        return result;
      },
    );
  }
}
