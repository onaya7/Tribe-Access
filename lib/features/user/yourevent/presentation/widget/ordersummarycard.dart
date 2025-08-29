import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';

class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({
    required this.eventName,
    required this.eventDescription,
    required this.eventDate,
    required this.eventAddress,
    super.key,
  });
  final String eventName;
  final String eventDescription;
  final String eventDate;
  final String eventAddress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(color: AppColor.borderColor, borderRadius: BorderRadius.circular(10)),
      width: AppSizes.screenWidth(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eventName,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          AppSizes.h(8),
          Text(
            eventDescription,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
          AppSizes.h(8),
          Text(
            eventDate,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
          AppSizes.h(8),
          Text(
            eventAddress,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
