import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class CustomBlurBg extends StatelessWidget {
  const CustomBlurBg({
    required this.child,
    Key? key,
  }) : super(key: key);
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: child,
    );
  }
}
