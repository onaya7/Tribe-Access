import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/shared/location/data/mappers/filter_location_mapper.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/radar/data/datasources/radar_remote_datasource.dart';
import 'package:tribe/features/user/radar/domain/repositories/radar_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: RadarRepository)
class RadarRepositoryImpl implements RadarRepository {
  const RadarRepositoryImpl({required this.datasource, required this.localDataStorage});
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
  Future<Either<Failure, Event>> getEventById({required String id}) {
    return EitherSafeRunner()<Event>(
      safeCallback: () async {
        final result = await datasource.getEventById(id: id);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, EventModel>> getEventsByFilter({

    required String startDate,
    required String endDate,
    required FilterLocation location,
    required double priceRangeMax,
    required double searchRadiusKm,
    double priceRangeMin = 0.0,
  }) {
    return EitherSafeRunner()<EventModel>(
      safeCallback: () async {
        final result = await datasource.getEventsByFilter(
          startDate: startDate,
          endDate: endDate,
          location: FilterLocationMapper.toModel(location),
          priceRangeMax: priceRangeMax,
          searchRadiusKm: searchRadiusKm,
          priceRangeMin: priceRangeMin,
        );
        return result;
      },
    );
  }
}
