import 'package:flutter/material.dart';

class CustomPageTransformer extends StatelessWidget {
  const CustomPageTransformer({
    required this.pageController,
    required this.children,
    required this.onPageChanged,
    Key? key,
  }) : super(key: key);
  final PageController pageController;
  final List<Widget> children;
  final void Function(int) onPageChanged;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      physics: const NeverScrollableScrollPhysics(),
      controller: pageController,
      itemCount: children.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        return AnimatedBuilder(
          animation: pageController,
          builder: (context, child) {
            var value = 1.0;
            if (pageController.position.haveDimensions) {
              value = pageController.page! - index;
              value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
            }
            return Transform.scale(
              scale: value,
              child: children[index],
            );
          },
          child: children[index],
        );
      },
    );
  }
}
