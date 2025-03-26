import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_checkbox.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class OrderSummaryView extends StatelessWidget {
  const OrderSummaryView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order Summary',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            AppSizes.h(26),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(color: AppColor.borderColor, borderRadius: BorderRadius.circular(10)),
              width: AppSizes.screenWidth(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Event Name',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  AppSizes.h(8),
                  Text(
                    'Event description',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                  AppSizes.h(8),
                  Text(
                    '6:00pm, 30th January 2025',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                  AppSizes.h(8),
                  Text(
                    'Address',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
            AppSizes.h(12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(color: AppColor.borderColor, borderRadius: BorderRadius.circular(10)),
              width: AppSizes.screenWidth(context),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r'Regular - $100',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                        AppSizes.h(8),
                        Text(
                          'This ticket is only for the regular event',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: const BoxDecoration(color: AppColor.white, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            Assets.icons.minus.path,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      AppSizes.w(8),
                      Text(
                        '0',
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      AppSizes.w(8),
                      GestureDetector(
                        onTap: () {},
                        child: Container(
                          height: 30,
                          width: 30,
                          decoration: const BoxDecoration(color: AppColor.white, shape: BoxShape.circle),
                          alignment: Alignment.center,
                          child: SvgPicture.asset(
                            Assets.icons.plus.path,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            AppSizes.h(36),
            Text(
              'Checkout',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            AppSizes.h(24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Subtotal',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                ),
                Text(
                  r'$0.00',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
            AppSizes.h(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Fees',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                ),
                Text(
                  r'$0.00',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12, fontWeight: FontWeight.w400),
                ),
              ],
            ),
            AppSizes.h(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Text(
                  r'$0.00',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            AppSizes.h(36),
            Row(
              children: [
                CustomCheckbox(
                  value: true,
                  onChanged: (po) {},
                ),
                AppSizes.w(8),
                Text.rich(
                  TextSpan(
                    text: 'I accept the ',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                    children: [
                      TextSpan(
                        text: 'TRIBE Terms of Service.',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontSize: 14, fontWeight: FontWeight.w600, decoration: TextDecoration.underline),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            AppSizes.h(36),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Proceed to Payment',
                textColor: AppColor.black,
                backgroundColor: AppColor.white,
                onPressed: () => UiHelpers.navigateToPage(context, RoutesName.orderCompletedRoute),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
