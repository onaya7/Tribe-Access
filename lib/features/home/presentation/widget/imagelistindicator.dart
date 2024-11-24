import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';

class ImageListIndicator extends StatelessWidget {
  const ImageListIndicator({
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
        final size = 6.0 + (index * 1.5); // Increase size based on index
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: size,
          width: size,
          margin: EdgeInsets.only(left: index == 0 ? 0 : 7),
          decoration: BoxDecoration(
            color: currentIndex == index ? AppColor.white : AppColor.gray10,
            borderRadius: BorderRadius.circular(size / 2),
          ),
        );
      }),
    );
  }
}
