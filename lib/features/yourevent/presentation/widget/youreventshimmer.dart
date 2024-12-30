import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shimmer/shimmer.dart';

class YourEventShimmer extends StatelessWidget {
  const YourEventShimmer({
    this.itemCount = 10,
    super.key,
  });
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      // baseColor: Colors.grey.shade800,
      // highlightColor: Colors.grey.shade700,
      baseColor: Colors.white24,
      highlightColor: Colors.white12,
      child: ListView.separated(
          // padding: const EdgeInsets.fromLTRB(16, 45, 16, 0),
          separatorBuilder: (_, __) => const Gap(16),
          shrinkWrap: true,
          itemCount: itemCount,
          itemBuilder: (_, __) => Container(
                padding: const EdgeInsets.all(20),
                height: 153,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Container(
                  width: double.infinity,
                  height: 20,
                  color: Colors.white,
                ),
              )),
    );
  }
}
