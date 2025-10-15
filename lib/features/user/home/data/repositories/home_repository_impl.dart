import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/shared/location/data/mappers/filter_location_mapper.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/features/user/home/data/datasources/home_remote_datasource.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/data/models/notification_model.dart';
import 'package:tribe/features/user/home/domain/repositories/home_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({
    required this.datasource,
    required this.localDataStorage,
  });
  final HomeRemoteDatasource datasource;

  final LocalDataStorage localDataStorage;

  @override
  Future<Either<Failure, EventModel>> getEventWithLimit({
    required String page,
    required String limit,
  }) {
    return EitherSafeRunner()<EventModel>(
      safeCallback: () async {
        final result = await datasource.getEventWithLimit(
          page: page,
          limit: limit,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, EventModel>> getEventWithDates({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return EitherSafeRunner()<EventModel>(
      safeCallback: () async {
        final result = await datasource.getEventWithDates(
          startDate: startDate,
          endDate: endDate,
        );
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, EventModel>> getEventWithTag({required String tag}) {
    return EitherSafeRunner()<EventModel>(
      safeCallback: () async {
        final result = await datasource.getEventWithTag(tag: tag);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, EventModel>> getEventWithSearch({
    required String search,
    required String page,
    required String limit,
  }) {
    return EitherSafeRunner()<EventModel>(
      safeCallback: () async {
        final result = await datasource.getEventWithSearch(
          search: search,
          page: page,
          limit: limit,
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
  Future<Either<Failure, NotificationData>> getNotifications({
    required int page,
  }) {
    return EitherSafeRunner()<NotificationData>(
      safeCallback: () async {
        final result = await datasource.getNotifications(page: page);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, int>> getNotificationCount() {
    return EitherSafeRunner()<int>(
      safeCallback: () async {
        final result = await datasource.getNotificationCount();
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
