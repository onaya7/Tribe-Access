import 'package:tribe/core/constants/env.dart';

class AppUrl {
  AppUrl._();

  //Base URL
  static String baseUrl = Env.apiBaseUrl;

  // Auth Endpoints ------------------------------------------------------------
  static String register = '/api/v1/user/register';
  static String verifyEmail = '/api/v1/user/verify-email';
  static String updateUserPhone = '/api/v1/user/update-user-phone';
  static String verifyPhone = '/api/v1/user/verify-phone';
  static String updateUser = '/api/v1/user/update-user';
  static String googleAuth = '/api/v1/user/google-auth';
  static String logout = '/api/v1/user/logout';

  // Home Endpoints ------------------------------------------------------------
  static String allEvents = '/api/v1/events/all-events';
  static String getEvent = '/api/v1/events/get-event';
  static String searchEvent = '/api/v1/events/search';
  static String getNotifications = '/api/v1/notification/user';

  // YourEvent Endpoints ------------------------------------------------------------
  static String getUserEvents = '/api/v1/events/get-user-events';
  static String getEventDetails = '/api/v1/events/get-event';
  static String saveEvent = '/api/v1/events/set-user-events';
  static String unsaveEvent = '/api/v1/events/remove-user-event';

  // Profile Endpoints ------------------------------------------------------------
  static String deletePhoto = '/api/v1/user/delete-user-picture';
  static String updateUserPhoto = '/api/v1/user/update-user-picture';
  static String updateUserEmail = '/api/v1/user/update-user-email';
  static String updateUserPreference = '/api/v1/user/update-user-preference';
  static String updateUserNotificationPreference = '/api/v1/user/update-user-notification-preference';
  static String getUser = '/api/v1/user/get-user';
  static String deleteUser = '/api/v1/user/delete-user';
}
