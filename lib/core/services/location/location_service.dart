import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/utils/logger.dart';

@lazySingleton
class LocationService {
  StreamSubscription<ServiceStatus>? _serviceStatusStreamSubscription;
  StreamSubscription<Position>? _positionStreamSubscription;

  /// Request permission to use location services.
  Future<bool> requestPermission() async {
    final permission = await Geolocator.requestPermission();
    return permission == LocationPermission.whileInUse || permission == LocationPermission.always;
  }

  /// Check if location permissions are granted and services are enabled.
  Future<bool> checkLocationPermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false; // Location services are disabled.
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false; // Permission denied.
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false; // Permissions permanently denied.
    }

    return true; // Location services and permissions are enabled.
  }

  /// Determine the current position of the device.
  Future<Position?> determineUserPosition() async {
    try {
      const locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      );
      return await Geolocator.getCurrentPosition(locationSettings: locationSettings);
    } catch (e) {
      logger.e('Error determining user position: $e');
      return null;
    }
  }

  /// Get address name from latitude and longitude using Geocoding.
  Future<String?> getAddressName(double latitude, double longitude) async {
    try {
      final placemarks = await placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        return '${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}';
      }
    } catch (e) {
      logger.e('Error getting address name: $e');
    }
    return null; // Return null if an address can't be determined.
  }

  /// Open location settings (for manual user intervention).
  Future<void> openLocationSettings() async {
    try {
      await Geolocator.openLocationSettings();
    } catch (e) {
      logger.e('Error opening location settings: $e');
    }
  }

  /// Exit the app programmatically (use with caution).
  void exitApp() {
    if (Platform.isAndroid) {
      SystemChannels.platform.invokeMethod('SystemNavigator.pop');
    } else if (Platform.isIOS) {
      exit(0);
    }
  }

  //Listen for position stream changes
  void listenForPositionChanges(Function onPositionChange) {
    _positionStreamSubscription = Geolocator.getPositionStream().listen((Position position) {
      onPositionChange(position);
    });
  }

  /// Listen for changes in the location services status.
  void listenForLocationServiceStatusChanges(Function onStatusChange) {
    _serviceStatusStreamSubscription = Geolocator.getServiceStatusStream().listen((ServiceStatus status) {
      onStatusChange(status);
    });
  }

  /// Cancel the subscription to the location services status stream.
  void cancelLocationServiceStatusSubscription() {
    _serviceStatusStreamSubscription?.cancel();
  }


  /// Cancel the subscription to the position stream.
  void cancelPositionStreamSubscription() {
    _positionStreamSubscription?.cancel();
  }
}
