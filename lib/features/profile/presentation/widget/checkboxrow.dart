import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_checkbox.dart';

class CheckboxRow extends StatelessWidget {
  const CheckboxRow({
    required this.title,
    required this.isChecked,
    required this.onChanged,
    Key? key,
  }) : super(key: key);

  final String title;
  final bool isChecked;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w500),
          ),
          CustomCheckbox(
            value: isChecked,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
