import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class OrderFailureView extends StatelessWidget {
  const OrderFailureView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(
        useLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 30),
        child: Column(
          children: [
            Assets.icons.alerttriangle.svg(
              width: 32,
              height: 32,
            ),
            AppSizes.h(12),
            Text(
              'Error Occurred',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            AppSizes.h(12),
            SizedBox(
              width: 280,
              child: Text(
                'Something went wrong while processing your order. Please try again later.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
              ),
            ),
            AppSizes.h(40),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Go back',
                textColor: AppColor.black,
                backgroundColor: AppColor.white,
                onPressed: () => UiHelpers.popPage(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
