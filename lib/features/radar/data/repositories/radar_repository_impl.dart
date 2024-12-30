import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/radar/data/datasources/radar_remote_datasource.dart';
import 'package:tribe/features/radar/domain/repositories/radar_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: RadarRepository)
class RadarRepositoryImpl implements RadarRepository {
  const RadarRepositoryImpl({
    required this.datasource,
    required this.localDataStorage,
  });
  final RadarRemoteDatasource datasource;

  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, EventModel>> getEventWithCoordinate({
    required String longitude,
    required String latitude,
    required String radius,
  }) {
    return EitherSafeRunner()<EventModel>(
      safeCallback: () async {
        final result = await datasource.getEventWithCoordinate(
          longitude: longitude,
          latitude: latitude,
          radius: radius,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, Event>> getEventById({
    required String id,
  }) {
    return EitherSafeRunner()<Event>(
      safeCallback: () async {
        final result = await datasource.getEventById(
          id: id,
        );
        return result;
      },
    );
  }
}
