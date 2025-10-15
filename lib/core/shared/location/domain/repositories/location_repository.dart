import 'package:dartz/dartz.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/data/models/places_model.dart';
import 'package:tribe/core/shared/location/data/models/placesdetails_model.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';

abstract class LocationRepository {
  Future<Either<Failure, List<UserLocation>>> customSearch(String query);
  Future<Either<Failure, UserLocation>> getCurrentLocation();
  Future<Either<Failure, List<UserLocation>>> getCitiesForCountry();
  Future<Either<Failure, List<PlacesModel>>> getPlaces(String query);
  Future<Either<Failure, PlaceDetails>> getPlaceDetails(String placeId);
}
