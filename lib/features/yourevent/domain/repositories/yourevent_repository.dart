import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/features/home/data/models/event_model.dart';

// ignore: one_member_abstracts
abstract class YourEventRepository {
  Future<Either<Failure, List<Event>>> getUserEvent({
    required String status,
  });
}
