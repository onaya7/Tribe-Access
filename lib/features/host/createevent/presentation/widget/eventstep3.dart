import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';

class EventStep3 extends StatelessWidget {
  const EventStep3({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tickets*',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const Icon(Icons.add_circle_outline, color: AppColor.white, size: 30),
          ],
        ),
        AppSizes.h(10),
        Text(
          'Promo Code',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
