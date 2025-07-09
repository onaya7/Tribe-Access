import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/app/data/models/pushnotification_model.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/utils/logger.dart';

@lazySingleton
class PushNotificationService {
  final FirebaseMessagingService _firebaseMessagingService = sl<FirebaseMessagingService>();
  static final GlobalKey<NavigatorState> navigatorKey = Keys.navigatorKey;

  void init() {
    _handleInitialMessage();
    _handleOnMessageOpenedApp();
  }

  Future<void> _handleInitialMessage() async {
    final initialMessage = await _firebaseMessagingService.initialMessage();
    if (initialMessage != null) {
      logger.i('initialMessage: $initialMessage');
      _navigateBasedOnMessage(initialMessage.data);
    } else {
      logger.i('initialMessage: null');
    }
  }

  Future<void> _handleOnMessageOpenedApp() async {
    _firebaseMessagingService.onMessageOpenedApp((onMessageOpenedApp) {
      if (onMessageOpenedApp.notification != null) {
        final data = PushNotificationModel.fromJson(onMessageOpenedApp.data);
        logger.i(data.toJson());
        _navigateBasedOnNotificationData(data);
      } else {
        logger.i('onMessageOpenedApp: null');
      }
    });
  }

  void _navigateBasedOnMessage(Map<String, dynamic> messageData) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    final data = PushNotificationModel.fromJson(messageData);
    _navigateBasedOnNotificationData(data);
  }

  void _navigateBasedOnNotificationData(PushNotificationModel data) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    if (data.screen == 'event-details') {
      UiHelpers.navigateToPage(
        context,
        RoutesName.eventDetailsRoute,
        pathParameters: {'eventId': data.eventId ?? ''},
      );
    } else {
      logger.i('No screen found for: ${data.screen}');
    }
  }
}
