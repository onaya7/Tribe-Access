import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';

abstract class RadarRepository {
  Future<Either<Failure, EventModel>> getEventWithCoordinate({
    required String longitude,
    required String latitude,
    required String radius,
  });

  Future<Either<Failure, Event>> getEventById({required String id});

  Future<Either<Failure, EventModel>> getEventsByFilter({
      required String startDate,
    required String endDate,
    required FilterLocation location,
    required double priceRangeMax,
    required double searchRadiusKm,
    double priceRangeMin = 0.0,
  });
}
