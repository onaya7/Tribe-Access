import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tribe/core/constants/app_size.dart';

class ManageEventShimmer extends StatelessWidget {
  const ManageEventShimmer({this.itemCount = 5, super.key});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white24,
      highlightColor: Colors.white12,
      child: Column(
        children: [
          Row(children: [_buildStatCard(), AppSizes.w(12), _buildStatCard()]),
          AppSizes.h(12),
          Row(children: [_buildStatCard(), AppSizes.w(12), _buildStatCard()]),
        ],
      ),
    );
  }

  Widget _buildStatCard() {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        height: 80,
        width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
        child: Container(width: double.infinity, height: 20, color: Colors.white),
      ),
    );
  }
}
