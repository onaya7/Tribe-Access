import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tribe/core/extensions/date_time_extension.dart';
import 'package:tribe/core/shared/location/presentation/widgets/radar_filter_label.dart';

class DateFilterSelector extends StatefulWidget {
  const DateFilterSelector({required this.onDateSelected, super.key});
  final void Function((DateTime start, DateTime end) dateRange) onDateSelected;

  @override
  State<DateFilterSelector> createState() => _DateFilterSelectorState();
}

class _DateFilterSelectorState extends State<DateFilterSelector> {
  late final DateTime now;
  late final ({DateTime start, DateTime end}) tonight;
  late final ({DateTime start, DateTime end}) thisWeekend;
  late final ({DateTime start, DateTime end}) thisMonth;
  late ({DateTime start, DateTime end}) selectedDateRange;

  @override
  void initState() {
    super.initState();
    now = DateTime.now();
    tonight = now.toTonight();
    thisWeekend = now.toThisWeekend();
    thisMonth = now.toThisMonth();
    selectedDateRange = tonight;
    widget.onDateSelected((selectedDateRange.start, selectedDateRange.end));
  }

  bool get isCustom =>
      !_isSameDateRange(selectedDateRange, tonight) &&
      !_isSameDateRange(selectedDateRange, thisWeekend) &&
      !_isSameDateRange(selectedDateRange, thisMonth);

  bool _isSameDateRange(
    ({DateTime start, DateTime end}) range1,
    ({DateTime start, DateTime end}) range2,
  ) {
    return range1.start.isAtSameMomentAs(range2.start) &&
        range1.end.isAtSameMomentAs(range2.end);
  }

  void _update(({DateTime start, DateTime end}) dateRange) {
    setState(() {
      selectedDateRange = dateRange;
      widget.onDateSelected((dateRange.start, dateRange.end));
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
                  FilterLabel<({DateTime start, DateTime end})>(
                    name: 'Tonight',
                    value: tonight,
                    isSelected: _isSameDateRange(selectedDateRange, tonight),
                    onTapSelect: _update,
                  ),
                  FilterLabel<({DateTime start, DateTime end})>(
                    name: 'This Weekend',
                    value: thisWeekend,
                    isSelected: _isSameDateRange(
                      selectedDateRange,
                      thisWeekend,
                    ),
                    onTapSelect: _update,
                  ),
                  FilterLabel<({DateTime start, DateTime end})>(
                    name: 'This Month',
                    value: thisMonth,
                    isSelected: _isSameDateRange(selectedDateRange, thisMonth),
                    onTapSelect: _update,
                  ),
                  FilterLabel<({DateTime start, DateTime end})>(
                    name: 'Custom',
                    value: selectedDateRange,
                    isSelected: isCustom,
                    onTap: () {
                      showDateRangePicker(
                        context: context,
                        firstDate: DateTime(now.year),
                        lastDate: now.toEndDateOfThisYear(),
                        initialDateRange: DateTimeRange(
                          start: selectedDateRange.start,
                          end: selectedDateRange.end,
                        ),
                      ).then((picked) {
                        if (picked != null) {
                          _update((start: picked.start, end: picked.end));
                        }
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
