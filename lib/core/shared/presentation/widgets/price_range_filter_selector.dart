import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/core/helpers/radar_filter_helper.dart';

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
  late List<String> _priceLabels;

  @override
  void initState() {
    selectedPriceRange = const RangeValues(0, 20); // Default range from 0 to 20
    _priceLabels = ['0', '∞'];
    // Initialize with safe values (no infinity in initialization)
    widget.onPriceRangeSelected(
      RangeValues(
        selectedPriceRange.start, // Start value (0)
        selectedPriceRange.end, // End value (20)
      ),
    );
    super.initState();
  }

  // Map slider index to actual price value
  double _mapIndexToValue(double index) {
    if (index > 1000000) {
      return -1; // Use -1 as infinity marker instead of double.infinity
    }
    return index; // Direct mapping for values 0-1M
  }

  // Format price for display in labels
  String _formatPriceLabel(double value) {
    if (value < 0 || value > 1000000) return '∞'; // Handle infinity marker
    if (value == 1000000) return '1M';
    if (value >= 1000) return '\$${(value / 1000).toStringAsFixed(0)}K';
    if (value == 0) return r'$0';
    return '\$${value.toStringAsFixed(0)}';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120, // Increased height to accommodate labels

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
              showValueIndicator: selectedPriceRange.end > 1000000
                  ? ShowValueIndicator.never
                  : ShowValueIndicator.onlyForContinuous, // Hide indicator when beyond 1M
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
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              height: 36,
              child: RangeSlider(
                values: selectedPriceRange,
                max: 1000050, // 1M + extra for infinity
                divisions: 100005, // Better granularity for steps of 10
                labels: selectedPriceRange.end > 1000000
                    ? null // Hide labels when end goes beyond 1M
                    : RangeLabels(
                        _formatPriceLabel(selectedPriceRange.start),
                        _formatPriceLabel(selectedPriceRange.end),
                      ),
                onChanged: (RangeValues values) {
                  // Round to nearest 10
                  final roundedStart = (values.start / 10).round() * 10.0;
                  var roundedEnd = (values.end / 10).round() * 10.0;

                  // If end value goes beyond 1M, set to infinity marker
                  if (roundedEnd > 1000000) {
                    roundedEnd = 1000050; // Infinity marker
                  }

                  final newValues = RangeValues(roundedStart, roundedEnd);

                  setState(() {
                    selectedPriceRange = newValues;
                  });

                  // Send back the actual values with proper infinity handling
                  final mappedStart = _mapIndexToValue(newValues.start);
                  final mappedEnd = _mapIndexToValue(newValues.end);

                  widget.onPriceRangeSelected(
                    RangeValues(mappedStart, mappedEnd),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Price labels
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildPriceLabel(
                  width: 50,
                  label: _priceLabels[0],
                  color: selectedPriceRange.start == 0
                      ? Colors.white
                      : Colors.white54,
                ),
                const Spacer(flex: 5),
                ...RadarFilterHelper.modelBuilder(_priceLabels, (index, label) {
                  Color color;
                  // Determine if this label position is within the selected range
                  if (index == 0) {
                    // "0" label - active if start is 0
                    return const SizedBox.shrink();
                  } else if (index == 1) {
                    // "1M" label - active if end reaches 1M
                    color = selectedPriceRange.end >= 1000000
                        ? Colors.white
                        : Colors.white54;
                  } else {
                    // "∞" label - active if end goes beyond 1M
                    color = selectedPriceRange.end > 1000000
                        ? Colors.white
                        : Colors.white54;
                  }

                  return _buildPriceLabel(
                    label: label,
                    color: color,
                    width: 20,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceLabel({
    required String label,
    required Color color,
    required double width,
  }) {
    return SizedBox(
      width: width,
      child: Text(
        label,
        style: context.textTheme.labelMedium?.copyWith(color: color),
        textAlign: TextAlign.center,
      ),
    );
  }
}
