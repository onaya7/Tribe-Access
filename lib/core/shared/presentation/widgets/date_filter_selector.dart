import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tribe/core/extensions/date_time_extension.dart';
import 'package:tribe/core/shared/presentation/widgets/radar_filter_label.dart';

class DateFilterSelector extends StatefulWidget {
  const DateFilterSelector({required this.onDateSelected, super.key});
  final void Function(DateTime date) onDateSelected;

  @override
  State<DateFilterSelector> createState() => _DateFilterSelectorState();
}

class _DateFilterSelectorState extends State<DateFilterSelector> {
  late final DateTime now;
  late final DateTime tonight;
  late final DateTime thisWeekend;
  late final DateTime thisMonth;

  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    now = DateTime.now();
    tonight = now.toTonight();
    thisWeekend = now.toThisWeekend();
    thisMonth = now.toThisMonth();
    selectedDate = tonight;
    widget.onDateSelected(selectedDate);
  }

  bool get isCustom =>
      !selectedDate.isAtSameMomentAs(tonight) &&
      !selectedDate.isAtSameMomentAs(thisWeekend) &&
      !selectedDate.isAtSameMomentAs(thisMonth);

  void _update(DateTime date) {
    setState(() {
      selectedDate = date;
      widget.onDateSelected(date);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75,
      child: Column(
        spacing: 15,
        children: [
          Row(
            spacing: 5,
            children: [
              const Icon(CupertinoIcons.calendar, size: 24),
              Text('Date', style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
          SizedBox(
            height: 36,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 8,
                children: [
                  FilterLabel<DateTime>(
                    name: 'Tonight',
                    value: tonight,
                    isSelected: selectedDate.isAtSameMomentAs(tonight),
                    onTapSelect: _update,
                  ),
                  FilterLabel<DateTime>(
                    name: 'This Weekend',
                    value: thisWeekend,
                    isSelected: selectedDate.isAtSameMomentAs(thisWeekend),
                    onTapSelect: _update,
                  ),
                  FilterLabel<DateTime>(
                    name: 'This Month',
                    value: thisMonth,
                    isSelected: selectedDate.isAtSameMomentAs(thisMonth),
                    onTapSelect: _update,
                  ),
                  FilterLabel<DateTime>(
                    name: 'Custom',
                    value: selectedDate,
                    isSelected: isCustom,
                    onTap: () {
                      showDatePicker(
                        context: context,
                        firstDate: DateTime(now.year),
                        lastDate: now.toEndDateOfThisYear(),
                        initialDate: selectedDate,
                      ).then((picked) {
                        if (picked != null) _update(picked);
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
