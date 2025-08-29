import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:tribe/app/presentation/cubit/appview_cubit.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({required this.navigationShell, this.showBottomNavigation = true, super.key});
  final StatefulNavigationShell navigationShell;
  final bool showBottomNavigation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: showBottomNavigation
          ? BlocBuilder<AppviewCubit, AppviewState>(
              builder: (context, state) {
                return state.maybeWhen(
                  setView: (type) {
                    switch (type) {
                      case AppView.user:
                        return UserNavBar(navigationShell: navigationShell);
                      case AppView.host:
                        return HostNavBar(navigationShell: navigationShell);
                    }
                  },
                  orElse: () => UserNavBar(navigationShell: navigationShell),
                );
              },
            )
          : const SizedBox.shrink(),
    );
  }
}

class UserNavBar extends StatelessWidget with NavigationBarMixin {
  const UserNavBar({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        height: 58,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? AppColor.black : AppColor.white,

          boxShadow: [
            BoxShadow(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColor.black.withValues(alpha: 0.1)
                  : AppColor.black.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: Theme.of(context).brightness == Brightness.dark ? 5 : 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            4,
            (index) => buildNavItem(
              index,
              context,
              navigationShell,
              getIconForIndex,
              getselectedIconForIndex,
              getLabelForIndex,
              _goBranch,
            ),
          ),
        ),
      ),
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
      navigationShell.goBranch(index);
    }
  }

  String getIconForIndex(int index) => switch (index) {
    0 => Assets.icons.iconHome.path,
    1 => Assets.icons.iconMap.path,
    2 => Assets.icons.iconEvents.path,
    3 => Assets.icons.iconProfile.path,
    _ => '',
  };

  String getselectedIconForIndex(int index) => switch (index) {
    0 => Assets.icons.iconHome2.path,
    1 => Assets.icons.iconMap2.path,
    2 => Assets.icons.iconEvents2.path,
    3 => Assets.icons.iconProfile2.path,
    _ => '',
  };

  String getLabelForIndex(int index, BuildContext context) {
    final l10n = context.l10n;
    return switch (index) {
      0 => l10n.home,
      1 => l10n.radar,
      2 => l10n.yourEvents,
      3 => l10n.profile,
      _ => '',
    };
  }
}

class HostNavBar extends StatelessWidget with NavigationBarMixin {
  const HostNavBar({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final hostBranchMap = {0: 4, 1: 5, 2: 6, 3: 7};
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        height: 58,
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? AppColor.black : AppColor.white,

          boxShadow: [
            BoxShadow(
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColor.black.withValues(alpha: 0.1)
                  : AppColor.black.withValues(alpha: 0.1),
              spreadRadius: 1,
              blurRadius: Theme.of(context).brightness == Brightness.dark ? 5 : 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            4,
            (index) => buildNavItem(
              index,
              context,
              navigationShell,
              getIconForIndex,
              getselectedIconForIndex,
              getLabelForIndex,
              _goBranch,
              branchIndexMap: hostBranchMap,
            ),
          ),
        ),
      ),
    );
  }

  void _goBranch(BuildContext context, int index) {
    final hostBranchMap = {0: 4, 1: 5, 2: 6, 3: 7};

    final branchIndex = hostBranchMap[index] ?? index;

    if (branchIndex == navigationShell.currentIndex) {
      final rootRoutes = {
        0: RoutesPath.hostHomeTab,
        1: RoutesPath.hostYourEventTab,
        2: RoutesPath.hostCreateEventTab,
        3: RoutesPath.hostProfileTab,
      };

      final rootRoute = rootRoutes[index];
      if (rootRoute != null) {
        context.go(rootRoute);
      }
    } else {
      navigationShell.goBranch(branchIndex);
    }
  }

  String getIconForIndex(int index) => switch (index) {
    0 => Assets.icons.iconHome.path,
    1 => Assets.icons.iconEvents.path,
    2 => Assets.icons.iconCreateevent.path,
    3 => Assets.icons.iconProfile.path,
    _ => '',
  };

  String getselectedIconForIndex(int index) => switch (index) {
    0 => Assets.icons.iconHome2.path,
    1 => Assets.icons.iconEvents2.path,
    2 => Assets.icons.iconCreateevent2.path,
    3 => Assets.icons.iconProfile2.path,
    _ => '',
  };

  String getLabelForIndex(int index, BuildContext context) {
    final l10n = context.l10n;
    return switch (index) {
      0 => l10n.home,
      1 => 'Your Events',
      2 => 'Create Event',
      3 => l10n.profile,
      _ => '',
    };
  }
}

mixin NavigationBarMixin {
  Widget buildNavItem(
    int index,
    BuildContext context,
    StatefulNavigationShell navigationShell,
    String Function(int) getIconForIndex,
    String Function(int) getSelectedIconForIndex,
    String Function(int, BuildContext) getLabelForIndex,
    void Function(BuildContext, int) goBranch, {
    Map<int, int>? branchIndexMap,
  }) {
    // Calculate the correct selection state
    final actualBranchIndex = branchIndexMap != null ? branchIndexMap[index] ?? index : index;
    final isSelected = actualBranchIndex == navigationShell.currentIndex;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomRipple(
          borderRadius: 100,
          color: Colors.transparent,
          onTap: () {
            HapticFeedback.mediumImpact();
            goBranch(context, index);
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
                children: [SvgPicture.asset(isSelected ? getSelectedIconForIndex(index) : getIconForIndex(index))],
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
}
