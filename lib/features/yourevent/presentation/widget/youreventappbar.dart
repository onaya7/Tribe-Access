import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/yourevent/presentation/widget/eventappbarfilter.dart';
import 'package:tribe/l10n/l10n.dart';

class YourEventAppBar extends StatefulWidget implements PreferredSizeWidget {
  const YourEventAppBar({required this.selectedIndex, required this.onChange, super.key});
  final int selectedIndex;
  final void Function({required int index}) onChange;

  @override
  State<YourEventAppBar> createState() => _YourEventAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

class _YourEventAppBarState extends State<YourEventAppBar> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 0, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.yourEvents,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          AppSizes.h(16),
          Row(
            children: [
              EventAppBarFilter(
                selectedIndex: widget.selectedIndex,
                onChange: (index) {
                  setState(() {
                    widget.onChange(index: index);
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
