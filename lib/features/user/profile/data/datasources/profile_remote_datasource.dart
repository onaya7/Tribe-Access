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
import 'package:tribe/features/user/profile/data/models/payout_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';
import 'package:tribe/utils/logger.dart';

abstract class ProfileRemoteDatasource {
  Future<bool> deletePhoto();

  Future<bool> updateUserPhoto({required File photoUrl});

  Future<bool> updateUser({required String name, required String bio, required String dateOfBirth});

  Future<bool> updateUserEmail({required String email});

  Future<bool> verifyUserEmail({required String token});

  Future<bool> updateUserPhone({required String phone});

  Future<bool> verifyUserPhone({required String token});

  Future<bool> updateUserInterests({required List<String> interests});

  Future<bool> updateNotificationPreference({required String preferenceName, required bool value});

  Future<bool> updateLanguagePreference({required String languagePreference});

  Future<bool> updateSharePrivateData({required bool sharePrivateData});

  Future<AuthModel> getUser();

  Future<bool> deleteUser();

  Future<List<Payoutmodel>> getUserPayouts();

  Future<bool> getStripeOnboardingStatus();

  Future<String> connectToStripe();

  Future<String> connectExistingStripe();

  Future<bool> disconnectFromStripe();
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

    client = ApiClient(dio, baseUrl: AppUrl.baseUrl);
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
        final result = await client.deleteRequest(token: 'Bearer $userToken', path: AppUrl.deletePhoto, query: query);
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUserPhoto({required File photoUrl}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();

        logger.d(await localDataStorage.getAccessToken());
        final userToken = await localDataStorage.getAccessToken();
        final mimeType = UiHelpers.checkTheMimeType(photoUrl);
        logger.d(mimeType);
        final photo = await MultipartFile.fromFile(photoUrl.path, contentType: DioMediaType.parse(mimeType));
        logger.d(photo);
        final body = FormData.fromMap({'picture': photo});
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
  Future<bool> updateUser({required String name, required String bio, required String dateOfBirth}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'name': name, 'bio': bio, 'dateOfBirth': dateOfBirth};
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
  Future<bool> updateUserEmail({required String email}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'email': email};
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
  Future<bool> verifyUserEmail({required String token}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'token': token};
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
  Future<bool> updateUserPhone({required String phone}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'phone ': phone};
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
  Future<bool> verifyUserPhone({required String token}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'token': token};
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
  Future<bool> updateUserInterests({required List<String> interests}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'interests': interests};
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
  Future<bool> updateNotificationPreference({required String preferenceName, required bool value}) {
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
  Future<bool> updateLanguagePreference({required String languagePreference}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'languagePreference': languagePreference};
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
  Future<bool> updateSharePrivateData({required bool sharePrivateData}) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        final body = {'sharePrivateData': sharePrivateData};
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
        final result = await client.getRequest(token: 'Bearer $userToken', path: AppUrl.getUser, query: query);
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
        final result = await client.deleteRequest(token: ' Bearer $userToken', path: AppUrl.deleteUser, query: query);
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<List<Payoutmodel>> getUserPayouts() {
    return internetSafeRunner<List<Payoutmodel>>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final query = <String, dynamic>{};
        final result = await client.getRequest(token: 'Bearer $userToken', path: AppUrl.getUserPayouts, query: query);
        final responseData = result.response.data['data'] as Map<String, dynamic>;
        final data = responseData['data'] as List<dynamic>;
        if (data.isEmpty) {
          return [
            // const Payoutmodel(
            //   id: 'po_1Rf8yxH7wEl5ORfKy543MjRv',
            //   object: 'payout',
            //   amount: 25800,
            //   arrivalDate: 1751241600,
            //   automatic: true,
            //   balanceTransaction: 'txn_1Rf8yyH7wEl5ORfKkwSKWNNi',
            //   created: 1751156431,
            //   currency: 'cad',
            //   description: 'STRIPE PAYOUT',
            //   destination: 'ba_1RdHQTH7wEl5ORfKHzI2Fd6U',
            //   livemode: false,
            //   method: 'standard',
            //   reconciliationStatus: 'completed',
            //   sourceType: 'card',
            //   status: 'paid',
            //   type: 'bank_account',
            // ),

            // const Payoutmodel(
            //   id: 'po_2Gh9zyI8xFm6PSgLz654NkSw',
            //   object: 'payout',
            //   amount: 12500,
            //   arrivalDate: 1751328000,
            //   automatic: true,
            //   balanceTransaction: 'txn_2Gh9zzI8xFm6PSgLlxTLXMMj',
            //   created: 1751242831,
            //   currency: 'usd',
            //   description: 'WEEKLY PAYOUT',
            //   destination: 'ba_2GdIRUI8xFm6PSgLIzJ3Ge7V',
            //   livemode: false,
            //   method: 'instant',
            //   reconciliationStatus: 'pending',
            //   sourceType: 'card',
            //   status: 'in_transit',
            //   type: 'bank_account',
            // ),
            // const Payoutmodel(
            //   id: 'po_3Hi0azJ9yGn7QThMa765OlTx',
            //   object: 'payout',
            //   amount: 34200,
            //   arrivalDate: 1751414400,
            //   automatic: false,
            //   balanceTransaction: 'txn_3Hi0baJ9yGn7QThMmyUMYNNk',
            //   created: 1751329231,
            //   currency: 'eur',
            //   description: 'MANUAL TRANSFER',
            //   destination: 'ba_3HeJSVI9yGn7QThMJaK4Hf8W',
            //   livemode: false,
            //   method: 'standard',
            //   reconciliationStatus: 'completed',
            //   sourceType: 'bank_account',
            //   status: 'paid',
            //   type: 'card',
            // ),
          ];
        }
        final payouts = data.map((e) => Payoutmodel.fromJson(e as Map<String, dynamic>)).toList();
        return payouts;
      },
    );
  }

  @override
  Future<bool> getStripeOnboardingStatus() {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final query = <String, dynamic>{};
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.stripeOnboardingStatus,
          query: query,
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return data['onboardingCompleted'] as bool;
      },
    );
  }

  @override
  Future<String> connectToStripe() {
    return internetSafeRunner<String>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.postRequest(
          language: '',
          token: 'Bearer $userToken',
          path: AppUrl.connectToStripe,
          body: <String, dynamic>{},
        );
        final onboardingLink = result.response.data['data']['onboardingLink'] as String;
        return onboardingLink;
      },
    );
  }

  @override
  Future<String> connectExistingStripe() {
    return internetSafeRunner<String>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final query = <String, dynamic>{};
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.connectExistingStripe,
          query: query,
        );
        final data = result.response.data['data']['oauthLink'] as String;
        return data;
      },
    );
  }

  @override
  Future<bool> disconnectFromStripe() {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final query = <String, dynamic>{};
        final result = await client.getRequest(
          token: 'Bearer $userToken',
          path: AppUrl.disconnectFromStripe,
          query: query,
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }
}
