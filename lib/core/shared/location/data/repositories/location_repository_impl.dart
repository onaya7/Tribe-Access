import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/shared/location/data/datasources/location_remote_data_source.dart';
import 'package:tribe/core/shared/location/data/mappers/location_mappers.dart';
import 'package:tribe/core/shared/location/data/models/places_model.dart';
import 'package:tribe/core/shared/location/data/models/placesdetails_model.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/domain/repositories/location_repository.dart';
import 'package:tribe/utils/either_safe_runner.dart';

@LazySingleton(as: LocationRepository)
class LocationRepositoryImplementation implements LocationRepository {
  LocationRepositoryImplementation({required this.datasource});

  final LocationRemoteDataSource datasource;

  @override
  Future<Either<Failure, List<UserLocation>>> customSearch(String query) {
    return EitherSafeRunner()<List<UserLocation>>(
      safeCallback: () async {
        final result = await datasource.customSearch(query);
        return result.map(UserLocationMappers.toEntity).toList();
      },
    );
  }

  @override
  Future<Either<Failure, UserLocation>> getCurrentLocation() {
    return EitherSafeRunner()<UserLocation>(
      safeCallback: () async {
        final result = await datasource.getCurrentLocation();
        return UserLocationMappers.toEntity(result);
      },
    );
  }

  @override
  Future<Either<Failure, List<UserLocation>>> getCitiesForCountry() {
    return EitherSafeRunner()<List<UserLocation>>(
      safeCallback: () async {
        final currentLocation = await datasource.getCurrentLocation();
        final result = await datasource.getCities(forCountry: currentLocation.country!);
        return UserLocationMappers.getEntities(result);
      },
    );
  }

  @override
  Future<Either<Failure, List<PlacesModel>>> getPlaces(String query) {
    return EitherSafeRunner()<List<PlacesModel>>(
      safeCallback: () async {
        final result = await datasource.getPlaces(query: query);
        return result;
      },
    );
  }

  @override
  Future<Either<Failure, PlaceDetails>> getPlaceDetails(String placeId) {
    return EitherSafeRunner()<PlaceDetails>(
      safeCallback: () async {
        final result = await datasource.getPlaceDetails(placeId: placeId);
        return result;
      },
    );
  }
}
