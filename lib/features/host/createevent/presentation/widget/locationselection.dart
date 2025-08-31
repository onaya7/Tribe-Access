import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_checkbox.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/gen/assets.gen.dart';

class LocationSelection extends StatefulWidget {
  const LocationSelection({this.selectedLocation, super.key});
  final void Function(String)? selectedLocation;

  @override
  State<LocationSelection> createState() => _LocationSelectionState();
}

class _LocationSelectionState extends State<LocationSelection> {
  final TextEditingController _searchController = TextEditingController();
  late List<String> _locations;
  late String? _selectedLocation;

  @override
  void initState() {
    super.initState();
    _selectedLocation = null;
    // _locations = const ['Dubai, UAE', 'New York, USA', 'London, UK'];
    _locations = [];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomInputField(
          controller: _searchController,
          prefixIconPath: Assets.icons.search.path,
          hintText: 'Search Location',
          onChanged: (p0) {},
        ),
        AppSizes.h(16),
        ListView.separated(
          shrinkWrap: true,
          itemCount: _locations.length,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => AppSizes.h(8),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            final location = _locations[index];
            return CustomRipple(
              onTap: () {
                setState(() {
                  _selectedLocation = location;
                });
              },
              child: ColoredBox(
                color: Colors.black,
                child: Row(
                  children: [
                    CustomCheckbox(
                      value: location == _selectedLocation,
                      onChanged: (value) {
                        setState(() {
                          _selectedLocation = location;
                        });
                      },
                    ),
                    AppSizes.w(8),
                    Text(
                      location,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 14),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        AppSizes.h(16),
        Row(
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
            Expanded(
              child: CustomButton(
                onPressed: () {
                  widget.selectedLocation!(_selectedLocation!);
                  UiHelpers.popPage(context);
                },
                text: 'Save',
                textColor: AppColor.black,
                backgroundColor: AppColor.white,
                disabled: _selectedLocation == null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
