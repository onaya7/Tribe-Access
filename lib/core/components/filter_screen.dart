import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/shared/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/presentation/widgets/date_filter_selector.dart';
import 'package:tribe/core/shared/presentation/widgets/location_filter_selector.dart';
import 'package:tribe/core/shared/presentation/widgets/price_range_filter_selector.dart';
import 'package:tribe/core/shared/presentation/widgets/search_radius_filter_selector.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({
    required this.date,
    required this.location,
    required this.priceRangeMin,
    required this.priceRangeMax,
    required this.searchRadiusKm,
    super.key,
  });

  final String date;
  final FilterLocation location;
  final double priceRangeMin;
  final double priceRangeMax;
  final double searchRadiusKm;

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  late Map<String, dynamic> filter;

  @override
  void initState() {
    super.initState();
    filter = {
      'date': widget.date,
      'location': widget.location,
      'priceRangeMin': widget.priceRangeMin,
      'priceRangeMax': widget.priceRangeMax,
      'searchRadius': widget.searchRadiusKm,
    };
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: CustomAppBar(
        title: Text('Filter Events', style: context.textTheme.titleLarge),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: OutlinedButton(
            onPressed: () => UiHelpers.popPage(context, filter),
            style: OutlinedButton.styleFrom(
              fixedSize: const Size(340, 36),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'Apply Filters',
              style: context.textTheme.titleMedium?.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          constraints.constrainDimensions(393, 852);

          return SingleChildScrollView(
            child: Column(
              children: [
                AppSizes.h(12),
                Container(
                  padding: const EdgeInsets.only(left: 12),
                  height: 470,
                  child: Column(
                    spacing: 53,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DateFilterSelector(
                        onDateSelected: (date) {
                          filter['date'] = date.toUtc().toIso8601String();
                        },
                      ),

                      LocationFilterSelector(
                        onLocationSelected: (location) {
                          filter['location'] = location;
                        },
                      ),

                      PriceRangeFilterSelector(
                        onPriceRangeSelected: (priceRange) {
                          filter['priceRangeMin'] = priceRange.start;
                          filter['priceRangeMax'] = priceRange.end;
                        },
                      ),
                      SearchRadiusFilterSelector(
                        onSearchRadiusSelected: (radius) {
                          filter['searchRadiusKm'] = radius;
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
