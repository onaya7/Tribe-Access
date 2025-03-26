import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/yourevent/data/datasources/yourevent_remote_datasource.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/yourevent/domain/repositories/yourevent_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: YourEventRepository)
class YourEventRepositoryImpl implements YourEventRepository {
  const YourEventRepositoryImpl({
    required this.datasource,
    required this.localDataStorage,
  });
  final YourEventRemoteDatasource datasource;
  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, List<UserEventModel>>> getUserEvent({
    required String status,
  }) {
    return EitherSafeRunner()<List<UserEventModel>>(
      safeCallback: () async {
        final result = await datasource.getUserEvent(
          status: status,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, UserEventModel>> getEventDetails({
    required String eventId,
  }) {
    return EitherSafeRunner()<UserEventModel>(
      safeCallback: () async {
        final result = await datasource.getEventDetails(
          eventId: eventId,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> saveEvent({
    required String eventId,
  }) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.saveEvent(
          eventId: eventId,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, bool>> unsaveEvent({
    required String eventId,
  }) {
    return EitherSafeRunner()<bool>(
      safeCallback: () async {
        final result = await datasource.unsaveEvent(
          eventId: eventId,
        );
        return result;
      },
    );
  }
}
