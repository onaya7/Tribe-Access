import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/core/error/error.dart';
import 'package:tribe/core/error/failure.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/utils/logger.dart';

class EitherSafeRunner {
  Future<Either<Failure, T>> call<T>({
    required Future<T> Function() safeCallback,
  }) async {
    try {
      return Right(await safeCallback());
    } catch (e, stackTrace) {
      logger.e('EitherSafeRunner', error: e, stackTrace: stackTrace);
      if (e is DioException) {
        final response = e.response;
        if (response?.statusCode == 429) {
          return const Left(
            Failure.serverError('Too Many Requests Please try again later'),
          );
        }
        if (response != null) {
          final data = response.data as Map<String, dynamic>? ?? {};
          if (!kDebugMode && response.statusCode! >= 500) {
            return const Left(
              Failure.serverError('Service Unavailable'),
            );
          }
          if (response.statusCode == 401 &&
              data['message'] == 'Token has expired' &&
              data['message'] == 'Unauthorized') {
            await sl<LocalDataStorage>().setIsLoggedIn(value: false);
            UiHelpers.navigateToPageAndRemoveUntil(
              // ignore: use_build_context_synchronously
              Keys.navigatorKey.currentState!.context,
              RoutesName.onboardingRoute,
            );
            return const Left(
              Failure.serverError('Session Expired, Please Login'),
            );
          }
          final error = response.data['errors'] as List;
          if (error.isNotEmpty) {
            final errors = (response.data['errors'] as List).map((e) => e['msg'] as String);
            final error = errors.join(', ');
            logger.e('Errors: $error');
            return Left(Failure.serverError(error));
          }

          if (data.isNotEmpty) {
            return Left(
              Failure.serverError(
                data['message'] as String? ?? 'Server error, please try again',
              ),
            );
          }
        }

        return const Left(
          Failure.serverError('Server error, please try again'),
        );
      }

      if (e is FileSystemException) {
        return const Left(
          Failure.serverError('File system error, please try again'),
        );
      }

      if (e is TribeException) {
        return Left(
          e.map(
            server: (exception) => Failure.serverError(
              exception.message,
            ),
            noInternet: (exception) => const Failure.noInternet(),
            unknown: (exception) => const Failure.unknown(),
            app: (exception) => Failure.app(exception.message),
          ),
        );
      }

      return const Left(
        Failure.unknown(),
      );
    }
  }
}
