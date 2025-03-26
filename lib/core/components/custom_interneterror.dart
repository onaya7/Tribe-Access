import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/l10n/l10n.dart';

class CustomInternetError extends StatelessWidget {
  const CustomInternetError({
    super.key,
    this.title,
    this.subtitile,
    this.icon,
    this.onPressed,
    this.useBtn = false,
  });
  final String? title;
  final String? subtitile;
  final IconData? icon;
  final void Function()? onPressed;
  final bool useBtn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Icon(
            icon ?? Icons.mobiledata_off,
            color: Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white,
            size: 50,
          ),
        ),
        AppSizes.h(10),
        Text(
          title ?? l10n.errorOccurred,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 16,
              ),
        ),
        AppSizes.h(10),
        if (useBtn == true)
          GestureDetector(
            onTap: onPressed,
            child: Text(
              'retry',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontSize: 16,
                    color: AppColor.primary,
                  ),
            ),
          )
        else
          Container(),
      ],
    );
  }
}
