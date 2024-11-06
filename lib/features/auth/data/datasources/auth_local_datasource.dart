import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/utils/logger.dart';

abstract class AuthLocalDataSource {
  Future<void> saveLoginDetails(String email, String password);
  Future<String> getSavedEmail();
  Future<String> getSavedPassword();
  Future<void> clearLoginDetails();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(
    this.box,
  );
  final Box<dynamic> box;
  final String _email = 'email';
  final String _password = 'password';

  @override
  Future<void> saveLoginDetails(String email, String password) async {
    try {
      await box.put(_email, email);
      await box.put(_password, password);
    } catch (e) {
      logger.e('Error setting login details: $e');
    }
  }

  @override
  Future<String> getSavedEmail() async {
    try {
      return box.get(_email) as String;
    } catch (e) {
      logger.e('Error getting email: $e');
      return '';
    }
  }

  @override
  Future<String> getSavedPassword() async {
    try {
      return box.get(_password) as String;
    } catch (e) {
      logger.e('Error getting password: $e');
      return '';
    }
  }

  @override
  Future<void> clearLoginDetails() async {
    try {
      await box.delete(_email);
      await box.delete(_password);
    } catch (e) {
      logger.e('Error clearing login details: $e');
    }
  }
}
