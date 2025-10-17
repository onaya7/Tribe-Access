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
  static String oauth = '/api/v1/user/oauth';
  static String logout = '/api/v1/user/logout';

  // Home Endpoints ------------------------------------------------------------
  static String allEvents = '/api/v1/events/all-events';
  static String getEvent = '/api/v1/events/get-event';
  static String searchEvent = '/api/v1/events/search';
  static String getNotifications = '/api/v1/notification/user';
  static String getNotificationCount = '/api/v1/notification/user/count';
  static String getHostDashboard(String userId) => '/api/v1/eventstats/users/$userId/dashboard-statistics';
  static String getYourEvent = '/api/v1/events/created-events';
  static String getEventStats(String eventId) => '/api/v1/eventstats/$eventId/statistics';

  // YourEvent Endpoints ------------------------------------------------------------
  static String getUserEvents = '/api/v1/events/get-user-events';
  static String getEventDetails = '/api/v1/events/get-event';
  static String saveEvent = '/api/v1/events/save-event';
  static String unsaveEvent = '/api/v1/events/unsave-event';
  static String getOrderSummary = '/api/v1/order/order-summary';
  static String purchaseTicket = '/api/v1/payment/purchase-ticket';
  static String getOrderDetails = '/api/v1/order';
  static String getUserTickets = '/api/v1/tickets/user';
  static String getCities = '/api/v1/events/for-you-locations';
  static String scanTicket = '/api/v1/tickets/scan-ticket';

  // Profile Endpoints ------------------------------------------------------------
  static String deletePhoto = '/api/v1/user/delete-user-picture';
  static String updateUserPhoto = '/api/v1/user/update-user-picture';
  static String updateUserEmail = '/api/v1/user/update-user-email';
  static String updateUserPreference = '/api/v1/user/update-user-preference';
  static String updateUserNotificationPreference = '/api/v1/user/update-user-notification-preference';
  static String getUser = '/api/v1/user/get-user';
  static String deleteUser = '/api/v1/user/delete-user';
  static String getUserPayouts = '/api/v1/payment/stripe-connect/payouts';
  static String stripeOnboardingStatus = '/api/v1/payment/stripe-connect/status';
  static String connectToStripe = '/api/v1/payment/stripe-connect';
  static String connectExistingStripe = '/api/v1/payment/stripe-connect/oauth-link';
  static String disconnectFromStripe = '/api/v1/payment/stripe-connect/unlink';

  // Create Event Endpoints ------------------------------------------------------------
  static String createEvent = '/api/v1/events/create';
  static String editEvent(String eventId) => '/api/v1/events/update/$eventId';
  static String publishEvent(String eventId) => '/api/v1/events/publish/$eventId';
  static String uploadEventImage = '/api/v1/events/upload-event-image';
  static String deleteEventImage = '/api/v1/events/delete-event-image';
  static String createTicket = '/api/v1/tickets/create';

  // Google Maps Endpoints ------------------------------------------------------------
  static const getPlaces = 'https://maps.googleapis.com/maps/api/place/autocomplete/json';
  static const getPlaceDetails = 'https://maps.googleapis.com/maps/api/place/details/json';
  static const getPlaceIdFromCordinate = 'https://maps.googleapis.com/maps/api/geocode/json';
}
