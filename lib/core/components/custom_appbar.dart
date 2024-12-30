import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/components/customblurbg.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.useLeading = true,
    this.actions,
    this.backgroundColor,
    this.elevation = 0,
    this.scrolledUnderElevation = 0,
    this.titleText = '',
    this.onPressed,
    this.height = kToolbarHeight,
    this.bottom,
    this.flexibleSpace,
    this.isScrolled = false,
  });

  final Widget? title;
  final bool useLeading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double elevation;
  final double scrolledUnderElevation;
  final String titleText;
  final void Function()? onPressed;
  final double height;
  final PreferredSizeWidget? bottom;
  final Widget? flexibleSpace;
  final bool isScrolled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return isScrolled
        ? CustomBlurBg(
            child: AppBar(
              title: (title != null)
                  ? title ?? const SizedBox.shrink()
                  : Text(
                      titleText,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(),
                    ),
              centerTitle: true,
              leading: (useLeading != true)
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.all(8),
                      child: CustomRipple(
                        onTap: onPressed ?? () => UiHelpers.popPage(context),
                        color: Theme.of(context).brightness == Brightness.dark ? AppColor.white : AppColor.black,
                        borderRadius: 100,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: const Icon(
                            Icons.chevron_left,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
              actions: (actions != null) ? actions : [const SizedBox.shrink()],
              backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
              elevation: elevation,
              scrolledUnderElevation: scrolledUnderElevation,
              automaticallyImplyLeading: false,
              bottom: bottom,
              flexibleSpace: flexibleSpace,
            ),
          )
        : AppBar(
            title: (title != null)
                ? title ?? const SizedBox.shrink()
                : Text(
                    titleText,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(),
                  ),
            centerTitle: true,
            leading: (useLeading != true)
                ? const SizedBox.shrink()
                : Padding(
                    padding: const EdgeInsets.all(8),
                    child: CustomRipple(
                      onTap: onPressed ?? () => UiHelpers.popPage(context),
                      color: Theme.of(context).brightness == Brightness.dark ? AppColor.white : AppColor.black,
                      borderRadius: 100,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Icon(
                          Icons.chevron_left,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
            actions: (actions != null) ? actions : [const SizedBox.shrink()],
            backgroundColor: backgroundColor ?? theme.appBarTheme.backgroundColor,
            elevation: elevation,
            scrolledUnderElevation: scrolledUnderElevation,
            automaticallyImplyLeading: false,
            bottom: bottom,
            flexibleSpace: flexibleSpace,
          );
  }

  @override
  Size get preferredSize {
    final bottomHeight = bottom?.preferredSize.height ?? 0.0;
    return Size.fromHeight(height + bottomHeight);
  }
}
