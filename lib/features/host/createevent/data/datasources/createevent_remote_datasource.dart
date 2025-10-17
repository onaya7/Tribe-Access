import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/features/host/createevent/data/models/cticket_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/event_response_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';
import 'package:tribe/utils/logger.dart';
import 'package:video_compress/video_compress.dart';

abstract class CreateEventRemoteDatasource {
  Future<EventResponseModel> createEvent({required EventRequestModel body});
  Future<EventResponseModel> editEvent({required String eventId, required EventRequestModel body});
  Future<bool> publishEvent({required String eventId});
  Future<List<String>> uploadEventImage({required String eventId, required List<File> pathUrl});
  Future<bool> deleteEventImage({required String eventId, required String pathUrl});
  Future<bool> createTicket({required CTicketRequestModel body});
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

@LazySingleton(as: CreateEventRemoteDatasource)
class CreateEventRemoteDatasourceImpl implements CreateEventRemoteDatasource {
  CreateEventRemoteDatasourceImpl({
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
  Future<EventResponseModel> createEvent({required EventRequestModel body}) {
    return internetSafeRunner<EventResponseModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final user = await localDataStorage.getUserDetails();
        final result = await client.postRequest(
          language: user.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.createEvent,
          body: body.toJson(),
        );
        final data = result.response.data['data']['newEvent'] as Map<String, dynamic>;
        return EventResponseModel.fromJson(data);
      },
    );
  }

  @override
  Future<EventResponseModel> editEvent({required String eventId, required EventRequestModel body}) {
    return internetSafeRunner<EventResponseModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final user = await localDataStorage.getUserDetails();
        final result = await client.putRequest(
          language: user.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.editEvent(eventId),
          body: body.toJson(),
        );
        final data = result.response.data['data']['updatedEvent'] as Map<String, dynamic>;
        return EventResponseModel.fromJson(data);
      },
    );
  }

  @override
  Future<bool> publishEvent({required String eventId}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final user = await localDataStorage.getUserDetails();
        final result = await client.putRequest(
          language: user.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.publishEvent(eventId),
          body: <Map<String, dynamic>>{},
        );
        return result.response.statusCode == 200;
      },
    );
  }

  // @override
  // Future<List<String>> uploadEventImage({required String eventId, required List<File> pathUrl}) {
  //   return internetSafeRunner<List<String>>(
  //     safeCallback: () async {
  //       final userToken = await localDataStorage.getAccessToken();
  //       final user = await localDataStorage.getUserDetails();
  //       final photos = await Future.wait(
  //         pathUrl.map((file) async {
  //           final mimeType = UiHelpers.checkTheMimeType(file);
  //           return MultipartFile.fromFile(file.path, contentType: DioMediaType.parse(mimeType));
  //         }),
  //       );
  //       logger.i('Uploading ${photos.length} images for event $eventId');
  //       logger.i(photos);
  //       final body = FormData.fromMap({'eventId': eventId, 'pictures': photos});
  //       final result = await client.postRequest(
  //         language: user.languagePreference ?? 'en',
  //         token: 'Bearer $userToken',
  //         path: AppUrl.uploadEventImage,
  //         body: body,
  //       );
  //       final data = (result.response.data['data']['uploadedImageUrls'] as List).map((e) => e.toString()).toList();
  //       return data;
  //     },
  //   );
  // }

@override
Future<List<String>> uploadEventImage({required String eventId, required List<File> pathUrl}) {
  return internetSafeRunner<List<String>>(
    safeCallback: () async {
      final userToken = await localDataStorage.getAccessToken();
      final user = await localDataStorage.getUserDetails();
      
      final photos = await Future.wait(
        pathUrl.map((file) async {
          // Convert video to mp4 if needed
          var fileToUpload = file;
          final extension = file.path.split('.').last.toLowerCase();
          
          if (['mov', 'avi', 'mkv', 'webm'].contains(extension)) {
            logger.i('Converting $extension to mp4');
            final mediaInfo = await VideoCompress.compressVideo(
              file.path,
              quality: VideoQuality.MediumQuality,
              includeAudio: true,
            );
            if (mediaInfo?.file != null) {
              fileToUpload = mediaInfo!.file!;
            }
          }
          
          final mimeType = UiHelpers.checkTheMimeType(fileToUpload);
          return MultipartFile.fromFile(fileToUpload.path, contentType: DioMediaType.parse(mimeType));
        }),
      );
      
      logger.i('Uploading ${photos.length} files for event $eventId');
      final body = FormData.fromMap({'eventId': eventId, 'pictures': photos});
      final result = await client.postRequest(
        language: user.languagePreference ?? 'en',
        token: 'Bearer $userToken',
        path: AppUrl.uploadEventImage,
        body: body,
      );
      final data = (result.response.data['data']['uploadedImageUrls'] as List).map((e) => e.toString()).toList();
      return data;
    },
  );
}

  @override
  Future<bool> deleteEventImage({required String eventId, required String pathUrl}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.deleteRequest(
          token: 'Bearer $userToken',
          path: AppUrl.deleteEventImage,
          body: {'eventId': eventId, 'imageUrl': pathUrl},
          query: {},
        );
        return result.response.statusCode == 200;
      },
    );
  }

  @override
  Future<bool> createTicket({required CTicketRequestModel body}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final user = await localDataStorage.getUserDetails();
        final result = await client.postRequest(
          language: user.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.createTicket,
          body: body.toJson(),
        );
        return result.response.statusCode == 201;
      },
    );
  }
}
