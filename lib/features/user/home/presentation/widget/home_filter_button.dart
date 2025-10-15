import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/filter_screen.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/gen/assets.gen.dart';

class HomeFilterButton extends StatelessWidget {
  const HomeFilterButton({super.key, this.onFilterCallBack});

  final void Function(Map<String, dynamic> filterValues)? onFilterCallBack;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showAdaptiveDialog<Map<String, dynamic>?>(
          routeSettings: const RouteSettings(name: RoutesName.radarFilterRoute),
          barrierDismissible: false,
          barrierColor: Colors.black,
          requestFocus: true,
          context: context,
          builder: (context) {
            return FilterScreen(
              startDate: DateTime.now().toIso8601String(),
              endDate: DateTime.now().add(const Duration(days: 1)).toIso8601String(),
              location: const FilterLocation(type: LocationFilterType.string, name: 'Toronto'),
              priceRangeMin: 0,
              priceRangeMax: 200,
              searchRadiusKm: 10,
            );
          },
        ).then((filter) {
          if (filter != null) {
            onFilterCallBack?.call(filter);
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.all(8),
        height: 36,
        width: 36,
        decoration: const ShapeDecoration(
          shape: CircleBorder(side: BorderSide(color: Colors.white24)),
          color: Colors.black,
        ),
        child: Assets.icons.filterFunnel.svg(width: 35, height: 35),
      ),
    );
  }
}
