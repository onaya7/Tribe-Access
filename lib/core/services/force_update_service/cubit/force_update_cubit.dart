import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tribe/core/services/force_update_service/tribe_remote_config_service.dart';
import 'package:tribe/core/services/tracking/tracking_util.dart';
import 'package:tribe/utils/logger.dart';

part 'force_update_cubit.freezed.dart';
part 'force_update_state.dart';

@lazySingleton
class ForceUpdateCubit extends Cubit<ForceUpdateState> {
  ForceUpdateCubit(this.remoteConfig) : super(const ForceUpdateState.initial()) {
    getVersionsAndCompare();
  }
  final TribeFirebaseRemoteConfig remoteConfig;

  Future<void> getVersionsAndCompare() async {
    // Get app version
    final packageInfo = await PackageInfo.fromPlatform();
    final appVersion = _getExtendedVersionNumber(packageInfo.version);

    // Getting remote config values
    final requiredMinVersion = _getExtendedVersionNumber(
      remoteConfig.getRequiredMinimumVersion(),
    );

    final recommendedMinVersion = _getExtendedVersionNumber(
      remoteConfig.getRecommendedMinimumVersion(),
    );

    if (appVersion < requiredMinVersion) {
      await _trackAppUpdate(remoteConfig.getRequiredMinimumVersion());
      emit(const ForceUpdateState.required());
    } else if (appVersion < recommendedMinVersion) {
      await _trackAppUpdate(remoteConfig.getRecommendedMinimumVersion());
      emit(const ForceUpdateState.recommended());
    } else {
      logger.i('App is up to date');
    }
  }

  // This method tracks app updates
  Future<void> _trackAppUpdate(String newVersion) async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final oldVersion = packageInfo.version;
      logger.i('Old version: $oldVersion, New version: $newVersion');
      // Only track update if we have a previous version and it's different from current
      if (oldVersion != newVersion) {
        logger.i('Tracking app update from $oldVersion to $newVersion');
        await TrackingUtils.appUpdate(
          oldVersion: oldVersion,
          newVersion: newVersion,
        );
      } else {
        logger.i('No app update to track');
      }
    } catch (e) {
      debugPrint('Error tracking app update: $e');
    }
  }

  int _getExtendedVersionNumber(String version) {
    var cleanVersion = version;

    // If the version string contains a hyphen, truncate everything after it
    if (cleanVersion.contains('-')) {
      cleanVersion = cleanVersion.split('-').first;
    }

    final versionCells = cleanVersion.split('.');

    final numericVersionCells = versionCells.map((cell) {
      final numericCell = cell.replaceAll(RegExp('[^0-9]'), '');
      return int.tryParse(numericCell) ?? 0;
    }).toList();

    while (numericVersionCells.length < 3) {
      numericVersionCells.add(0);
    }

    return numericVersionCells[0] * 100000 + numericVersionCells[1] * 1000 + numericVersionCells[2];
  }
}
