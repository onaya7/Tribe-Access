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
import 'package:toastification/toastification.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/utils/logger.dart';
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        content: Container(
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
  static dynamic navigateToPage(BuildContext context, String routeName, {Object? arguments}) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName::::::::::::::::::::',
    );
    context.push(routeName, extra: arguments);
  }

  // Pop the current page
  static dynamic popPage(BuildContext context, [dynamic result]) {
    context.pop(result);
  }

  // Navigate to a page and replace the current page
  static dynamic navigateToPageAndReplace(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName and replacing current page::::::::::::::::::::',
    );
    context.pushReplacement(routeName, extra: arguments);
  }

  // Navigate to a page and remove all previous routes until the specified route
  static dynamic navigateToPageAndRemoveUntil(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    logger.i(
      ':::::::::::::::::::::::::::Navigating to $routeName and removing all until::::::::::::::::::::',
    );
    context.go(routeName, extra: arguments);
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
  // static bool shouldShowBadge(DateTime eventTime) {
  //   final now = DateTime.now();
  //   final difference = eventTime.difference(now).inMinutes;
  //   return difference <= 90;
  // }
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
      // showToast(context, 'error', 'Failed to share');
    } else {
      // showToast(context, 'success', 'Shared successfully');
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
}
