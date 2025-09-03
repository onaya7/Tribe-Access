import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:tribe/core/constants/app_color.dart';

class CustomToggle extends StatelessWidget {
  const CustomToggle({required this.initialValue, required this.onChanged, super.key});
  final bool initialValue;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return AdvancedSwitch(
      thumb: const SizedBox(
        width: 23,
        height: 23,
        child: Center(child: Icon(Icons.circle, size: 19, color: AppColor.white)),
      ),
      initialValue: initialValue,
      activeColor: AppColor.green10,
      inactiveColor: AppColor.grey200,
      borderRadius: const BorderRadius.all(Radius.circular(100)),
      width: 40,
      height: 23,
      onChanged: (value) => {onChanged(value as bool)},
    );
  }
}
