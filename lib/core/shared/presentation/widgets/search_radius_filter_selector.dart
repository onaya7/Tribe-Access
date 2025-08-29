import 'package:flutter/material.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/core/helpers/radar_filter_helper.dart';

class SearchRadiusFilterSelector extends StatefulWidget {
  const SearchRadiusFilterSelector({
    required this.onSearchRadiusSelected,
    super.key,
  });
  final void Function(double? searchRadius) onSearchRadiusSelected;

  @override
  State<SearchRadiusFilterSelector> createState() =>
      _SearchRadiusFilterSelectorState();
}

class _SearchRadiusFilterSelectorState
    extends State<SearchRadiusFilterSelector> {
  late double selectedRadius;
  late List<String> _searchRadiusLabels;
  late double _minRadius;
  late double _maxRadius; // Assuming a max radius of 100km
  late int _divisions;
  @override
  void initState() {
    super.initState();
    selectedRadius = 1; // Default radius
    _searchRadiusLabels = ['5', '10', '15', '20', '25', '∞'];
    _minRadius = 0;
    _maxRadius = _searchRadiusLabels.length - 1.toDouble();
    _divisions =
        _searchRadiusLabels.length - 1; // Dividing the range into 5 parts
    widget.onSearchRadiusSelected(10);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 86,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: 8,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 6),
            child: Row(
              spacing: 5,
              children: [
                const Icon(Icons.gps_fixed_outlined, size: 24),
                Text(
                  'Search Radius (km)',
                  style: context.textTheme.titleMedium,
                ),
              ],
            ),
          ),

          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              trackHeight: 4,
              padding: EdgeInsets.zero,
              allowedInteraction: SliderInteraction.tapAndSlide,
              secondaryActiveTrackColor: Colors.white,
              showValueIndicator: ShowValueIndicator.onlyForContinuous,
              activeTickMarkColor: Colors.transparent,
              inactiveTickMarkColor: Colors.transparent,
              thumbShape: const RoundSliderThumbShape(
                enabledThumbRadius: 12,
                disabledThumbRadius: 0,
              ),
              activeTrackColor: Colors.white,
              inactiveTrackColor: Colors.white24,
              valueIndicatorColor: Colors.grey.shade800,
              valueIndicatorTextStyle: context.textTheme.labelMedium?.copyWith(
                color: Colors.white,
              ),
              thumbColor: Colors.white,
            ),
            child: Container(
              padding: const EdgeInsets.only(right: 16, left: 22),
              height: 20,
              child: Slider(
                value: selectedRadius,
                activeColor: Colors.white,
                allowedInteraction: SliderInteraction.tapAndSlide,
                min: _minRadius,
                max: _maxRadius,
                divisions: _divisions,
                onChanged: (double value) {
                  setState(() {
                    switch (value) {
                      case 0:
                        widget.onSearchRadiusSelected(5);
                      case 1:
                        widget.onSearchRadiusSelected(10);

                      case 2:
                        widget.onSearchRadiusSelected(15);

                      case 3:
                        widget.onSearchRadiusSelected(20);

                      case 4:
                        widget.onSearchRadiusSelected(25);

                      case 5:
                        widget.onSearchRadiusSelected(null);

                      default:
                        widget.onSearchRadiusSelected(10);
                    }
                    selectedRadius = value;
                  });
                },
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),

            // width: 340,
            child: Row(
              spacing: 12,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: RadarFilterHelper.modelBuilder(_searchRadiusLabels, (
                index,
                label,
              ) {
                final isSelected = index <= selectedRadius;
                final color = isSelected ? Colors.white : Colors.white24;

                return _buildLabel(
                  label: label,
                  isSelected: isSelected,
                  color: color,
                  width: 50,
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel({
    required String label,
    required bool isSelected,
    required Color color,
    required double width,
  }) {
    return SizedBox(
      width: width,
      child: Text(
        label,
        style: context.textTheme.labelSmall?.copyWith(color: color),
        textAlign: TextAlign.center,
      ),
    );
  }
}
