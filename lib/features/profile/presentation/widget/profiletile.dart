import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_size.dart';

class Profiletile extends StatelessWidget {
  const Profiletile({
    required this.leadingIcon,
    required this.title,
    this.removeSuffix = false,
    this.onTap,
    super.key,
  });
  final IconData leadingIcon;
  final String title;
  final void Function()? onTap;
  final bool? removeSuffix;

  @override
  Widget build(BuildContext context) {
    return CustomRipple(
      onTap: onTap,
      borderRadius: 5,
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Row(
              children: [
                Icon(
                  leadingIcon,
                  size: 16,
                ),
                AppSizes.w(8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500, fontSize: 15),
                ),
              ],
            ),
            const Spacer(),
            if (removeSuffix == false)
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
              ),
          ],
        ),
      ),
    );
  }
}
