import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/gen/assets.gen.dart';

class OrderCompletedView extends StatelessWidget {
  const OrderCompletedView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        useLeading: false,
      ),
      body: Column(
        children: [
          Assets.icons.checkCircle.svg(
            width: 32,
            height: 32,
          ),
          AppSizes.h(12),
          Text(
            'Order Complete',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          AppSizes.h(12),
          Text(
            'Your order has been successfully completed. Below are the details',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
          AppSizes.h(12),
          Text(
            'A confirmation email has been sent to you. You can also find this information on your saved page.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
