import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';

// ignore: one_member_abstracts
abstract class AppRepository {
  Future<Either<Failure, bool>> saveDeviceData();
}
