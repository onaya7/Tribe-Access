import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_cachedimage.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';

class NextEventCard extends StatelessWidget {
  const NextEventCard({
    this.removeStatistics = false,
    this.id = 'N/A',
    this.name = 'Döppelgänger',
    this.location = '654 Nelson St. • Tonight',
    this.revenue = 0,
    this.ticketsSold = 0,
    this.pageVisits = 0,
    this.imgUrl = 'N/A',

    super.key,
  });
  final bool removeStatistics;
  final String id;
  final String name;
  final String location;
  final int revenue;
  final int ticketsSold;
  final int pageVisits;
  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomCachedImage.rectangle(
          borderRadius: BorderRadius.circular(20),
          height: (!removeStatistics) ? 173 : 113,
          width: double.infinity,
          imageUrl: imgUrl,
          // imageUrl: 'https://www.clubcrawlers.com/designedit/cache/events/21695/1000_flyer_image002_2.jpg',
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
                  Expanded(
                    child: Text(
                      name,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                      ),
                    ),
                  ),
                  if (!removeStatistics) ...[
                    AppSizes.w(10),
                    SizedBox(
                      width: 96,
                      height: 30,
                      child: CustomButton(
                        text: 'Manage',
                        textSize: 14,
                        leadingIconColor: AppColor.white,
                        onPressed: () => UiHelpers.navigateToPage(
                          context,
                          RoutesName.manageEventRoute,
                          extra: {'eventId': id, 'eventName': name, 'eventLocation': location, 'eventImgUrl': imgUrl},
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              AppSizes.h(12),
              Text(location, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColor.white)),
              AppSizes.h(12),
              if (!removeStatistics)
                Row(
                  children: [
                    _buildCard(context, count: revenue.toCurrency(), title: 'Revenue'),
                    AppSizes.w(15),
                    _buildCard(context, count: ticketsSold.toString(), title: 'Tickets Sold'),
                    AppSizes.w(15),
                    _buildCard(context, count: pageVisits.toString(), title: 'Page Visits'),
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
