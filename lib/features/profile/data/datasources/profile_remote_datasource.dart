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
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';
import 'package:tribe/utils/logger.dart';

abstract class ProfileRemoteDatasource {
  Future<bool> deletePhoto();

  Future<bool> updateUserPhoto({
    required File photoUrl,
  });

  Future<bool> updateUser({
    required String name,
    required String bio,
    required String dateOfBirth,
  });

  Future<bool> updateUserEmail({
    required String email,
  });

  Future<bool> verifyUserEmail({
    required String token,
  });

  Future<bool> updateUserPhone({
    required String phone,
  });

  Future<bool> verifyUserPhone({
    required String token,
  });

  Future<bool> updateUserInterests({
    required List<String> interests,
  });

  Future<bool> updateNotificationPreference({
    required String preferenceName,
    required bool value,
  });

  Future<bool> updateLanguagePreference({
    required String languagePreference,
  });

  Future<bool> updateSharePrivateData({
    required bool sharePrivateData,
  });

  Future<AuthModel> getUser();
  Future<bool> deleteUser();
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

@LazySingleton(as: ProfileRemoteDatasource)
class ProfileRemoteDatasourceImpl implements ProfileRemoteDatasource {
  ProfileRemoteDatasourceImpl({
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
    required this.firebaseMessagingService,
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
  final FirebaseMessagingService firebaseMessagingService;

  @override
  Future<bool> deletePhoto() {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final query = <String, dynamic>{};
        final result = await client.deleteRequest(
          token: 'Bearer $userToken',
          path: AppUrl.deletePhoto,
          query: query,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUserPhoto({
    required File photoUrl,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();

        logger.d(await localDataStorage.getAccessToken());
        final userToken = await localDataStorage.getAccessToken();
        final mimeType = UiHelpers.checkTheMimeType(photoUrl);
        logger.d(mimeType);
        final photo = MultipartFileRecreatable.fromFileSync(
          photoUrl.path,
          contentType: DioMediaType.parse(mimeType),
        );
        logger.d(photo);
        final body = FormData.fromMap({
          'picture': photo,
        });
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserPhoto,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUser({
    required String name,
    required String bio,
    required String dateOfBirth,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'name': name,
          'bio': bio,
          'dateOfBirth': dateOfBirth,
        };
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUser,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUserEmail({
    required String email,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'email': email,
        };
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserEmail,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> verifyUserEmail({
    required String token,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'token': token,
        };
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.verifyEmail,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUserPhone({
    required String phone,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'phone ': phone,
        };
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserPhone,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> verifyUserPhone({
    required String token,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'token': token,
        };
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.verifyPhone,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUserInterests({
    required List<String> interests,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'interests': interests,
        };
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUser,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateNotificationPreference({
    required String preferenceName,
    required bool value,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'preferenceName': preferenceName, 'value': value};
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserNotificationPreference,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateLanguagePreference({
    required String languagePreference,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'languagePreference': languagePreference,
        };
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserPreference,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateSharePrivateData({
    required bool sharePrivateData,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {
          'sharePrivateData': sharePrivateData,
        };
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserPreference,
          body: body,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<AuthModel> getUser() {
    return internetSafeRunner<AuthModel>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        const query = <String, dynamic>{};
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.getUser,
          query: query,
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return AuthModel.fromJson(data);
      },
    );
  }

  @override
  Future<bool> deleteUser() {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final query = <String, dynamic>{};
        final result = await client.deleteRequest(
          token: ' Bearer $userToken',
          path: AppUrl.deleteUser,
          query: query,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }
}
