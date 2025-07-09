import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';

class OrderPurchasedCard extends StatelessWidget {
  const OrderPurchasedCard({
    required this.orderId,
    required this.purchasedDate,
    required this.itemPurchased,
    required this.totalAmount,
    super.key,
  });
  final String orderId;
  final String purchasedDate;
  final String itemPurchased;
  final String totalAmount;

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
            'Order ID: #$orderId',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          AppSizes.h(8),
          Text(
            'Purchased on: $purchasedDate',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
          AppSizes.h(8),
          Text(
            'Items Purchased: $itemPurchased',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
          AppSizes.h(8),
          Text(
            'Total Amount: $totalAmount',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
