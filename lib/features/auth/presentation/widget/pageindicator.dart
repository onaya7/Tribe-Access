import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';

class PageIndicator extends StatelessWidget {
  const PageIndicator({
    required this.itemCount,
    required this.currentIndex,
    super.key,
  });
  final int itemCount;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(itemCount, (index) {
        return Expanded(
          flex: index + 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 4,
            margin: EdgeInsets.only(left: index == 0 ? 0 : 3),
            decoration: BoxDecoration(
              color: currentIndex == index ? AppColor.green10 : AppColor.mGray,
              borderRadius: BorderRadius.circular(50),
            ),
          ),
        );
      }),
    );
  }
}
