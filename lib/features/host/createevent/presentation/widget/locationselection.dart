import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_checkbox.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/shared/data/models/places_model.dart';
import 'package:tribe/core/shared/presentation/cubit/getplacedetails_cubit.dart';
import 'package:tribe/core/shared/presentation/cubit/getplaces_cubit.dart';
import 'package:tribe/gen/assets.gen.dart';

class LocationSelection extends StatefulWidget {
  const LocationSelection({this.selectedLocation, super.key});
  final void Function(String)? selectedLocation;

  @override
  State<LocationSelection> createState() => _LocationSelectionState();
}

class _LocationSelectionState extends State<LocationSelection> {
  final TextEditingController _searchController = TextEditingController();
  String? _selectedLocation;

  @override
  void initState() {
    super.initState();
    context.read<GetplacesCubit>().getPlaces('');
    _selectedLocation = null;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomInputField(
          controller: _searchController,
          prefixIconPath: Assets.icons.search.path,
          hintText: 'Search Location',
          onChanged: (query) => context.read<GetplacesCubit>().getPlaces(query),
        ),
        AppSizes.h(16),
        BlocBuilder<GetplacesCubit, GetplacesState>(
          builder: (context, state) {
            return state.maybeWhen(
              orElse: () => const SizedBox.shrink(),
              initial: _buildInitialState,
              loading: _buildLoadingState,
              success: _buildSuccessState,
              error: _buildErrorState,
            );
          },
        ),
        AppSizes.h(16),
        _buildActionButtons(),
      ],
    );
  }

  Widget _buildInitialState() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(Icons.location_on_outlined, size: 48, color: Colors.grey[400]),
          AppSizes.h(12),
          Text(
            'Start typing to search for locations',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600], fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: SizedBox(
          width: 70,
          height: 60,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: SpinKitThreeBounce(
              color: Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessState(List<PlacesModel> places) {
    if (places.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(Icons.location_off_outlined, size: 48, color: Colors.grey[400]),
            AppSizes.h(12),
            Text(
              'No locations found for "${_searchController.text}"',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600], fontSize: 14),
              textAlign: TextAlign.center,
            ),
            AppSizes.h(8),
            Text(
              'Try searching with different keywords',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[500], fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      itemCount: places.length,
      separatorBuilder: (context, index) => AppSizes.h(8),
      padding: EdgeInsets.zero,
      itemBuilder: (context, index) {
        final location = places[index];
        final placeId = location.placeId ?? '';
        final address = location.description ?? '';
        return CustomRipple(
          onTap: () {
            setState(() {
              _selectedLocation = placeId;
            });
          },
          child: ColoredBox(
            color: Colors.black,
            child: Row(
              children: [
                CustomCheckbox(
                  value: placeId == _selectedLocation,
                  onChanged: (value) {
                    setState(() {
                      _selectedLocation = placeId;
                    });
                  },
                ),
                AppSizes.w(8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        address,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildErrorState(String message) {
    return Container(
      padding: const EdgeInsets.all(16),

      child: Column(
        children: [
          Icon(Icons.error_outline, size: 48, color: Colors.red[400]),
          AppSizes.h(12),
          Text(
            'Something went wrong',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.red[600], fontSize: 14, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          AppSizes.h(8),
          Text(
            message,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600], fontSize: 12),
            textAlign: TextAlign.center,
          ),
          AppSizes.h(16),
          OutlinedButton.icon(
            onPressed: () {
              if (_searchController.text.isNotEmpty) {
                context.read<GetplacesCubit>().getPlaces(_searchController.text);
              }
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            onPressed: () => UiHelpers.popPage(context),
            text: 'Cancel',
            textColor: AppColor.black,
            backgroundColor: AppColor.white,
          ),
        ),
        AppSizes.w(16),
        BlocConsumer<GetplacedetailsCubit, GetplacedetailsState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () => null,
              success: (placeDetails) {
                widget.selectedLocation?.call(UiHelpers.cleanAddress(placeDetails.result?.formattedAddress ?? 'N/A'));
                UiHelpers.popPage(context);
              },
            );
          },
          builder: (context, state) {
            return Expanded(
              child: CustomButton(
                onPressed: _selectedLocation != null
                    ? () => context.read<GetplacedetailsCubit>().getPlaceDetails(_selectedLocation ?? 'N/A')
                    : null,
                text: 'Save',
                textColor: AppColor.black,
                backgroundColor: AppColor.white,
                disabled: _selectedLocation == null,
                isLoading: state.maybeWhen(orElse: () => false, loading: () => true),
              ),
            );
          },
        ),
      ],
    );
  }
}
