import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/home/data/models/event_model.dart';

abstract class HomeRepository {
  Future<Either<Failure, EventModel>> getEventWithLimit({
    required String page,
    required String limit,
  });

  Future<Either<Failure, EventModel>> getEventWithDates({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Failure, EventModel>> getEventWithTag({
    required String tag,
  });

  Future<Either<Failure, EventModel>> getEventWithSearch({
    required String search,
  });

  Future<Either<Failure, Event>> getEventById({
    required String id,
  });
}
