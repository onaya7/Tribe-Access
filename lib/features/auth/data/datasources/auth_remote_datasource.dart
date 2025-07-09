import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:tribe/core/constants/app_url.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/network_info/api_client.dart';
import 'package:tribe/core/network_info/network_info.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/core/services/location/location_service.dart';
import 'package:tribe/features/auth/data/models/auth_model.dart';
import 'package:tribe/utils/internet_safe_runner.dart';
import 'package:tribe/utils/logger.dart';

abstract class AuthRemoteDatasource {
  Future<bool> register({
    required String email,
  });

  Future<AuthModel> verifyEmail({
    required String token,
  });
  Future<bool> updateUserPhone({
    required String phone,
  });

  Future<bool> verifyPhone({
    required String token,
  });

  Future<bool> updateUser({
    required String name,
    required String dateOfBirth,
    required String bio,
    required List<String> interests,
  });

  Future<AuthModel> googleAuth();
  Future<AuthModel> appleAuth();

  Future<bool> logout();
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

@LazySingleton(as: AuthRemoteDatasource)
class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl({
    required this.networkInfo,
    required this.localDataStorage,
    required this.dio,
    required this.googleSignIn,
    required this.appleSignIn,
    required this.firebaseMessagingService,
    required this.locationService,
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
  final GoogleSignIn googleSignIn;
  final SignInWithApple appleSignIn;
  final FirebaseMessagingService firebaseMessagingService;
  final LocationService locationService;

  @override
  Future<bool> register({
    required String email,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          path: AppUrl.register,
          body: {
            'email': email,
          },
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<AuthModel> verifyEmail({
    required String token,
  }) {
    return internetSafeRunner<AuthModel>(
      safeCallback: () async {
        final fcmToken = await firebaseMessagingService.getToken();
        final position = await locationService.determineUserPosition();
        final latitude = position?.latitude ?? 0;
        final longitude = position?.longitude ?? 0;
        final locale = await localDataStorage.getUserDetails();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          path: AppUrl.verifyEmail,
          body: {
            'token': token,
            'fcmToken': fcmToken,
            'location': {
              'type': 'Point',
              'coordinates': [longitude, latitude]
            }
          },
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return AuthModel.fromJson(data);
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
        logger.d('userToken: $userToken');
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUserPhone,
          body: {
            'phone': phone,
          },
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> verifyPhone({
    required String token,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        logger.d('userToken: $userToken');
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.verifyPhone,
          body: {
            'token': token,
          },
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<bool> updateUser({
    required String name,
    required String dateOfBirth,
    required String bio,
    required List<String> interests,
  }) {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final locale = await localDataStorage.getUserDetails();
        final userToken = await localDataStorage.getAccessToken();
        logger.d('userToken: $userToken');
        final result = await client.putRequest(
          language: locale.languagePreference ?? 'en',
          token: 'Bearer $userToken',
          path: AppUrl.updateUser,
          body: {
            'name': name,
            'dateOfBirth': dateOfBirth,
            'bio': bio,
            'interests': interests,
          },
        );
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }

  @override
  Future<AuthModel> googleAuth() {
    return internetSafeRunner<AuthModel>(
      safeCallback: () async {
        final fcmToken = await firebaseMessagingService.getToken();
        final position = await locationService.determineUserPosition();
        final latitude = position?.latitude ?? 0;
        final longitude = position?.longitude ?? 0;
        final locale = await localDataStorage.getUserDetails();
        final user = await googleSignIn.signIn();
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          path: AppUrl.oauth,
          body: {
            'type': 'google',
            'email': user?.email,
            'googleId': user?.id,
            'name': user?.displayName,
            'picture': user?.photoUrl,
            'fcmToken': fcmToken,
            'location': {
              'type': 'Point',
              'coordinates': [longitude, latitude]
            }
          },
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return AuthModel.fromJson(data);
      },
    );
  }

  @override
  Future<AuthModel> appleAuth() {
    return internetSafeRunner<AuthModel>(
      safeCallback: () async {
        final fcmToken = await firebaseMessagingService.getToken();
        final position = await locationService.determineUserPosition();
        final latitude = position?.latitude ?? 0;
        final longitude = position?.longitude ?? 0;
        final locale = await localDataStorage.getUserDetails();
        final AuthorizationCredentialAppleID credential;
        if (Platform.isIOS) {
          credential = await SignInWithApple.getAppleIDCredential(
            scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
          );
        } else if (Platform.isAndroid) {
          credential = await SignInWithApple.getAppleIDCredential(
            scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
            webAuthenticationOptions: WebAuthenticationOptions(
              clientId: 'com.tribe.org.tribe-service',
              redirectUri: Uri.parse(
                'https://www.wetribe.io/api/v1/user/callbacks/sign_in_with_apple',
              ),
            ),
          );
        } else {
          throw UnsupportedError('Unsupported platform');
        }
        final result = await client.postRequest(
          language: locale.languagePreference ?? 'en',
          path: AppUrl.oauth,
          body: {
            'type': 'apple',
            'email': credential.email,
            'apple_authorization_code': credential.authorizationCode,
            'apple_identity_token': credential.identityToken,
            'apple_user_identifier': credential.userIdentifier,
            'name': '${credential.givenName} ${credential.familyName}',
            'fcmToken': fcmToken,
            'location': {
              'type': 'Point',
              'coordinates': [longitude, latitude]
            }
          },
        );
        final data = result.response.data['data'] as Map<String, dynamic>;
        return AuthModel.fromJson(data);
      },
    );
  }

  @override
  Future<bool> logout() {
    return internetSafeRunner<bool>(
      safeCallback: () async {
        final userToken = await localDataStorage.getAccessToken();
        final result = await client.getRequest(token: 'Bearer $userToken', path: AppUrl.logout, query: {});
        return result.response.statusCode == HttpStatus.ok;
      },
    );
  }
}
