import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/data/models/notification_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, EventModel>> getEventWithLimit({
    required String page,
    required String limit,
  });

  Future<Either<Failure, EventModel>> getEventWithDates({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Failure, EventModel>> getEventWithTag({required String tag});

  Future<Either<Failure, EventModel>> getEventWithSearch({
    required String search,
    required String page,
    required String limit,
  });

  Future<Either<Failure, Event>> getEventById({required String id});

  Future<Either<Failure, NotificationData>> getNotifications({
    required int page,
  });
  Future<Either<Failure, int>> getNotificationCount();

  Future<Either<Failure, EventModel>> getEventsByFilter({
    required String startDate,
    required String endDate,
    required FilterLocation location,
    required double priceRangeMax,
    required double searchRadiusKm,
    double priceRangeMin = 0.0,
  });
}
