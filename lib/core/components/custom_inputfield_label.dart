import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';

class CustomInputFieldLabel extends StatelessWidget {
  const CustomInputFieldLabel({
    this.label,
    this.content,
    this.contentColor,
    this.makeRequired = false,
    this.onTap,
    super.key,
  });
  final String? label;
  final String? content;
  final Color? contentColor;
  final bool makeRequired;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
            children: <TextSpan>[
              if (makeRequired == false)
                const TextSpan(
                  text: '',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.black,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.30,
                    height: 0,
                  ),
                )
              else
                TextSpan(
                  text: '  *',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColor.red12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: -0.30,
                    height: 0,
                  ),
                ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            (content != null) ? content.toString() : '',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
