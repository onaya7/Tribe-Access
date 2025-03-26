import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';

// ignore: one_member_abstracts
abstract class YourEventRepository {
  Future<Either<Failure, List<UserEventModel>>> getUserEvent({
    required String status,
  });

  Future<Either<Failure, UserEventModel>> getEventDetails({
    required String eventId,
  });

  Future<Either<Failure, bool>> saveEvent({
    required String eventId,
  });

  Future<Either<Failure, bool>> unsaveEvent({
    required String eventId,
  });
}
