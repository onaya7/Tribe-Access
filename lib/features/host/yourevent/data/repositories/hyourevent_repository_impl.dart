import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/host/home/data/models/eventstats_model.dart';
import 'package:tribe/features/host/yourevent/data/datasources/hyourevent_remote_datasource.dart';
import 'package:tribe/features/host/yourevent/data/models/hyourevent_model.dart';
import 'package:tribe/features/host/yourevent/domain/repositories/hyourevent_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: HYourEventRepository)
class HYourEventRepositoryImpl implements HYourEventRepository {
  const HYourEventRepositoryImpl({required this.datasource, required this.localDataStorage});
  final HYourEventRemoteDatasource datasource;
  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, HYourEventModel>> getYourEvent({
    required int page,
    required int limit,
    required String status,
  }) {
    return EitherSafeRunner()<HYourEventModel>(
      safeCallback: () async {
        final result = await datasource.getYourEvent(page: page, limit: limit, status: status);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, EventStatModel>> getEventStats({required String eventId}) {
    return EitherSafeRunner()<EventStatModel>(
      safeCallback: () async {
        final result = await datasource.getEventStats(eventId: eventId);
        return result;
      },
    );
  }
}
