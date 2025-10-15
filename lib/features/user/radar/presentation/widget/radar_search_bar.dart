import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/filter_screen.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/presentation/blocs/location_bloc/location_bloc.dart';
import 'package:tribe/gen/assets.gen.dart';

class RadarSearchBar extends StatefulWidget {
  const RadarSearchBar({
    super.key,
    this.onFilterCallBack,
    this.onLocationCallBack,
  });
  final void Function(Map<String, dynamic> filterValues)? onFilterCallBack;
  final void Function(UserLocation location)? onLocationCallBack;

  @override
  State<RadarSearchBar> createState() => _RadarSearchBarState();
}

class _RadarSearchBarState extends State<RadarSearchBar> {
  late final TextEditingController _searchLocationController;
  @override
  void initState() {
    super.initState();
    _searchLocationController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LocationBloc>(),
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            // height: 36,
            width: AppSizes.screenWidth(context) * 0.8,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white30),
            ),
            child: BlocBuilder<LocationBloc, LocationBlocState>(
              builder: (context, state) {
                return TextField(
                  controller: _searchLocationController,
                  onChanged: (value) {
                    context.read<LocationBloc>().add(
                      LocationBlocEvent.locationQueryChanged(value),
                    );
                  },
                  cursorColor: Colors.white,
                  decoration: InputDecoration(
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,

                    constraints: BoxConstraints(
                      maxHeight: 36,
                      maxWidth: AppSizes.screenWidth(context) * 0.8,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    isDense: true,
                    hintText: 'Search',
                    hintStyle: context.textTheme.labelLarge?.copyWith(
                      color: Colors.white70,
                    ),
                    border: InputBorder.none,

                    prefixIcon: const Icon(
                      CupertinoIcons.search,
                      color: Colors.white70,
                    ),
                    prefixIconConstraints: const BoxConstraints(
                      minHeight: 36,
                      minWidth: 36,
                    ),
                    suffixIconConstraints: const BoxConstraints(
                      minHeight: 36,
                      minWidth: 36,
                    ),
                    suffixIcon: IconButton(
                      color: Colors.white70,
                      splashRadius: 20,
                      tooltip: 'Filter',
                      icon: Assets.icons.filterFunnel.svg(
                        width: 24,
                        height: 24,
                      ),
                      onPressed: () {
                        showAdaptiveDialog<Map<String, dynamic>?>(
                          routeSettings: const RouteSettings(
                            name: RoutesName.radarFilterRoute,
                          ),
                          barrierDismissible: false,
                          barrierColor: Colors.black,
                          requestFocus: true,
                          context: context,
                          builder: (context) {
                            return FilterScreen(
                              startDate: DateTime.now().toIso8601String(),
                              endDate: DateTime.now()
                                  .add(const Duration(days: 1))
                                  .toIso8601String(),
                              location: const FilterLocation(
                                type: LocationFilterType.string,
                                name: 'Toronto',
                              ),
                              priceRangeMin: 0,
                              priceRangeMax: 200,
                              searchRadiusKm: 10,
                            );
                          },
                        ).then((filter) {
                          if (filter != null) {
                            widget.onFilterCallBack?.call(filter);
                          }
                        });
                      },
                    ),
                    fillColor: Colors.transparent,
                  ),
                );
              },
            ),
          ),
          BlocBuilder<LocationBloc, LocationBlocState>(
            builder: (context, state) {
              return state.map(
                noLocationsYet: (noLocationsYet) {
                  return const SizedBox.shrink();
                },
                inProgress: (_) {
                  return const SizedBox.shrink();
                },
                locationLoadSuccess: (successData) {
                  if (_searchLocationController.value.text.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Container(
                    color: Colors.black87,
                    height: 180,
                    width: AppSizes.screenWidth(context) * 0.7,
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        if (successData.locations.length - 1 != index) {
                          return const Divider();
                        }
                        return const SizedBox.shrink();
                      },
                      itemCount: successData.locations.length,
                      itemBuilder: (_, i) {
                        final loc = successData.locations[i];
                        return ListTile(
                          dense: true,
                          title: Text(
                            loc.address,
                            style: context.textTheme.labelMedium,
                          ),
                          subtitle: Text(
                            loc.city ?? '',
                            style: context.textTheme.labelSmall?.copyWith(
                              color: Colors.grey.shade300,
                            ),
                          ),
                          onTap: () {
                            _searchLocationController.clear();
                            UiHelpers.closeKeyboard(context);
                            widget.onLocationCallBack?.call(loc);
                          },
                        );
                      },
                    ),
                  );
                },
                radarLocationLoadFailure: (f) {
                  return Container(
                    color: Colors.black45,
                    width: AppSizes.screenWidth(context) * 0.7,
                    height: 150,
                    child: const Text('Error searching locations'),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
