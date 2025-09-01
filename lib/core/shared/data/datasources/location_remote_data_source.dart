import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geocoding/geocoding.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/exception/app_exceptions.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/core/shared/data/models/places_model.dart';
import 'package:tribe/core/shared/data/models/placesdetails_model.dart';
import 'package:tribe/core/shared/data/models/user_location_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';

abstract class LocationRemoteDataSource {
  Future<List<UserLocationModel>> customSearch(String query);
  Future<UserLocationModel> getCurrentLocation();
  Future<List<UserLocationModel>> getCities({required String forCountry});
  Future<List<PlacesModel>> getPlaces({required String query});
  Future<PlaceDetails> getPlaceDetails({required String placeId});
}

@LazySingleton(as: LocationRemoteDataSource)
final class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  LocationRemoteDataSourceImpl({
    required this.locationService,
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
  }) : super() {
    client = ApiClient(dio, baseUrl: AppUrl.baseUrl);
    internetSafeRunner = InternetSafeRunner(networkInfo);
  }

  final NetworkInfo networkInfo;
  final LocalDataStorage localDataStorage;
  final Dio dio;
  late final ApiClient client;
  late final InternetSafeRunner internetSafeRunner;

  final LocationService locationService;

  @override
  Future<List<UserLocationModel>> customSearch(String query) {
    return internetSafeRunner(
      safeCallback: () async {
        // Forward geocoding: address -> coordinates
        final locations = await locationFromAddress(query);
        final results = <UserLocationModel>[];
        for (final loc in locations) {
          // Reverse geocoding: coordinates -> placemark for city
          final placemarks = await placemarkFromCoordinates(loc.latitude, loc.longitude);
          final place = placemarks.first;
          final city = place.locality ?? place.subAdministrativeArea ?? place.administrativeArea ?? '';
          final address = [
            place.name,
            place.street,
            place.subLocality,
            place.locality,
            place.postalCode,
            place.country,
          ].where((e) => e != null && e.isNotEmpty).join(', ');
          results.add(
            UserLocationModel(latitude: loc.latitude, longitude: loc.longitude, city: city, address: address),
          );
        }
        return results;
      },
    );
  }

  @override
  Future<UserLocationModel> getCurrentLocation() async {
    // 1. Ask OS for current coords
    final pos = await locationService.determineUserPosition();

    // 2. Reverse‐geocode into address components
    final placemarks = await placemarkFromCoordinates(pos!.latitude, pos.longitude);
    if (placemarks.isEmpty) {
      throw AppException(errorMessage: 'No placemark found');
    }

    final p = placemarks.first;
    final city = p.locality ?? p.administrativeArea ?? '';
    final address = [
      p.name,
      p.street,
      p.subLocality,
      p.locality,
      p.postalCode,
      p.country,
    ].where((s) => s?.isNotEmpty ?? false).join(', ');
    final country = p.country ?? '';
    return UserLocationModel(
      latitude: pos.latitude,
      longitude: pos.longitude,
      city: city,
      address: address,
      country: country,
    );
  }

  @override
  Future<List<UserLocationModel>> getCities({required String forCountry}) {
    return internetSafeRunner<List<UserLocationModel>>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          path: AppUrl.getCities,
          token: 'Bearer $userToken',
          query: {'country': forCountry},
        );
        final dataList = result.response.data as List<dynamic>;

        return dataList.map((data) => UserLocationModel.fromJson(data as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<List<PlacesModel>> getPlaces({required String query}) async {
    return internetSafeRunner<List<PlacesModel>>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.getPlaces,
          query: {'input': query, 'key': dotenv.env['GOOGLE_MAP_KEY']},
        );

        final data = result.response.data['predictions'] as List;
        return data.map((e) => PlacesModel.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<PlaceDetails> getPlaceDetails({required String placeId}) async {
    return internetSafeRunner<PlaceDetails>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.getPlaceDetails,
          query: {'place_id': placeId, 'key': dotenv.env['GOOGLE_MAP_KEY']},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return PlaceDetails.fromJson(data);
      },
    );
  }
}
