import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tribe/core/constants/app_size.dart';

class HomeEventShimmer extends StatelessWidget {
  const HomeEventShimmer({this.itemCount = 5, super.key});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      // baseColor: Colors.grey.shade800,
      // highlightColor: Colors.grey.shade700,
      baseColor: Colors.white24,
      highlightColor: Colors.white12,
      child: ListView.separated(
        separatorBuilder: (_, __) => const Gap(16),
        shrinkWrap: true,
        itemCount: itemCount,
        itemBuilder: (_, __) => Container(
          padding: const EdgeInsets.all(20),
          height: 153,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.white),
          child: Container(width: double.infinity, height: 20, color: Colors.white),
        ),
      ),
    );
  }
}

class HostHomeEventShimmer extends StatelessWidget {
  const HostHomeEventShimmer({this.itemCount = 5, super.key});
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
          AppSizes.h(23),
          Container(
            padding: const EdgeInsets.all(20),
            height: 153,
            width: double.infinity,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.white),
            child: Container(width: double.infinity, height: 20, color: Colors.white),
          ),
          AppSizes.h(23),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.white),
              child: Container(width: double.infinity, height: 20, color: Colors.white),
            ),
          ),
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
