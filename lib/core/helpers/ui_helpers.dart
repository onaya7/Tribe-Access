// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:toastification/toastification.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/env.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/utils/logger.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

class UiHelpers {
  //UI helper functions---------------------------------------------------------
  static void showToast2(BuildContext context, String status, String message) {
    final statusToToastType = {
      'success': ToastificationType.success,
      'error': ToastificationType.error,
      'info': ToastificationType.info,
      'warning': ToastificationType.warning,
    };

    final statusToIcon = {
      'success': Icon(
        Icons.check_circle_outline,
        color: AppColor.green9,
      ),
      'error': Icon(
        Icons.error_outline,
        color: AppColor.red9,
      ),
      'info': Icon(
        Icons.info_outline,
        color: AppColor.blue9,
      ),
      'warning': Icon(
        Icons.warning_amber_outlined,
        color: AppColor.yellow9,
      ),
    };

    final toastType = statusToToastType[status];
    final icon = statusToIcon[status];
    if (toastType != null) {
      toastification.show(
        context: context,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        type: toastType,
        style: ToastificationStyle.flatColored,
        title: Text(
          message,
          style: const TextStyle(
            color: AppColor.black,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
        alignment: Alignment.topCenter,
        autoCloseDuration: const Duration(seconds: 3),
        showProgressBar: false,
        dragToClose: true,
        icon: icon,
      );
    }
  }

  //SnackBar -------------------------------------------------------------------
  static void showToast(BuildContext context, String status, String message) {
    final contexts = Keys.navigatorKey.currentContext ?? context;
    if (status == 'error') {
      hapticFeedback(FeedbackType.error);
    } else {
      hapticFeedback(FeedbackType.success);
    }
    final statusToIcon = {
      'success': Icon(
        Icons.check_circle,
        color: AppColor.green9,
      ),
      'error': Icon(
        Icons.error,
        color: AppColor.red10,
      ),
      'info': Icon(
        Icons.info,
        color: AppColor.blue9,
      ),
      'warning': Icon(
        Icons.warning,
        color: AppColor.yellow9,
      ),
    };
    ScaffoldMessenger.of(contexts).showSnackBar(
      SnackBar(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        content: Container(
          margin: const EdgeInsets.only(bottom: 30),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    statusToIcon[status] ?? const SizedBox(),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        message,
                        style: const TextStyle(
                          color: AppColor.black,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              if (status == 'error')
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(contexts).hideCurrentSnackBar();
                  },
                  child: const Text(
                    'Dismiss',
                    style: TextStyle(
                      color: AppColor.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
        ),
        backgroundColor: Colors.transparent,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  //Unfocus --------------------------------------------------------------------
  static void unfocus(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  //CloseKeyboard --------------------------------------------------------------

  static void closeKeyboard(BuildContext context) {
    if (FocusScope.of(context).hasPrimaryFocus || FocusScope.of(context).hasFocus) {
      FocusScope.of(context).unfocus();
    }
  }

  //Navigator helper functions -------------------------------------------------
  // Navigate to a page
  static dynamic navigateToPage(
    BuildContext context,
    String routeName, {
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
    Object? extra,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName::::::::::::::::::::',
    );
    context.pushNamed(
      routeName,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
      extra: extra,
    );
  }

  // Pop the current page
  static dynamic popPage(BuildContext context, [dynamic result]) {
    context.pop(result);
  }

  // Navigate to a page and replace the current page
  static dynamic navigateToPageAndReplace(
    BuildContext context,
    String routeName, {
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
    Object? extra,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName and replacing current page::::::::::::::::::::',
    );
    context.pushReplacementNamed(
      routeName,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
      extra: extra,
    );
  }

  // Navigate to a page and remove all previous routes until the specified route
  static dynamic navigateToPageAndRemoveUntil(
    BuildContext context,
    String routeName, {
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
    Object? extra,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName and removing all until::::::::::::::::::::',
    );
    context.goNamed(
      routeName,
      pathParameters: pathParameters ?? {},
      queryParameters: queryParameters ?? {},
      extra: extra,
    );
  }

  // Go to Page
  static dynamic goToPage(
    BuildContext context,
    String routeName, {
    Map<String, String>? pathParameters,
    Map<String, String>? queryParameters,
    Object? extra,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Going to $routeName::::::::::::::::::::',
    );
    context.go(
      routeName,
      extra: extra,
    );
  }

//isDarkMode -------------------------------------------------------------------
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

//Shift focus functions --------------------------------------------------------
  static void shiftFocus(
    BuildContext context,
    FocusNode? currentFocus,
    FocusNode? nextFocus,
  ) {
    if (nextFocus != null) {
      currentFocus?.unfocus();
      FocusScope.of(context).requestFocus(nextFocus);
    } else {
      currentFocus?.unfocus();
    }
  }

  //Date Picker  ---------------------------------------------------------------
  static Future<DateTime?> datePicker(BuildContext context) async {
    DateTime? selectedDate;

    if (Platform.isAndroid || Platform.isIOS) {
      selectedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
      );
    }

    return selectedDate;
  }

  //Time Picker  ---------------------------------------------------------------
  static Future<TimeOfDay?> timePicker(BuildContext context) async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    return selectedTime;
  }

  //Capitalize first letter ----------------------------------------------------
  static String capitalizeFirstLetter(String name) {
    if (name.isEmpty) {
      return name;
    }
    return name.split(' ').map((word) {
      final firstLetter = word.isNotEmpty ? word[0].toUpperCase() : '';
      final remainingLetters = word.length > 1 ? word.substring(1).toLowerCase() : '';
      return firstLetter + remainingLetters;
    }).join(' ');
  }

  // Generate unique Id --------------------------------------------------------
  static String generateUniqueId() {
    const uuid = Uuid();
    return uuid.v1();
  }

  //Haptic Feedback  -----------------------------------------------------------
  static void hapticFeedback(FeedbackType type) {
    Vibrate.feedback(type);
  }

  static String checkTheMimeType(File path) {
    switch (path.path.split('.').last.toLowerCase()) {
      case 'jpeg':
      case 'jpg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'bmp':
        return 'image/bmp';
      case 'tiff':
      case 'tif':
        return 'image/tiff';
      case 'webp':
        return 'image/webp';
      case 'heic':
        return 'image/heic';
      case 'heif':
        return 'image/heif';
      case 'avif':
        return 'image/avif';
      case 'svg':
      case 'svgz':
        return 'image/svg+xml';
      default:
        return 'application/octet-stream'; // Default MIME type
    }
  }

  // format date to MM/DD
  static String formatDateToMMDD(DateTime date) {
    final formatter = DateFormat('MM/dd');
    return formatter.format(date);
  }

  // formatdate to today
  static String formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final aDate = DateTime(date.year, date.month, date.day);

    if (aDate == today) {
      return 'Today';
    } else {
      return DateFormat('EEEE, MMM d').format(date);
    }
  }

  // format event time
  static String formatEventTime(DateTime eventTime) {
    final now = DateTime.now();
    final difference = eventTime.difference(now).inMinutes;

    if (difference <= 0) {
      return 'Happening now';
    } else if (difference <= 90) {
      return 'In $difference min';
    } else {
      return DateFormat('h:mm a').format(eventTime);
    }
  }

  static bool shouldShowBadge(DateTime? startTime, DateTime? endTime) {
    final now = DateTime.now();
    final difference = startTime?.difference(now).inMinutes ?? 0;
    final difference2 = endTime?.difference(now).inMinutes ?? 0;
    return difference <= 90 && difference2 >= 0;
  }

  // Share with result
  static Future<void> onShareWithResult(
    BuildContext context, {
    String? text,
    String? subject,
    String? uri,
    List<String> imageNames = const [],
    List<String> imagePaths = const [],
  }) async {
    ShareResult shareResult;
    if (imagePaths.isNotEmpty) {
      final files = <XFile>[];
      for (var i = 0; i < imagePaths.length; i++) {
        files.add(XFile(imagePaths[i], name: imageNames[i]));
      }
      shareResult = await Share.shareXFiles(
        files,
        text: text,
        subject: subject,
      );
    } else if (uri != null && uri.isNotEmpty) {
      shareResult = await Share.shareUri(
        Uri.parse(uri),
      );
    } else {
      shareResult = await Share.share(
        text ?? 'Hello World',
        subject: subject,
      );
    }
    if (shareResult == ShareResult.unavailable) {
      logger.e('Share failed: ShareResult.unavailable');
    } else {
      if (shareResult.status == ShareResultStatus.success) {
        UiHelpers.showToast(
          context,
          'success',
          'Copied to clipboard',
        );
        logger.i('Share successful: $shareResult');
      }
    }
  }

  static Future<void> showPermissionDialog(BuildContext context) async {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        if (Platform.isIOS) {
          return CupertinoAlertDialog(
            title: const Text('Location Permission'),
            content: const Text('This app needs location permission to work properly.'),
            actions: <Widget>[
              CupertinoDialogAction(
                onPressed: () {
                  exit(0);
                },
                child: const Text(
                  'Close app',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              CupertinoDialogAction(
                onPressed: () async {
                  Navigator.of(context).pop();
                  await Geolocator.openLocationSettings();
                },
                child: const Text(
                  'Open Settings',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          );
        } else {
          return AlertDialog(
            title: const Text('Location Permission'),
            content: const Text('This app needs location permission to work properly.'),
            actions: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: TextButton(
                      onPressed: () {
                        SystemChannels.platform.invokeMethod('SystemNavigator.pop');
                      },
                      child: const Text(
                        'Close app',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                  Flexible(
                    child: TextButton(
                      onPressed: () async {
                        Navigator.of(context).pop();
                        await Geolocator.openLocationSettings();
                      },
                      child: const Text(
                        'Open Settings',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        }
      },
    );
  }

  static String mapSnapshotUrl(double lat, double long) {
    final mapSnapshotUrl = 'https://maps.googleapis.com/maps/api/staticmap'
        '?center=$lat,$long'
        '&zoom=14'
        '&size=400x400'
        '&maptype=roadmap'
        '&style=element:geometry|color:0x1d2c4d'
        '&style=element:labels.text.fill|color:0x8ec3b9'
        '&style=element:labels.text.stroke|color:0x1a3646'
        '&style=feature:administrative.country|element:geometry.stroke|color:0x4b6878'
        '&style=feature:administrative.land_parcel|element:labels.text.fill|color:0x64779e'
        '&style=feature:administrative.province|element:geometry.stroke|color:0x4b6878'
        '&style=feature:landscape.man_made|element:geometry.stroke|color:0x334e87'
        '&style=feature:landscape.natural|element:geometry|color:0x023e58'
        '&style=feature:poi|element:geometry|color:0x283d6a'
        '&style=feature:poi|element:labels.text.fill|color:0x6f9ba5'
        '&style=feature:poi|element:labels.text.stroke|color:0x1d2c4d'
        '&style=feature:poi.park|element:geometry.fill|color:0x023e58'
        '&style=feature:poi.park|element:labels.text.fill|color:0x3C7680'
        '&style=feature:road|element:geometry|color:0x304a7d'
        '&style=feature:road|element:labels.text.fill|color:0x98a5be'
        '&style=feature:road|element:labels.text.stroke|color:0x1d2c4d'
        '&style=feature:road.highway|element:geometry|color:0x2c6675'
        '&style=feature:road.highway|element:geometry.stroke|color:0x255763'
        '&style=feature:road.highway|element:labels.text.fill|color:0xb0d5ce'
        '&style=feature:road.highway|element:labels.text.stroke|color:0x023e58'
        '&style=feature:transit|element:labels.text.fill|color:0x98a5be'
        '&style=feature:transit|element:labels.text.stroke|color:0x1d2c4d'
        '&style=feature:transit.line|element:geometry.fill|color:0x283d6a'
        '&style=feature:transit.station|element:geometry|color:0x3a4762'
        '&style=feature:water|element:geometry|color:0x0e1626'
        '&style=feature:water|element:labels.text.fill|color:0x4e6d70'
        '&markers=color:red%7Clabel:C%7C$lat,$long'
        '&key=${Env.googleApiKey}';

    logger.i('Map snapshot URL: $mapSnapshotUrl');
    return mapSnapshotUrl;
  }

  // This method is used to group events by date
  static Map<String, List<Event>> groupEventsByDate(List<Event> events) {
    final groupedEvents = <String, List<Event>>{};
    for (final event in events) {
      final date = UiHelpers.formatDate(event.date?.start ?? DateTime.now());
      if (groupedEvents.containsKey(date)) {
        groupedEvents[date]!.add(event);
      } else {
        groupedEvents[date] = [event];
      }
    }
    return groupedEvents;
  }

  static String getTimeAgo(DateTime date, {String locale = 'en'}) {
    final time = timeago.format(date, locale: locale);
    return time;
  }

  /// Formats a DateTime to display as "6:00pm, 30th January 2025"
  static String formatDateTime(DateTime dateTime) {
    // Format the time (6:00pm)
    final timeFormat = DateFormat('h:mma');
    final time = timeFormat.format(dateTime).toLowerCase();

    // Format the day with ordinal suffix (30th)
    final day = dateTime.day;
    final dayWithSuffix = '$day${_getDaySuffix(day)}';

    // Format the month and year (January 2025)
    final monthYearFormat = DateFormat('MMMM yyyy');
    final monthYear = monthYearFormat.format(dateTime);

    // Combine all parts
    return '$time, $dayWithSuffix $monthYear';
  }

  /// Helper method to get the correct ordinal suffix for a day (st, nd, rd, th)
  static String _getDaySuffix(int day) {
    if (day >= 11 && day <= 13) {
      return 'th';
    }

    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  // Helper to launch url
  static Future<void> launchUrl(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(url);
    } else {
      logger.e('Could not launch $url');
    }
  }
}
