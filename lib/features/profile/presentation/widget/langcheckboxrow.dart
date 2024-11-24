import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';

class LangCheckboxRow extends StatelessWidget {
  const LangCheckboxRow({
    required this.title,
    required this.isChecked,
    required this.onChanged,
    super.key,
  });

  final String title;
  final bool isChecked;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return CustomRipple(
      onTap: () {
        onChanged(!isChecked);
      },
      color: isChecked ? AppColor.gray7 : AppColor.white,
      borderRadius: 5,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
        child: Row(
          children: [
            // LangCheckbox(
            //   value: isChecked,
            //   onChanged: onChanged,
            // ),
            // AppSizes.w(10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
