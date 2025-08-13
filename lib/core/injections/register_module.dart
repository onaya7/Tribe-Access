import 'package:app_links/app_links.dart';
import 'package:dio/dio.dart';
import 'package:dio_http_cache_fix/dio_http_cache.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:tribe/core/constants/env.dart';

@module
abstract class RegisterModule {
  Box<dynamic> get box => Hive.box(Env.tribeDb);
  InternetConnectionChecker get internetConnectionChecker => InternetConnectionChecker.createInstance();
  DioCacheManager get dioCacheManager => DioCacheManager(CacheConfig());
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

  Dio get dio {
    final d = Dio(
      BaseOptions(connectTimeout: const Duration(seconds: 15), receiveTimeout: const Duration(seconds: 30)),
    );
    d.interceptors
      ..add(_retryInterceptor)
      ..add(_prettyDioLogger);

    return d;
  }

  // Flutternativedata get flutternativedata => Flutternativedata();
  GoogleSignIn get googleSignIn => GoogleSignIn.instance..initialize();
  SignInWithApple get appleSignIn => SignInWithApple();
  AppLinks get appLinks => AppLinks();
}
