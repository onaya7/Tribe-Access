import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TribeFirebaseRemoteConfig {
  final remoteConfig = FirebaseRemoteConfig.instance;

  Future<void> initialize() async {
    try {
      final remoteConfig = FirebaseRemoteConfig.instance;
      await remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(minutes: 1),
          minimumFetchInterval: const Duration(hours: 1),
        ),
      );
      // Values used before fetched from Firebase Remote Config.
      await remoteConfig.setDefaults(const {
        'requiredMinimumVersion': '1.0.0',
        'recommendedMinimumVersion': '1.0.0',
      });

      await remoteConfig.fetchAndActivate();

      remoteConfig.onConfigUpdated.listen((event) async {
        await remoteConfig.activate();
      });
    } catch (e) {
      debugPrint('Remote config initialization error: $e');
      // Continue execution even if there's an error
    }
  }

  String getRequiredMinimumVersion() => remoteConfig.getString(requiredMinimumVersion);

  String getRecommendedMinimumVersion() => remoteConfig.getString(recommendedMinimumVersion);
}

const requiredMinimumVersion = 'requiredMinimumVersion';
const recommendedMinimumVersion = 'recommendedMinimumVersion';
