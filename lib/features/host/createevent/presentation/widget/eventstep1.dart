import 'package:flutter/material.dart';
import 'package:flutter_multi_select_items/flutter_multi_select_items.dart';
import 'package:intl/intl.dart';
import 'package:tribe/core/components/custom_bottomsheet.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_inputfield_label.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/createevent/presentation/widget/locationselection.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/utils/validators.dart';

class EventStep1 extends StatefulWidget {
  const EventStep1({required this.formCompleted, super.key});
  final void Function({required bool isCompleted}) formCompleted;

  @override
  State<EventStep1> createState() => _EventStep1State();
}

class _EventStep1State extends State<EventStep1> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _eventnameController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();
  final FocusNode _eventnameFocusNode = FocusNode();
  final FocusNode _startDateFocusNode = FocusNode();
  final FocusNode _endDateFocusNode = FocusNode();
  final FocusNode _locationFocusNode = FocusNode();
  final FocusNode _descriptionFocusNode = FocusNode();
  final FocusNode _categoryFocusNode = FocusNode();
  final FocusNode _tagsFocusNode = FocusNode();
  late bool _isFormValid;

  @override
  void initState() {
    super.initState();
    _isFormValid = false;
  }

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _eventnameController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _eventnameFocusNode.dispose();
    _startDateFocusNode.dispose();
    _endDateFocusNode.dispose();
    _locationFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _categoryFocusNode.dispose();
    _tagsFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[
        Form(
          key: _formKey,
          child: Column(
            children: [
              const CustomInputFieldLabel(label: 'Event Name*'),
              AppSizes.h(10),
              CustomInputField(
                controller: _eventnameController,
                currentFocus: _eventnameFocusNode,
                hintText: 'My Event',
                validator: (value) => Validators.validateField('Event Name', value),
                onChanged: (p0) => checkValidity(),
              ),
              AppSizes.h(20),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        const CustomInputFieldLabel(label: 'Start Date*'),
                        AppSizes.h(10),
                        CustomInputField(
                          onTap: () async {
                            final date = await UiHelpers.datePicker(context, lastDate: DateTime(2100));
                            if (date != null) {
                              final formattedDate = DateFormat('MM/dd/yyyy').format(date);
                              _startDateController.text = formattedDate;
                              checkValidity();
                            } else {}
                          },
                          prefixIconPath: Assets.icons.calendar.path,
                          hintText: 'MM/DD/YYYY',
                          readOnly: true,
                          controller: _startDateController,
                          currentFocus: _startDateFocusNode,
                          keyboardType: TextInputType.datetime,
                          validator: (value) => Validators.validateField('Start Date', value),
                          onChanged: (p0) => checkValidity(),
                        ),
                      ],
                    ),
                  ),
                  AppSizes.w(20),
                  Expanded(
                    child: Column(
                      children: [
                        const CustomInputFieldLabel(label: 'End Date*'),
                        AppSizes.h(10),
                        CustomInputField(
                          prefixIconPath: Assets.icons.calendar.path,
                          onTap: () async {
                            final date = await UiHelpers.datePicker(context, lastDate: DateTime(2100));
                            if (date != null) {
                              final formattedDate = DateFormat('MM/dd/yyyy').format(date);
                              _endDateController.text = formattedDate;
                              checkValidity();
                            } else {}
                          },
                          hintText: 'MM/DD/YYYY',
                          readOnly: true,
                          controller: _endDateController,
                          currentFocus: _endDateFocusNode,
                          keyboardType: TextInputType.datetime,
                          validator: (value) => Validators.validateField('End Date', value),
                          onChanged: (p0) => checkValidity(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              AppSizes.h(20),
              const CustomInputFieldLabel(label: 'Location*'),
              AppSizes.h(10),
              CustomInputField(
                controller: _locationController,
                prefixIconPath: Assets.icons.sewingPin.path,
                hintText: 'Enter an address',
                readOnly: true,
                onTap: () => CustomBottomSheet.show(
                  context,
                  title: 'Location',
                  child: LocationSelection(
                    selectedLocation: (p0) {
                      _locationController.text = p0;
                      checkValidity();
                    },
                  ),
                ),
              ),
              AppSizes.h(20),
              const CustomInputFieldLabel(label: 'Description*'),
              AppSizes.h(10),
              CustomInputField(
                controller: _descriptionController,
                currentFocus: _descriptionFocusNode,
                hintText: 'Describe your event',
                validator: (value) => Validators.validateField('Description', value),
                onChanged: (p0) => checkValidity(),
                maxlines: 4,
              ),
              AppSizes.h(20),
              const CustomInputFieldLabel(label: 'Category*'),
              AppSizes.h(10),
              MultiSelectContainer(
                singleSelectedItem: true,
                itemsPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                wrapSettings: const WrapSettings(runSpacing: 10, spacing: 12),
                textStyles: MultiSelectTextStyles(
                  selectedTextStyle: const TextStyle(color: AppColor.white, fontSize: 14, fontWeight: FontWeight.w400),
                  textStyle: TextStyle(color: AppColor.gray11, fontSize: 14, fontWeight: FontWeight.w400),
                ),
                items: _buildMultiSelectItems([
                  'food',
                  'live show',
                  'art',
                  'social gathering',
                  'conference',
                  'workshop',
                  'private event',
                  'meet and great',
                  'fashion',
                  'sports',
                  'parties',
                ]),
                onChange: (allSelectedItems, selectedItem) {
                  _categoryController.text = selectedItem;
                },
              ),
              AppSizes.h(20),
              const CustomInputFieldLabel(label: 'Tags*'),
              AppSizes.h(10),
              CustomInputField(
                controller: _tagsController,
                currentFocus: _tagsFocusNode,
                hintText: 'Enter tags separated by commas',
                validator: (value) => Validators.validateField('Tags', value),
                onChanged: (p0) {
                  // final tags = p0.split(',').map((tag) => tag.trim()).where((tag) => tag.isNotEmpty).toList();
                  // logger.i('Valid tags: $tags');
                  // logger.i('All selected tags: ${_tagsController.text}');
                  checkValidity();
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<MultiSelectCard<String>> _buildMultiSelectItems(List<String> userInterests) {
    return userInterests.asMap().entries.map((entry) {
      final index = entry.key;
      final category = entry.value;
      final selectedColor = _colorOptions[index % _colorOptions.length];
      return MultiSelectCard<String>(
        decorations: MultiSelectItemDecorations(
          selectedDecoration: BoxDecoration(
            color: selectedColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: selectedColor),
          ),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColor.gray11.withValues(alpha: 0.3)),
          ),
        ),
        value: category,
        label: category,
      );
    }).toList();
  }

  final List<Color> _colorOptions = [
    AppColor.lightGreen,
    AppColor.orange,
    AppColor.skyBlue,
    AppColor.lightPurple,
    AppColor.red,
    AppColor.navyBlue,
  ];

  void checkValidity() {
    setState(() {
      _isFormValid =
          _eventnameController.text.isNotEmpty &&
          _locationController.text.isNotEmpty &&
          _descriptionController.text.isNotEmpty &&
          _categoryController.text.isNotEmpty &&
          _tagsController.text.isNotEmpty;
    });
    widget.formCompleted(isCompleted: _isFormValid);
  }
}
