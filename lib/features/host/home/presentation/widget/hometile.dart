import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_ripple.dart';

class Hometile extends StatelessWidget {
  const Hometile({required this.title, this.removeSuffix = false, this.onTap, super.key});
  final String title;
  final void Function()? onTap;
  final bool? removeSuffix;

  @override
  Widget build(BuildContext context) {
    return CustomRipple(
      onTap: onTap,
      borderRadius: 10,
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ],
            ),
            const Spacer(),
            if (removeSuffix == false) const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}
