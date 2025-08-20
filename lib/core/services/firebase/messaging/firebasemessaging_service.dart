import 'dart:convert';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/core/services/localnotification/localnotification_service.dart';

import 'package:tribe/utils/logger.dart';

typedef MessageHandler = void Function(RemoteMessage message);

@lazySingleton
class FirebaseMessagingService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> init() async {
    await requestPermission();
    onMessage();
  }

  // Request permission for receiving push notifications
  Future<void> requestPermission() async {
    final settings = await _firebaseMessaging.requestPermission(
      
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      logger.i('User granted permission: ${settings.authorizationStatus}');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      logger.i('User granted provisional permission: ${settings.authorizationStatus}');
    } else {
      logger.i('User denied permission: ${settings.authorizationStatus}');
    }
  }

  // Get the device token for sending push notifications
  // Optimized with better error handling and platform detection
  Future<String?> getToken() async {
    try {
      String? token;
      if (Platform.isAndroid) {
        token = await _firebaseMessaging.getToken();
        logger.i('FCM Token retrieved successfully');
      } else if (Platform.isIOS) {
        token = await _firebaseMessaging.getAPNSToken();
        logger.i('APNS Token retrieved successfully');
      }
      return token ?? '';
    } on Exception catch (e) {
      logger.e('Error getting token: $e');
      return ''; // Return empty string instead of null to prevent null issues
    }
  }

  // Handle incoming messages
  void onMessage() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      logger.i('Got a message whilst in the foreground!');
      logger.i('Message data: ${message.data}');
      if (message.notification != null) {
        // Show a simple notification
        final payload = jsonEncode(message.data);
        LocalNotificationServices.showSimpleNotification(
          title: message.notification!.title ?? 'Simple Notification',
          body: message.notification!.body ?? 'This is a simple notification',
          // image: message.notification!.android?.imageUrl ?? '',
          payload: payload,
        );
      }
    });
  }

  // Handle when the app is opened from a terminated state
  void onMessageOpenedApp(MessageHandler handler) {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      logger.i('A new onMessageOpenedApp event was published!');
      handler(message);
    });
  }

  // Handle the initial message when the app is opened from a terminated state
  Future<RemoteMessage?> initialMessage() async {
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    return initialMessage;
  }

  // Subscribe to a specific topic for receiving notifications
  Future<void> subscribeToTopic(String topic) async {
    await _firebaseMessaging.subscribeToTopic(topic);
    logger.i('Subscribed to topic: $topic');
  }

  // Unsubscribe from a specific topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _firebaseMessaging.unsubscribeFromTopic(topic);
    logger.i('Unsubscribed from topic: $topic');
  }
}
