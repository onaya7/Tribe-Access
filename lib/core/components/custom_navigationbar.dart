import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:go_router/go_router.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({
    required this.navigationShell,
    this.showBottomNavigation = true,
    super.key,
  });
  final StatefulNavigationShell navigationShell;
  final bool showBottomNavigation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  navigationShell,
      bottomNavigationBar: showBottomNavigation
          ? _oldNavBar(context)
          : const SizedBox.shrink(),
    );
  }

  void _goBranch(BuildContext context, int index) {
    if (index == navigationShell.currentIndex) {
      final rootRoutes = {
        0: RoutesPath.homeTab,
        1: RoutesPath.radarTab,
        2: RoutesPath.yourEventsTab,
        3: RoutesPath.profileTab,
      };

      final rootRoute = rootRoutes[index];
      if (rootRoute != null) {
        context.go(rootRoute);
      }
    } else {
      navigationShell.goBranch(
        index,
        initialLocation: false,
      );
    }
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
          children: List.generate(4, (index) => _buildNavItem(index, context)),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, BuildContext context) {
    final isSelected = index == navigationShell.currentIndex;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomRipple(
          borderRadius: 100,
          color: Colors.transparent,
          onTap: () {
            UiHelpers.hapticFeedback(FeedbackType.medium);
            _goBranch(context, index);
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
                  getLabelForIndex(index, context),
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

  String getLabelForIndex(int index, BuildContext context) {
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
