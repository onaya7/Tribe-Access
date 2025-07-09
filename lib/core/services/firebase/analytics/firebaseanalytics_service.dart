import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class FirebaseAnalyticsService {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  /// [logEvent] logs a custom event with the given [name] and optional [parameters].
  Future<void> logEvent({required String name, Map<String, Object>? parameters}) async {
    await _analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  /// [logAppOpen] logs the app open event.
  Future<void> logAppOpen({required String event, required String userId, required String email}) async {
    await _analytics.logAppOpen(
      parameters: <String, Object>{
        'event': event,
        'user_id': userId,
        'email': email,
        'app_opened_at': DateTime.now().toIso8601String(),
      },
    );
  }

  /// [setUserId] sets the user ID for the current user.
  Future<void> setUserId(String userId) async {
    await _analytics.setUserId(id: userId);
  }

  /// [setUserProperty] sets a user property with the given [name] and [value].
  Future<void> setUserProperty(String name, String value) async {
    await _analytics.setUserProperty(name: name, value: value);
  }
}
