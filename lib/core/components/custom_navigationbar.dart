import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({
    required this.selectedIndex,
    required this.onChange,
    super.key,
  });
  final int selectedIndex;
  final void Function(int) onChange;

  @override
  CustomNavigationBarState createState() => CustomNavigationBarState();
}

class CustomNavigationBarState extends State<CustomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColor.black
            : AppColor.white,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColor.white1.withOpacity(0.1)
                : AppColor.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius:
                Theme.of(context).brightness == Brightness.dark ? 5 : 10,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(4, _buildNavItem),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final isSelected = index == widget.selectedIndex;
    return GestureDetector(
      onTap: () {
        UiHelpers.hapticFeedback(FeedbackType.light);
        widget.onChange(index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          opacity: isSelected ? 1.0 : 0.5,
          duration: const Duration(milliseconds: 300),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                isSelected
                    ? getselectedIconForIndex(index)
                    : getIconForIndex(index),
                colorFilter: ColorFilter.mode(
                  isSelected
                      ? Theme.of(context).brightness == Brightness.dark
                          ? AppColor.white
                          : AppColor.black
                      : Theme.of(context).brightness == Brightness.dark
                          ? AppColor.gray9
                          : AppColor.gray9,
                  BlendMode.srcIn,
                ),
              ),
              if (isSelected)
                Text(
                  getLabelForIndex(index),
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).brightness == Brightness.dark
                            ? AppColor.white
                            : AppColor.black
                        : Theme.of(context).brightness == Brightness.dark
                            ? AppColor.black
                            : AppColor.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                )
              else
                const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }

  String getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Assets.icons.iconHome.path;
      case 1:
        return Assets.icons.iconMap.path;
      case 2:
        return Assets.icons.iconEvents.path;
      case 3:
        return Assets.icons.iconProfile.path;
      default:
        return '';
    }
  }

  String getselectedIconForIndex(int index) {
    switch (index) {
      case 0:
        return Assets.icons.iconHome2.path;
      case 1:
        return Assets.icons.iconMap2.path;
      case 2:
        return Assets.icons.iconEvents2.path;
      case 3:
        return Assets.icons.iconProfile2.path;
      default:
        return '';
    }
  }

  String getLabelForIndex(int index) {
    final l10n = context.l10n;
    switch (index) {
      case 0:
        return l10n.home;
      case 1:
        return l10n.radar;
      case 2:
        return l10n.yourEvents;
      case 3:
        return l10n.profile;
      default:
        return '';
    }
  }
}
