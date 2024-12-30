import 'package:flutter/material.dart';
import 'package:flutter_vibrate/flutter_vibrate.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/l10n/l10n.dart';

class HomeAppBarFilter extends StatefulWidget {
  const HomeAppBarFilter({
    required this.selectedIndex,
    required this.onChange,
    super.key,
  });
  final int selectedIndex;
  final void Function(int) onChange;

  @override
  State<HomeAppBarFilter> createState() => _HomeAppBarFilterState();
}

class _HomeAppBarFilterState extends State<HomeAppBarFilter> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filters = <String>[l10n.explore, l10n.happeningnow, l10n.djs, l10n.concerts];
    return Expanded(
      child: SizedBox(
        height: 38,
        child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: filters.length,
            separatorBuilder: (context, index) => AppSizes.w(8),
            itemBuilder: (context, index) {
              final isSelected = index == widget.selectedIndex;
              return GestureDetector(
                onTap: () {
                  UiHelpers.hapticFeedback(FeedbackType.medium);
                  widget.onChange(index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColor.black : AppColor.borderColor,
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(color: AppColor.grey100, width: 1),
                  ),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    filters[index],
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(),
                  ),
                ),
              );
            }),
      ),
    );
  }
}
