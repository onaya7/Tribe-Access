import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:injectable/injectable.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:tribe/core/local_data/model/devicedetails_model.dart';

@lazySingleton
class DeviceDetailsService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  /// Fetches device, package, and notification token details
  Future<DeviceDetailsModel> fetchDeviceDetails() async {
    // Retrieve native info
    final native = await _getNativeInfo();
    // Retrieve package info
    final pkg = await PackageInfo.fromPlatform();
    // Retrieve FCM token
    // final token = await FirebaseMessaging.instance.getToken();

    return DeviceDetailsModel(
      osVersion: native['osVersion'] as String,
      deviceName: native['deviceName'] as String,
      deviceType: native['deviceType'] as String,
      phoneId: native['phoneId'] as String,
      versionCode: pkg.buildNumber,
      buildNumber: pkg.version,
    );
  }

  /// Internal: gathers OS‐specific info into a map
  Future<Map<String, dynamic>> _getNativeInfo() async {
    if (Platform.isAndroid) {
      final info = await _deviceInfo.androidInfo;
      return {
        'osVersion': info.version.release,
        'deviceName': info.model,
        'deviceType': 'Android',
        'phoneId': info.id,
      };
    } else if (Platform.isIOS) {
      final info = await _deviceInfo.iosInfo;
      return {
        'osVersion': info.systemVersion,
        'deviceName': info.name,
        'deviceType': 'iOS',
        'phoneId': info.identifierForVendor ?? '',
      };
    } else {
      return {
        'osVersion': Platform.operatingSystem,
        'deviceName': Platform.operatingSystem,
        'deviceType': Platform.operatingSystem,
        'phoneId': '',
      };
    }
  }
}
