import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/l10n/l10n.dart';

class CustomErrorState extends StatelessWidget {
  const CustomErrorState({
    super.key,
    this.title,
    this.subtitile,
    this.onPressed,
    this.useBtn = false,
  });
  final String? title;
  final String? subtitile;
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
        // AppSizes.h(10),
        // Text(
        //   subtitile ?? 'Please try again',
        //   style: Theme.of(context).textTheme.bodySmall,
        // ),
        if (useBtn == true) AppSizes.h(10),
        if (useBtn == true)
          SizedBox(
            width: 100,
            height: 30,
            child: CustomButton(
              text: 'retry',
              textSize: 14,
              textColor: AppColor.black,
              leadingIconColor: AppColor.white,
              backgroundColor: Colors.white,
              onPressed: onPressed,
              height: 20,
            ),
          )
        else
          Container(),
      ],
    );
  }
}
