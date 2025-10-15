import 'package:flutter/material.dart';

class FilterLabel<T> extends StatelessWidget {
  const FilterLabel({
    required this.name,
    required this.value,
    required this.isSelected,
    this.onTapSelect,
    this.onTap,
    super.key,
  });

  final String name;
  final T value;
  final bool isSelected;
  final void Function(T value)? onTapSelect;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        onTapSelect?.call(value);
        onTap?.call();
      },
      borderRadius: BorderRadius.circular(30),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.transparent : Colors.white24,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white38, width: 0.8),
        ),
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        child: Text(
          name,
          style: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
