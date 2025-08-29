import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';

class StatsCard extends StatelessWidget {
  const StatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildStatCard(
              context,
              count: '89,935',
              title: 'Tickets Sold',
              analyticsCount: '10.2',
              percentageChange: '+1.01%',
            ),
            AppSizes.w(12),
            _buildStatCard(
              context,
              count: r'$12,104',
              title: 'Profit',
              analyticsCount: '3.2',
              percentageChange: '+0.3%',
            ),
          ],
        ),
        AppSizes.h(12),
        Row(
          children: [
            _buildStatCard(
              context,
              count: r'$23,985',
              title: 'Sales',
              analyticsCount: '8.2',
              percentageChange: '+0.8%',
            ),
            AppSizes.w(12),
            _buildStatCard(
              context,
              count: '175',
              title: 'Page Visits',
              analyticsCount: '3.2',
              percentageChange: '+0.3%',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String count,
    required String title,
    required String analyticsCount,
    required String percentageChange,
  }) {
    return Expanded(
      child: Container(
        height: 85,
        decoration: BoxDecoration(
          color: AppColor.black,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColor.gray10.withValues(alpha: 0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              count,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w600),
            ),
            AppSizes.h(4),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w500),
            ),
            AppSizes.h(4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Icon(Icons.north_east, size: 12, color: AppColor.green9),
                    AppSizes.w(4),
                    Text(
                      analyticsCount,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                AppSizes.w(20),
                Text(
                  '$percentageChange this week',
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w500, fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
