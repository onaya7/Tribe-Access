import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';
import 'package:tribe/utils/logger.dart';

// ignore: one_member_abstracts
abstract class YourEventRemoteDatasource {
  Future<List<UserEventModel>> getUserEvent({
    required String status,
  });
  Future<UserEventModel> getEventDetails({
    required String eventId,
  });

  Future<bool> saveEvent({
    required String eventId,
  });

  Future<bool> unsaveEvent({
    required String eventId,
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

@LazySingleton(as: YourEventRemoteDatasource)
class YourEventRemoteDatasourceImpl implements YourEventRemoteDatasource {
  YourEventRemoteDatasourceImpl({
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
  }) : super() {
    dio.interceptors.add(_prettyDioLogger);
    dio.interceptors.add(_retryInterceptor);
    client = ApiClient(
      dio,
      baseUrl: AppUrl.baseUrl,
    );
    internetSafeRunner = InternetSafeRunner(networkInfo);
  }
  final NetworkInfo networkInfo;
  final LocalDataStorage localDataStorage;
  final Dio dio;
  late final ApiClient client;
  late final InternetSafeRunner internetSafeRunner;

  @override
  Future<List<UserEventModel>> getUserEvent({
    required String status,
  }) {
    return internetSafeRunner<List<UserEventModel>>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getUserEvents,
          query: {
            'status': status,
          },
        );
        final data = result.response.data['data'] as List;
        return data.map((e) => UserEventModel.fromJson(e as Map<String, dynamic>)).toList();
      },
    );
  }

  @override
  Future<UserEventModel> getEventDetails({
    required String eventId,
  }) {
    return internetSafeRunner<UserEventModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();

        logger.i(userToken);
        final result =
            await client.getRequest(token: 'Bearer $userToken', path: '${AppUrl.getEventDetails}/$eventId', query: {});
        final data = result.response.data['data'] as Map<String, dynamic>;
        return UserEventModel.fromJson(data);
      },
    );
  }

  @override
  Future<bool> saveEvent({
    required String eventId,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.saveEvent,
          body: {
            'eventId': eventId,
          },
        );
        return result.response.statusCode == 200;
      },
    );
  }

  @override
  Future<bool> unsaveEvent({
    required String eventId,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.deleteRequest(
          token: 'Bearer $userToken',
          path: '${AppUrl.unsaveEvent}/$eventId',
          query: {},
        );
        return result.response.statusCode == 200;
      },
    );
  }
}
