import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/core/shared/location/presentation/blocs/current_location_filter_cubit/current_location_filter_cubit.dart';
import 'package:tribe/core/shared/location/presentation/widgets/location_modal.dart';
import 'package:tribe/core/shared/location/presentation/widgets/radar_filter_label.dart';
import 'package:tribe/l10n/l10n.dart';

class LocationFilterSelector extends StatelessWidget {
  LocationFilterSelector({required this.onLocationSelected, super.key});
  final void Function(FilterLocation) onLocationSelected;

  final List<FilterLocation> _presetLocations = <FilterLocation>[
    // const FilterLocation(
    //   name: 'Near Me',
    //   type: LocationFilterType.coordinates,
    // ),
    const FilterLocation(
      name: 'Toronto',
      type: LocationFilterType.coordinates,
      coordinates: [43.653226, -79.383184],
    ),
    const FilterLocation(
      name: 'Vancouver',
      type: LocationFilterType.coordinates,
      coordinates: [49.282729, -123.120738],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CurrentLocationFilterCubit>()..loadCurrentLocation(),
      child:
          BlocBuilder<CurrentLocationFilterCubit, CurrentLocationFilterState>(
            builder: (context, state) {
              final cubit = context.read<CurrentLocationFilterCubit>();

              // Helper to notify parent
              if (!state.isLocating) {
                onLocationSelected(state.selected);
              }

              return SizedBox(
                height: 75,
                child: Column(
                  spacing: 15,
                  children: [
                    Row(
                      spacing: 5,
                      children: [
                        const Icon(Icons.location_on_outlined, size: 24),
                        Text('Location', style: context.textTheme.titleMedium),
                      ],
                    ),
                    SizedBox(
                      height: 36,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          spacing: 8,
                          children: [
                            // 1) Near Me
                            FilterLabel<void>(
                              name: state.isLocating
                                  ? '…'
                                  : context.l10n.nearMeText,
                              value: null,
                              isSelected:
                                  state.isLocating ||
                                  state.selected.name == 'Near Me',
                              onTap: () {
                                cubit.loadCurrentLocation().then((val) {
                                  onLocationSelected(state.selected);
                                });
                              },
                            ),

                            // 2) Preset cities
                            for (final loc in _presetLocations)
                              FilterLabel<FilterLocation>(
                                name: loc.name!,
                                value: loc,
                                isSelected:
                                    state.selected.name?.toLowerCase() ==
                                    loc.name?.toLowerCase(),
                                onTapSelect: (sel) {
                                  cubit.selectPreset(sel);
                                  onLocationSelected(state.selected);
                                },
                              ),

                            // 3) Custom
                            FilterLabel<FilterLocation>(
                              name: context.l10n.customText,
                              value: const FilterLocation(
                                name: 'Custom',
                                type: LocationFilterType.coordinates,
                              ),
                              isSelected:
                                  state.selected.type ==
                                      LocationFilterType.coordinates &&
                                  state.selected.name == 'Custom',
                              onTap: () async {
                                final coords = await showCustomLocationModal(
                                  context,
                                );
                                if (coords != null) {
                                  final custom = FilterLocation(
                                    name: coords.city,
                                    coordinates: [
                                      coords.latitude,
                                      coords.longitude,
                                    ],
                                    type: LocationFilterType.coordinates,
                                  );
                                  cubit.selectCustom(custom);
                                  onLocationSelected(state.selected);
                                }
                              },
                            ),
                          ],
                        ),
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
