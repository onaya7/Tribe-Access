import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/local_data/model/devicedetails_model.dart';
import 'package:tribe/features/auth/data/models/user_model.dart';
import 'package:tribe/utils/logger.dart';

abstract class LocalDataStorage {
  Future<void> setDeviceDetails({required DeviceDetailsModel value});
  Future<DeviceDetailsModel> getDeviceDetails();

  Future<void> setIsLoggedIn({required bool value});
  Future<bool> getIsLoggedIn();

  Future<void> setOnboarded({required bool value});
  Future<bool> getOnboarded();

  Future<void> setUserDetails({required UserModel value});
  Future<UserModel> getUserDetails();

  Future<void> setAccessToken({required String value});
  Future<String> getAccessToken();

  Future<void> setRefreshToken({required String value});
  Future<String> getRefreshToken();

  Future<void> clear();
}

@LazySingleton(as: LocalDataStorage)
class LocalDataStorageImpl implements LocalDataStorage {
  LocalDataStorageImpl(
    this.box,
  );
  final Box<dynamic> box;
  final _deviceDetails = 'deviceDetails';
  final _isLoggedIn = 'isLoggedIn';
  final _onboarded = 'onboarded';
  final _userDetails = 'userDetails';

  @override
  Future<void> setDeviceDetails({
    required DeviceDetailsModel value,
  }) async {
    try {
      await box.put(_deviceDetails, value);
    } catch (e) {
      logger.e('Error setting device details: $e');
    }
  }

  @override
  Future<DeviceDetailsModel> getDeviceDetails() async {
    try {
      return await box.get(_deviceDetails) as DeviceDetailsModel;
    } catch (e) {
      logger.e('Error getting device details: $e');
      return DeviceDetailsModel();
    }
  }

  @override
  Future<void> setIsLoggedIn({bool value = false}) async {
    try {
      await box.put(_isLoggedIn, value);
    } catch (e) {
      logger.e('Error setting isLoggedIn: $e');
    }
  }

  @override
  Future<bool> getIsLoggedIn() async {
    try {
      return await box.get(_isLoggedIn) as bool;
    } catch (e) {
      logger.e('Error getting isLoggedIn: $e');
      return false;
    }
  }

  @override
  Future<void> setOnboarded({bool value = false}) async {
    try {
      await box.put(_onboarded, value.toString());
    } catch (e) {
      logger.e('Error setting onboarded: $e');
    }
  }

  @override
  Future<bool> getOnboarded() async {
    try {
      return await box.get(_onboarded) == 'true';
    } catch (e) {
      logger.e('Error getting onboarded: $e');
      return false;
    }
  }

  @override
  Future<void> setUserDetails({
    required UserModel value,
  }) async {
    try {
      await box.put(_userDetails, value);
    } catch (e) {
      logger.e('Error setting user details: $e');
    }
  }

  @override
  Future<UserModel> getUserDetails() async {
    try {
      return await box.get(_userDetails) as UserModel;
    } catch (e) {
      logger.e('Error getting user details: $e');
      return const UserModel();
    }
  }

  @override
  Future<void> setAccessToken({required String value}) async {
    try {
      await box.put('accessToken', value);
    } catch (e) {
      logger.e('Error setting accessToken: $e');
    }
  }

  @override
  Future<String> getAccessToken() async {
    try {
      return await box.get('accessToken') as String;
    } catch (e) {
      logger.e('Error getting accessToken: $e');
      return '';
    }
  }

  @override
  Future<void> setRefreshToken({required String value}) async {
    try {
      await box.put('refreshToken', value);
    } catch (e) {
      logger.e('Error setting refreshToken: $e');
    }
  }

  @override
  Future<String> getRefreshToken() async {
    try {
      return await box.get('refreshToken') as String;
    } catch (e) {
      logger.e('Error getting refreshToken: $e');
      return '';
    }
  }

  @override
  Future<void> clear() async {
    try {
      await box.clear();
    } catch (e) {
      logger.e('Error clearing local data: $e');
    }
  }
}
