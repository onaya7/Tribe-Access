import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/features/host/home/data/models/eventstats_model.dart';
import 'package:tribe/features/host/yourevent/data/models/hyourevent_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';

abstract class HYourEventRemoteDatasource {
  Future<HYourEventModel> getYourEvent({required int page, required int limit, required String status});
  Future<EventStatModel> getEventStats({required String eventId});
}

final PrettyDioLogger _prettyDioLogger = PrettyDioLogger(requestHeader: true, requestBody: true);

final RetryInterceptor _retryInterceptor = RetryInterceptor(
  dio: Dio(),
  logPrint: print, // retry count (optional)
  retryDelays: const [
    Duration(seconds: 1), // wait 1 sec before first retry
    Duration(seconds: 2), // wait 2 sec before second retry
    Duration(seconds: 3), // wait 3 sec before third retry
  ],
);

@LazySingleton(as: HYourEventRemoteDatasource)
class HYourEventRemoteDatasourceImpl implements HYourEventRemoteDatasource {
  HYourEventRemoteDatasourceImpl({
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

  @override
  Future<HYourEventModel> getYourEvent({required int page, required int limit, required String status}) {
    return internetSafeRunner<HYourEventModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getYourEvent,
          query: {'page': page, 'limit': limit, 'status': status},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return HYourEventModel.fromJson(data);
      },
    );
  }

  @override
  Future<EventStatModel> getEventStats({required String eventId}) {
    return internetSafeRunner<EventStatModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getEventStats(eventId),
          query: {},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return EventStatModel.fromJson(data);
      },
    );
  }
}
