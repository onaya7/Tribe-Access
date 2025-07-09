import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/services/firebase/analytics/analytics_events.dart';
import 'package:tribe/core/services/firebase/analytics/firebaseanalytics_service.dart';
import 'package:tribe/utils/logger.dart';

class TrackingUtils {
  TrackingUtils._();

  // --------------------------------------------------------------------------
  // ## Tracking [User events in the App]
  // --------------------------------------------------------------------------

  // General --------------------------------------------------------------------------------------------------

// App Open event
  /// [appOpen] tracks the app open event in the app.
  static Future<void> appOpen() async {
    final user = await sl<LocalDataStorage>().getUserDetails();
    final userId = user.id.toString();
    await sl<FirebaseAnalyticsService>().logAppOpen(
      event: AnalyticsEvents.appOpen,
      userId: userId.toString(),
      email: user.email ?? 'N/A',
    );
    logger.i('App Opened by User: $userId, Email: ${user.email ?? 'N/A'}');
  }

  //App Update event
  /// [appUpdate] tracks the app update event in the app.
  static Future<void> appUpdate({required String oldVersion, required String newVersion}) async {
    final user = await sl<LocalDataStorage>().getUserDetails();
    final userId = user.id.toString();
    await sl<FirebaseAnalyticsService>().logEvent(
      name: AnalyticsEvents.appUpdate,
      parameters: {
        'user_id': userId,
        'email': user.email ?? 'N/A',
        'old_version': oldVersion,
        'new_version': newVersion,
        'time_stamp': DateTime.now(),
      },
    );
  }

  // Test event
  /// [testEvent] tracks the test event in the app.
  static Future<void> testEvent() async {
    final user = await sl<LocalDataStorage>().getUserDetails();
    final userId = user.id.toString();
    await sl<FirebaseAnalyticsService>().logEvent(
      name: 'testEvent',
      parameters: {
        'user_id': userId,
        'email': user.email ?? 'N/A',
        'time_stamp': DateTime.now().toIso8601String(),
      },
    );
    logger.i('Test Event Triggered by User: $userId, Email: ${user.email ?? 'N/A'}');
  }

  // // Completed Signup event
  // /// [completedSignup] tracks the user signup completion event in the app.
  // static void completedSignup({required UserModel? user}) {
  //   final userId = user?.id.toString() ?? 'N/A';
  //   sl<EngageService>().trackEvents(
  //     userID: userId,
  //     event: EngageEvent.completedSignUp,
  //     value: {
  //       'user_id': userId,
  //       'first_name': user?.firstName ?? 'N/A',
  //       'last_name': user?.lastName ?? 'N/A',
  //       'email': user?.email ?? 'N/A',
  //       'phone_number': user?.phoneNumber ?? 'N/A',
  //       'time_stamp': DateTime.now(),
  //     },
  //   );

  //   sl<FacebookTrackingService>().logCompleteRegistration(
  //     method: 'Email',
  //   );
  // }

  // // Login event
  // /// [loginEvent] tracks the user login event in the app.
  // static void loginEvent({required String userId, required String email}) {
  //   sl<EngageService>().trackEvents(
  //     userID: userId,
  //     event: EngageEvent.login,
  //     value: {
  //       'user_id': userId,
  //       'email': email,
  //       'time_stamp': DateTime.now(),
  //     },
  //   );
  // }

  // // Logout event
  // /// [logoutEvent] tracks the user logout event in the app.
  // static void logoutEvent({required String userId}) {
  //   sl<EngageService>().trackEvents(
  //     userID: userId,
  //     event: EngageEvent.logout,
  //     value: {
  //       'user_id': userId,
  //       'time_stamp': DateTime.now(),
  //     },
  //   );
  // }
}
