import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:tribe/core/components/custom_ripple.dart';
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
    return _oldNavBar(context);
  }

  Widget newNavBar(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: NavigationBar(
        height: 56,
        backgroundColor: AppColor.black,
        selectedIndex: widget.selectedIndex,
        onDestinationSelected: (index) {
          UiHelpers.hapticFeedback(FeedbackType.medium);
          widget.onChange(index);
        },
        indicatorColor: Colors.transparent,
        destinations: [
          NavigationDestination(
            icon: Assets.icons.iconHome.svg(),
            selectedIcon: Assets.icons.iconHome2.svg(),
            label: context.l10n.home,
          ),
          NavigationDestination(
            icon: Assets.icons.iconMap.svg(),
            selectedIcon: Assets.icons.iconMap2.svg(),
            label: context.l10n.radar,
          ),
          NavigationDestination(
            icon: Assets.icons.iconEvents.svg(),
            selectedIcon: Assets.icons.iconEvents2.svg(),
            label: context.l10n.yourEvents,
          ),
          NavigationDestination(
            icon: Assets.icons.iconProfile.svg(),
            selectedIcon: Assets.icons.iconProfile2.svg(),
            label: context.l10n.profile,
          ),
        ],
      ),
    );
  }

  Widget _oldNavBar(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        height: 58,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? AppColor.black : AppColor.white,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColor.black.withOpacity(0.1)
                  : AppColor.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: Theme.of(context).brightness == Brightness.dark ? 5 : 10,
              offset: const Offset(0, -5),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(4, _buildNavItem),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final isSelected = index == widget.selectedIndex;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomRipple(
          borderRadius: 100,
          color: Colors.transparent,
          onTap: () {
            UiHelpers.hapticFeedback(FeedbackType.medium);
            widget.onChange(index);
          },
          child: AnimatedContainer(
            height: 30,
            width: 50,
            alignment: Alignment.center,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: AnimatedOpacity(
              opacity: isSelected ? 1.0 : 0.5,
              duration: const Duration(milliseconds: 200),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    isSelected ? getselectedIconForIndex(index) : getIconForIndex(index),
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
                ],
              ),
            ),
          ),
        ),
        AnimatedContainer(
          width: 70,
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.center,
          child: isSelected
              ? Text(
                  getLabelForIndex(index),
                  style: TextStyle(
                    color: isSelected
                        ? Theme.of(context).brightness == Brightness.dark
                            ? AppColor.white
                            : AppColor.black
                        : Theme.of(context).brightness == Brightness.dark
                            ? AppColor.black
                            : AppColor.white,
                    overflow: TextOverflow.ellipsis,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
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
