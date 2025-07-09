import 'package:app_links/app_links.dart';
import 'package:dio/dio.dart';
import 'package:dio_http_cache_fix/dio_http_cache.dart';
import 'package:flutternativedata/flutternativedata.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:tribe/core/constants/env.dart';

@module
abstract class RegisterModule {
  Box<dynamic> get box => Hive.box(Env.tribeDb);
  InternetConnectionChecker get internetConnectionChecker => InternetConnectionChecker();
  DioCacheManager get dioCacheManager => DioCacheManager(
        CacheConfig(),
      );
  Dio get dio => Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

  Flutternativedata get flutternativedata => Flutternativedata();

  GoogleSignIn get googleSignIn => GoogleSignIn();
  SignInWithApple get appleSignIn => SignInWithApple();
  AppLinks get appLinks => AppLinks();
}
