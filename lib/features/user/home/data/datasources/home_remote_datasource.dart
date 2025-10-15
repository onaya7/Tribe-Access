import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/core/shared/location/data/models/filter_location_model.dart';
import 'package:tribe/features/user/home/data/models/event_model.dart';
import 'package:tribe/features/user/home/data/models/notification_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';

abstract class HomeRemoteDatasource {
  Future<EventModel> getEventWithLimit({
    required String page,
    required String limit,
  });

  Future<EventModel> getEventWithDates({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<EventModel> getEventWithTag({required String tag});

  Future<EventModel> getEventWithSearch({
    required String search,
    required String page,
    required String limit,
  });

  Future<Event> getEventById({required String id});

  Future<NotificationData> getNotifications({required int page});

  Future<int> getNotificationCount();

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

@LazySingleton(as: HomeRemoteDatasource)
class HomeRemoteDatasourceImpl implements HomeRemoteDatasource {
  HomeRemoteDatasourceImpl({
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
  }) : super() {
    dio.interceptors.add(_prettyDioLogger);
    dio.interceptors.add(_retryInterceptor);
    client = ApiClient(dio, baseUrl: AppUrl.baseUrl);
    internetSafeRunner = InternetSafeRunner(networkInfo);
  }
  final NetworkInfo networkInfo;
  final LocalDataStorage localDataStorage;
  final Dio dio;
  late final ApiClient client;
  late final InternetSafeRunner internetSafeRunner;

  @override
  Future<EventModel> getEventWithLimit({
    required String page,
    required String limit,
  }) {
    return internetSafeRunner<EventModel>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.allEvents,
          query: {'page': page, 'limit': limit},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return EventModel.fromJson(data);
      },
    );
  }

  @override
  Future<EventModel> getEventWithDates({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return internetSafeRunner<EventModel>(
      safeCallback: () async {
        //  final dynamic s = startDate;
        // final dynamic e = endDate;
        // logger.d('startDate: $s, endDate: $e');
        // final formatter = DateFormat('yyyy-MM-dd');
        // final formattedStartDate = formatter.format(startDate);
        // final formattedEndDate = formatter.format(endDate);
        final result = await client.getRequest(
          path: AppUrl.allEvents,
          query: {'startDate': startDate, 'endDate': endDate},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return EventModel.fromJson(data);
      },
    );
  }

  @override
  Future<EventModel> getEventWithTag({required String tag}) {
    return internetSafeRunner<EventModel>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.allEvents,
          query: {'tag': tag},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return EventModel.fromJson(data);
      },
    );
  }

  @override
  Future<EventModel> getEventWithSearch({
    required String search,
    required String page,
    required String limit,
  }) {
    return internetSafeRunner<EventModel>(
      safeCallback: () async {
        final result = await client.getRequest(
          path: AppUrl.searchEvent,
          query: {'query': search, 'page': page, 'limit': limit},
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
          path: AppUrl.allEvents,
          query: {'id': id},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return Event.fromJson(data);
      },
    );
  }

  @override
  Future<NotificationData> getNotifications({required int page}) {
    return internetSafeRunner<NotificationData>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getNotifications,
          query: {'page': page, 'limit': '20'},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return NotificationData.fromJson(data);
      },
    );
  }

  @override
  Future<int> getNotificationCount() {
    return internetSafeRunner<int>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getNotificationCount,
          query: {},
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return data['count'] as int;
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
