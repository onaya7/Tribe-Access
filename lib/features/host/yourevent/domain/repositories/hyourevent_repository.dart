import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/host/home/data/models/eventstats_model.dart';
import 'package:tribe/features/host/yourevent/data/models/hyourevent_model.dart';

abstract class HYourEventRepository {
  Future<Either<Failure, HYourEventModel>> getYourEvent({
    required int page,
    required int limit,
    required String status,
  });
  Future<Either<Failure, EventStatModel>> getEventStats({required String eventId});
}
