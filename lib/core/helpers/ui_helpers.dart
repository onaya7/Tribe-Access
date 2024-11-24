import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/utils/logger.dart';
import 'package:uuid/uuid.dart';

class UiHelpers {
  //UI helper functions---------------------------------------------------------
  static void showToast(String status, String message) {
    final context = Keys.navigatorKey.currentContext!;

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

  static dynamic navigateToPage(String routeName, {Object? arguments}) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName::::::::::::::::::::',
    );
    Keys.navigatorKey.currentState!.pushNamed(routeName, arguments: arguments);
  }

  static dynamic popPage([dynamic result]) {
    Keys.navigatorKey.currentState!.pop(result);
  }

  static dynamic navigateToPageAndReplace(
    String routeName, {
    Object? arguments,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName::::::::::::::::::::',
    );
    Keys.navigatorKey.currentState!.pushReplacementNamed(routeName, arguments: arguments);
  }

  static dynamic navigateToPageAndRemoveUntil(
    String routeName, {
    Object? arguments,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName::::::::::::::::::::',
    );
    Keys.navigatorKey.currentState!.pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }

  static dynamic navigateToPageAndPopUntil(
    String routeName,
  ) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName::::::::::::::::::::',
    );
    Keys.navigatorKey.currentState!.popUntil(
      ModalRoute.withName(routeName),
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

  // should show badge
  static bool shouldShowBadge(DateTime eventTime) {
    final now = DateTime.now();
    final difference = eventTime.difference(now).inMinutes;
    return difference <= 90;
  }
}
