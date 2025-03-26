import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class NotificationIcon extends StatelessWidget {
  const NotificationIcon({
    this.hasNotification = false,
    super.key,
  });
  final bool hasNotification;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => UiHelpers.navigateToPage(context, RoutesName.hnotificationsRoute),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColor.black,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColor.grey100, width: 1),
            ),
            padding: const EdgeInsets.all(10),
            child: Assets.icons.alarm.svg(),
          ),
          if (hasNotification)
            Positioned(
              top: 0,
              right: 2,
              child: Container(
                height: 10,
                width: 10,
                decoration: BoxDecoration(
                  color: AppColor.redDark11,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
