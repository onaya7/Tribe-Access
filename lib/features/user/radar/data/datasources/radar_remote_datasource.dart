import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/core/shared/location/data/models/filter_location_model.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
// data/datasource/location_remote_data_source.dart
import 'package:tribe/utils/internet_safe_runner.dart';

abstract class RadarRemoteDatasource {
  Future<EventModel> getEventWithCoordinate({
    required String longitude,
    required String latitude,
    required String radius,
  });

  Future<Event> getEventById({required String id});
  Future<EventModel> getEventsByFilter({
    required String startDate,
    required String endDate,
    required FilterLocationModel location,
    required double priceRangeMax,
    required double searchRadiusKm,
    double priceRangeMin = 0.0,
  });
}

final PrettyDioLogger _prettyDioLogger = PrettyDioLogger(
  requestHeader: true,
  requestBody: true,
);

final RetryInterceptor _retryInterceptor = RetryInterceptor(
  dio: Dio(),
  logPrint: print, // retry count (optional)
  retryDelays: const [
    Duration(seconds: 1), // wait 1 sec before first retry
    Duration(seconds: 2), // wait 2 sec before second retry
    Duration(seconds: 3), // wait 3 sec before third retry
  ],
);

@LazySingleton(as: RadarRemoteDatasource)
class RadarRemoteDatasourceImpl implements RadarRemoteDatasource {
  RadarRemoteDatasourceImpl({
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
    required this.locationService,
  }) : super() {
    dio.interceptors.add(_prettyDioLogger);
    dio.interceptors.add(_retryInterceptor);
    client = ApiClient(dio, baseUrl: AppUrl.baseUrl);
    internetSafeRunner = InternetSafeRunner(networkInfo);
  }
  final NetworkInfo networkInfo;
  final LocalDataStorage localDataStorage;
  final Dio dio;
  final LocationService locationService;
  late final ApiClient client;
  late final InternetSafeRunner internetSafeRunner;
  // final GeocodingPlatform geocoding;

  @override
  Future<EventModel> getEventWithCoordinate({
    required String longitude,
    required String latitude,
    required String radius,
  }) {
    return internetSafeRunner<EventModel>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.allEvents,
          query: {
            // 'longitude': '43.4675',
            // 'latitude': '-79.6877',
            'longitude': longitude,
            'latitude': latitude,
            'radius': radius,
          },
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return EventModel.fromJson(data);
      },
    );
  }

  @override
  Future<Event> getEventById({required String id}) {
    return internetSafeRunner<Event>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.getEvent,
          query: {'id': id},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return Event.fromJson(data);
      },
    );
  }

  @override
  Future<EventModel> getEventsByFilter({
    required String startDate,
    required String endDate,
    required FilterLocationModel location,
    required double priceRangeMax,
    required double searchRadiusKm,
    double priceRangeMin = 0.0,
  }) {
    return internetSafeRunner<EventModel>(
      safeCallback: () async {
        final filtersMap = {
          'startDate': startDate,
          'endDate': endDate,
          'location': location.toJson(),
          'priceRangeMax': priceRangeMax,
          'searchRadiusKm': searchRadiusKm,
          'priceRangeMin': priceRangeMin,
        };

        final result = await client.getRequest(
          path: AppUrl.searchEvent,
          query: filtersMap,
        );

        final data = result.response.data['data'] as Map<String, dynamic>;
        final eventModel = EventModel.fromJson(data);
        // print(eventModel.toJson());
        return eventModel;
      },
    );
  }
}
