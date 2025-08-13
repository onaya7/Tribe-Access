import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:tribe/app/data/models/pushnotification_model.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/env.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/utils/logger.dart';

@lazySingleton
class LocalNotificationServices {
  static final FlutterLocalNotificationsPlugin
      _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final onClickNotification = BehaviorSubject<String>();

  // initialize the local notifications
  Future<void> init() async {
    // initialise the initialization setting for the platorms
    const initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initializationSettingsDarwin = DarwinInitializationSettings();
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    // initialize the plugin
    await _flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onDidReceiveNotificationResponse: onNotificationTap,
        onDidReceiveBackgroundNotificationResponse: onNotificationTap,);

    // Request permission for receiving push notifications
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  // on tap on any notification
  static void onNotificationTap(NotificationResponse notificationResponse) {
    final payload = notificationResponse.payload;
    if (payload != null) {
      try {
        final payloadData = jsonDecode(payload) as Map<String, dynamic>;
        final data = PushNotificationModel.fromJson(payloadData);
        logger.i(data.toJson());
        if (data.screen == 'event-details') {
          UiHelpers.navigateToPage(
            Keys.navigatorKey.currentState!.context,
            RoutesName.eventDetailsRoute,
            pathParameters: {'eventId': data.eventId ?? ''},
          );
        } else {
          logger.i('No screen found');
        }
      } catch (e) {
        logger.e('Error decoding payload: $e');
      }
    }
  }

  // // show a simple notification
  // static Future<void> showSimpleNotification({
  //   required String title,
  //   required String body,
  //   required String image,
  //   required String payload,
  // }) async {
  //   const channelId = 'default_channel';
  //   final channelName = Env.appName;
  //   const channelDescription = 'Default channel for notifications';
  //   final androidNotificationDetails = AndroidNotificationDetails(
  //     channelId,
  //     channelName,
  //     channelDescription: channelDescription,
  //     importance: Importance.max,
  //     priority: Priority.high,
  //     ticker: 'ticker',
  //     autoCancel: true,
  //     ongoing: true,
  //     timeoutAfter: null,
  //     // styleInformation: BigPictureStyleInformation(
  //     //   FilePathAndroidBitmap(image),
  //     //   contentTitle: title,
  //     //   summaryText: body,
  //     //   htmlFormatContentTitle: true,
  //     //   htmlFormatSummaryText: true,
  //     // ),
  //   );
  //   const iosNotificationDetails = DarwinNotificationDetails(
  //     presentAlert: true,
  //     presentBadge: true,
  //     presentSound: true,
  //   );

  //   final notificationDetails = NotificationDetails(android: androidNotificationDetails, iOS: iosNotificationDetails);
  //   final notificationId = int.parse(UiHelpers.generateUniqueId());

  //   await _flutterLocalNotificationsPlugin.show(
  //     notificationId,
  //     title,
  //     body,
  //     notificationDetails,
  //     payload: payload,
  //   );
  // }

  // show a simple notification
  static Future<void> showSimpleNotification({
    required String title,
    required String body,
    required String payload,
  }) async {
    final channelId = UiHelpers.generateUniqueId();
    final channelName = Env.appName;
    const channelDescription = '';
    final androidNotificationDetails = AndroidNotificationDetails(
      // '1',
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      timeoutAfter: 30000,
    );
    const iosNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    final notificationDetails = NotificationDetails(
        android: androidNotificationDetails, iOS: iosNotificationDetails,);
    const notificationId =
        1; // Use a constant ID to ensure only one notification is shown

    await _flutterLocalNotificationsPlugin.show(
      notificationId,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }

  // to show periodic notification at regular interval
  static Future<void> showPeriodicNotifications({
    required String title,
    required String body,
    required String payload,
  }) async {
    final channelId = UiHelpers.generateUniqueId();
    const channelName = 'Periodic Notification';
    const channelDescription = 'This is a periodic notification';
    final androidNotificationDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    final notificationDetails =
        NotificationDetails(android: androidNotificationDetails);
    const notificationId =
        2; // Use a constant ID to ensure only one notification is shown

    await _flutterLocalNotificationsPlugin.periodicallyShow(
      notificationId,
      title,
      body,
      RepeatInterval.everyMinute,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: payload,
    );
  }

  // to schedule a local notification
  static Future<void> showScheduleNotification(
      {required String title,
      required String body,
      required String payload,
      required DateTime scheduledDate,}) async {
    final channelId = UiHelpers.generateUniqueId();
    const channelName = 'Schedule Notification';
    const channelDescription = 'This is a schedule notification';
    tz.initializeTimeZones();
    const notificationId =
        3; // Use a constant ID to ensure only one notification is shown
    await _flutterLocalNotificationsPlugin.zonedSchedule(
      notificationId,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      NotificationDetails(
          android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: channelDescription,
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker',
      ),),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      // uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }

  // close a specific channel notification
  static Future<void> cancel(int id) async {
    await _flutterLocalNotificationsPlugin.cancel(id);
  }

  // close all the notifications available
  static Future<void> cancelAll() async {
    await _flutterLocalNotificationsPlugin.cancelAll();
  }
}
