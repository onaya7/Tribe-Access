import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/domain/entities/user_location.dart';

abstract class LocationRepository {
  Future<Either<Failure, List<UserLocation>>> customSearch(String query);
  Future<Either<Failure, UserLocation>> getCurrentLocation();
  Future<Either<Failure, List<UserLocation>>> getCitiesForCountry();
}
