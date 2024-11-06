import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    this.title,
    this.useLeading = true,
    this.actions,
    this.backgroundColor,
    this.elevation = 4.0,
    this.titleText = '',
    this.onPressed,
  });

  final Widget? title;
  final bool useLeading;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double elevation;
  final String titleText;

  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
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
              // child: CustomRipple(
              //   onTap: onPressed ?? () => UiHelpers.popPage(),
              //   color: Theme.of(context).brightness == Brightness.dark
              //       ? AppColor.green5
              //       : AppColor.green6,
              //   borderRadius: 100,
              //   child: Container(
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(50),
              //     ),
              //     child: const Icon(Icons.arrow_back),
              //   ),
              // ),
              child: CustomRipple(
                onTap: onPressed ?? () => UiHelpers.popPage(),
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColor.white
                    : AppColor.black,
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
      automaticallyImplyLeading: false,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
