import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';

class PriceRangeFilterSelector extends StatefulWidget {
  const PriceRangeFilterSelector({
    required this.onPriceRangeSelected,
    super.key,
  });
  final void Function(RangeValues priceRange) onPriceRangeSelected;

  @override
  State<PriceRangeFilterSelector> createState() =>
      _PriceRangeFilterSelectorState();
}

class _PriceRangeFilterSelectorState extends State<PriceRangeFilterSelector> {
  late RangeValues selectedPriceRange;
  @override
  void initState() {
    selectedPriceRange = const RangeValues(0, 20); // Default price range
    widget.onPriceRangeSelected(selectedPriceRange);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 74,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Row(
              children: [
                const Icon(CupertinoIcons.money_dollar_circle, size: 24),
                const SizedBox(width: 5),
                Text('Price Range', style: context.textTheme.titleMedium),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              padding: EdgeInsets.zero,

              trackHeight: 4,
              showValueIndicator: ShowValueIndicator.always,
              mouseCursor: const WidgetStatePropertyAll(
                SystemMouseCursors.move,
              ),
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 8,
                disabledThumbRadius: 8,
              ),
              valueIndicatorColor: Colors.grey.shade800,
              valueIndicatorTextStyle: context.textTheme.bodyMedium?.copyWith(
                color: Colors.white,
              ),
              valueIndicatorShape: SliderComponentShape.noOverlay,
              rangeValueIndicatorShape:
                  const RectangularRangeSliderValueIndicatorShape(),
              disabledThumbColor: Colors.white,
              activeTrackColor: Colors.white,
              secondaryActiveTrackColor: Colors.white,
              inactiveTrackColor: Colors.white24,
              activeTickMarkColor: Colors.transparent,
              inactiveTickMarkColor: Colors.transparent,
              thumbColor: Colors.white,
            ),
            child: SizedBox(
              // color: Colors.amber,
              // padding: const EdgeInsets.only(right: 12),
              height: 36,
              child: RangeSlider(
                values: selectedPriceRange,
                max: 50, // Assuming a max price of 50$
                divisions: 50, // Dividing the range into 50 parts
                labels: RangeLabels(
                  '\$${selectedPriceRange.start.toStringAsFixed(0)}',
                  '\$${selectedPriceRange.end.toStringAsFixed(0)}',
                ),

                onChanged: (RangeValues values) {
                  setState(() {
                    selectedPriceRange = values;
                  });
                  widget.onPriceRangeSelected(values);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
