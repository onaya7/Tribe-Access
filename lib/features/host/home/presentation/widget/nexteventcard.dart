import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_cachedimage.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';

class NextEventCard extends StatelessWidget {
  const NextEventCard({this.removeStatistics = false, super.key});
  final bool removeStatistics;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomCachedImage.rectangle(
          borderRadius: BorderRadius.circular(20),
          height: (!removeStatistics) ? 173 : 113,
          width: double.infinity,
          imageUrl: 'https://www.clubcrawlers.com/designedit/cache/events/21695/1000_flyer_image002_2.jpg',
          fit: BoxFit.fill,
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColor.black.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColor.gray10.withValues(alpha: 0.5)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Döppelgänger',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w600, fontSize: 24),
                  ),
                  if (!removeStatistics)
                    SizedBox(
                      width: 96,
                      height: 30,
                      child: CustomButton(
                        text: 'Manage',
                        textSize: 14,
                        textColor: AppColor.black,
                        leadingIconColor: AppColor.white,
                        backgroundColor: Colors.white,
                        onPressed: () => UiHelpers.navigateToPage(context, RoutesName.manageEventRoute),
                      ),
                    ),
                ],
              ),
              AppSizes.h(12),
              Text(
                '654 Nelson St. • Tonight',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColor.white),
              ),
              AppSizes.h(12),
              if (!removeStatistics)
                Row(
                  children: [
                    _buildCard(context, count: r'$1000', title: 'Revenue'),
                    AppSizes.w(15),
                    _buildCard(context, count: '50', title: 'Tickets Sold'),
                    AppSizes.w(15),
                    _buildCard(context, count: '75', title: 'Page Visits'),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCard(BuildContext context, {required String count, required String title}) {
    return Expanded(
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: AppColor.black,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColor.gray10.withValues(alpha: 0.5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppColor.gray10, fontWeight: FontWeight.w500, fontSize: 10),
                ),
                AppSizes.h(2),
                Text(
                  count,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w600, fontSize: 14),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
