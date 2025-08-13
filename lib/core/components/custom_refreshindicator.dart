import 'package:flutter/material.dart';

import 'package:tribe/core/constants/app_color.dart';

class CustomRefreshIndicator extends StatelessWidget {
  const CustomRefreshIndicator({
    required this.child,
    required this.onRefresh,
    this.edgeOffset = 30,
    this.displacement = 10,
    this.backgroundColor,
    super.key,
  });
  final Widget child;
  final Future<void> Function() onRefresh;
  final double? edgeOffset;
  final double? displacement;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      edgeOffset: edgeOffset ?? 30,
      displacement: displacement ?? 10,
      backgroundColor: backgroundColor ?? AppColor.white,
      color: AppColor.green10,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
