// presentation/page/location_modal.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/extensions/build_context_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/shared/location/domain/entities/user_location.dart';
import 'package:tribe/core/shared/location/presentation/blocs/get_cities/get_cities_cubit.dart';

Future<UserLocation?> showCustomLocationModal(BuildContext context) {
  return showModalBottomSheet<UserLocation>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.black,
    barrierColor: Colors.white12,
    useRootNavigator: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => BlocProvider(
      create: (context) => sl<GetCitiesCubit>(),

      child: const LocationModalContent(),
    ),
  );
}

class LocationModalContent extends StatefulWidget {
  const LocationModalContent({super.key});

  @override
  State<LocationModalContent> createState() => _LocationModalContentState();
}

class _LocationModalContentState extends State<LocationModalContent> {
  // late final TextEditingController _controller;
  late UserLocation cityLocation;
  @override
  void initState() {
    // _controller = TextEditingController();
    context.read<GetCitiesCubit>().getCities();
    cityLocation = UserLocation.empty();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Container(
          //   alignment: Alignment.center,
          //   // height: 36,
          //   width: AppSizes.screenWidth(context) * 0.9,
          //   padding: EdgeInsets.zero,
          //   decoration: BoxDecoration(
          //     color: Colors.grey.shade900,
          //     borderRadius: BorderRadius.circular(30),
          //   ),
          //   child: TextFormField(
          //     controller: _controller,
          //     onChanged: (q) => context.read<LocationBloc>().add(
          //       LocationBlocEvent.locationQueryChanged(q),
          //     ),
          //     decoration: InputDecoration(
          //       constraints: BoxConstraints(
          //         maxHeight: 50,
          //         maxWidth: AppSizes.screenWidth(context) * 0.8,
          //       ),
          //       contentPadding: const EdgeInsets.symmetric(
          //         horizontal: 8,
          //         vertical: 8,
          //       ),
          //       isDense: true,
          //       hintText: 'Search location ...',
          //       hintStyle: context.textTheme.labelLarge?.copyWith(
          //         color: Colors.white70,
          //       ),
          //       enabledBorder: InputBorder.none,
          //       focusedBorder: InputBorder.none,
          //       border: InputBorder.none,
          //       prefixIcon: const Icon(
          //         CupertinoIcons.search,
          //         color: Colors.white70,
          //       ),
          //       prefixIconConstraints: const BoxConstraints(
          //         minHeight: 36,
          //         minWidth: 36,
          //       ),
          //       suffixIconConstraints: const BoxConstraints(
          //         minHeight: 36,
          //         minWidth: 36,
          //       ),
          //       fillColor: Colors.transparent,
          //       focusColor: Colors.transparent,
          //     ),
          //   ),
          // ),
          Text(
            'Select your city',
            style: context.textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 300,
            child: BlocBuilder<GetCitiesCubit, GetCitiesState>(
              builder: (context, state) {
                return state.map(
                  empty: (noLocationsYet) {
                    return const Center(
                      child: Text('No cities supported for this country'),
                    );
                  },
                  searching: (_) {
                    return const Center(child: CircularProgressIndicator());
                  },
                  found: (foundCities) {
                    return ListView.builder(
                      // separatorBuilder: (context, index) {
                      //   if (foundCities.cities.length - 1 != index) {
                      //     return const Divider();
                      //   }
                      //   return const SizedBox.shrink();
                      // },
                      itemCount: foundCities.cities.length,
                      itemBuilder: (_, i) {
                        final loc = foundCities.cities[i];
                        return ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2),
                            side: BorderSide(
                              color: cityLocation.city == loc.city
                                  ? Colors.white12
                                  : Colors.transparent,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                          ),
                          dense: true,
                          selected: cityLocation.city == loc.city,
                          selectedTileColor: Colors.grey.shade300,
                          title: Text(
                            loc.city!,
                            style: context.textTheme.labelMedium?.copyWith(
                              color:
                                  cityLocation.city?.toLowerCase() ==
                                      loc.city?.toLowerCase()
                                  ? Colors.black
                                  : Colors.grey.shade300,
                            ),
                          ),
                          textColor:
                              cityLocation.city?.toLowerCase() ==
                                  loc.city?.toLowerCase()
                              ? Colors.black
                              : Colors.grey.shade300,
                          trailing: Text(
                            loc.country ?? 'canada',

                            style: context.textTheme.labelSmall?.copyWith(
                              color:
                                  cityLocation.city?.toLowerCase() ==
                                      loc.city?.toLowerCase()
                                  ? Colors.black
                                  : Colors.grey.shade300,
                            ),
                          ),
                          onTap: () {
                            // UiHelpers.closeKeyboard(context);
                            setState(() {
                              cityLocation = loc;
                            });
                          },
                        );
                      },
                    );
                  },
                  failedSearch: (f) {
                    return const Center(child: Text('Error searching cities'));
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                UiHelpers.popPage(context, cityLocation);
              },
              child: const Text('Save Changes'),
            ),
          ),
        ],
      ),
    );
  }
}
