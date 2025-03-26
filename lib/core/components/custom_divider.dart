import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({
    required this.height,
    this.thickness,
    this.color,
    super.key,
  });
  final double height;
  final double? thickness;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: height,
      thickness: thickness ?? 0.1,
      color: color ?? Colors.grey,
    );
  }
}
