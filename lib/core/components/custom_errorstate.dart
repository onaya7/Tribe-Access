import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/l10n/l10n.dart';

class CustomErrorState extends StatelessWidget {
  const CustomErrorState({
    super.key,
    this.title,
    this.subtitile,
  });
  final String? title;
  final String? subtitile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Icon(
            Icons.sentiment_very_dissatisfied,
            color: Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white,
            size: 30,
          ),
        ),
        AppSizes.h(10),
        Text(
          title ?? l10n.errorOccurred,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: 18,
              ),
        ),
        AppSizes.h(10),
        Text(
          subtitile ?? 'Please try again later',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
