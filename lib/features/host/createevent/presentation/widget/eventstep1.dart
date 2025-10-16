import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_multi_select_items/flutter_multi_select_items.dart';
import 'package:intl/intl.dart';
import 'package:tribe/core/components/custom_bottomsheet.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_inputfield_label.dart';
import 'package:tribe/core/components/custom_toggle.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/shared/location/data/models/placesdetails_model.dart' hide Location;
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/tevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/widget/locationselection.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/utils/validators.dart';

class EventStep1 extends StatefulWidget {
  const EventStep1({required this.formCompleted, required this.isPaidEvent, super.key});
  final void Function({required bool isCompleted}) formCompleted;
  final void Function({required bool isPaidEvent}) isPaidEvent;

  @override
  State<EventStep1> createState() => _EventStep1State();
}

class _EventStep1State extends State<EventStep1> with AutomaticKeepAliveClientMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _eventnameController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();
  final TextEditingController _externalLinkController = TextEditingController();
  final FocusNode _eventnameFocusNode = FocusNode();
  final FocusNode _startDateFocusNode = FocusNode();
  final FocusNode _endDateFocusNode = FocusNode();
  final FocusNode _startTimeFocusNode = FocusNode();
  final FocusNode _endTimeFocusNode = FocusNode();
  final FocusNode _locationFocusNode = FocusNode();
  final FocusNode _descriptionFocusNode = FocusNode();
  final FocusNode _categoryFocusNode = FocusNode();
  final FocusNode _tagsFocusNode = FocusNode();
  final FocusNode _externalLinkFocusNode = FocusNode();
  late bool _isPaidEvent;
  late bool _isExternalEvent;
  late bool _isFormValid;
  late PlaceDetails _selectedLocation;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _isPaidEvent = false;
    _isExternalEvent = false;
    _isFormValid = false;
    _selectedLocation = const PlaceDetails();
  }

  @override
  void dispose() {
    _formKey.currentState?.dispose();
    _eventnameController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _tagsController.dispose();
    _externalLinkController.dispose();
    _eventnameFocusNode.dispose();
    _startDateFocusNode.dispose();
    _endDateFocusNode.dispose();
    _startTimeFocusNode.dispose();
    _endTimeFocusNode.dispose();
    _locationFocusNode.dispose();
    _descriptionFocusNode.dispose();
    _categoryFocusNode.dispose();
    _tagsFocusNode.dispose();
    _externalLinkFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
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
                        const CustomInputFieldLabel(label: 'Start Time*'),
                        AppSizes.h(10),
                        CustomInputField(
                          prefixIconPath: Assets.icons.calendar.path,
                          onTap: () async {
                            final time = await UiHelpers.timePicker(context);
                            if (time != null) {
                              final now = DateTime.now();
                              final datetime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
                              final formattedTime = DateFormat('hh:mm a').format(datetime);
                              _startTimeController.text = formattedTime;
                              checkValidity();
                            }
                          },
                          hintText: 'HH:MM AM/PM',
                          readOnly: true,
                          controller: _startTimeController,
                          currentFocus: _startTimeFocusNode,
                          validator: (value) => Validators.validateField('Start Time', value),
                          onChanged: (p0) => checkValidity(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              AppSizes.h(10),
              Row(
                children: [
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
                  AppSizes.w(20),

                  Expanded(
                    child: Column(
                      children: [
                        const CustomInputFieldLabel(label: 'End Time*'),
                        AppSizes.h(10),
                        CustomInputField(
                          onTap: () async {
                            final time = await UiHelpers.timePicker(context);
                            if (time != null) {
                              final now = DateTime.now();
                              final datetime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
                              final formattedTime = DateFormat('hh:mm a').format(datetime);
                              _endTimeController.text = formattedTime;
                              checkValidity();
                            }
                          },
                          prefixIconPath: Assets.icons.calendar.path,
                          hintText: 'HH:MM AM/PM',
                          readOnly: true,
                          controller: _endTimeController,
                          currentFocus: _endTimeFocusNode,
                          validator: (value) => Validators.validateField('End Time', value),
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
              GestureDetector(
                onTap: () => CustomBottomSheet.show(
                  context,
                  title: 'Location',
                  child: LocationSelection(
                    selectedLocation: (p0, p1) {
                      _locationController.text = p0;
                      _selectedLocation = p1;
                      checkValidity();
                    },
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: const Color(0xFF4A4A4A)),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Assets.icons.sewingPin.svg(),
                      AppSizes.w(3),
                      Expanded(
                        child: Text(
                          _locationController.text.isEmpty ? 'Enter an address' : _locationController.text,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontSize: 16,
                            height: 1,
                            color: _locationController.text.isEmpty ? Colors.grey : AppColor.white,
                          ),
                        ),
                      ),
                    ],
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
                itemsPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                wrapSettings: const WrapSettings(runSpacing: 10, spacing: 12),
                textStyles: MultiSelectTextStyles(
                  selectedTextStyle: const TextStyle(color: AppColor.white, fontSize: 12, fontWeight: FontWeight.w500),
                  textStyle: TextStyle(color: AppColor.gray11, fontSize: 12, fontWeight: FontWeight.w500),
                ),
                items: _buildMultiSelectItems([
                  '🍕 Food',
                  '🎤 Live Show',
                  '🎨 Art',
                  '👥 Social Gathering',
                  '🏢 Conference',
                  '🛠 Workshop',
                  '🎉 Private Event',
                  '🤝 Meet and Great',
                  '👗 Fashion',
                  '⚽ Sports',
                  '🎈 Parties',
                ]),
                onChange: (allSelectedItems, selectedItem) {
                  _categoryController.text = selectedItem;
                  checkValidity();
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
              AppSizes.h(20),
              if (_isExternalEvent) ...[
                const CustomInputFieldLabel(label: 'External Event Link*'),
                AppSizes.h(10),
                CustomInputField(
                  controller: _externalLinkController,
                  currentFocus: _externalLinkFocusNode,
                  hintText: 'Enter external link',
                  validator: (value) => Validators.validateField('External Link', value),
                  onChanged: (p0) => checkValidity(),
                ),
                AppSizes.h(20),
              ],
              Row(
                children: [
                  CustomToggle(
                    initialValue: _isPaidEvent,
                    onChanged: (value) {
                      setState(() {
                        _isPaidEvent = value;
                      });
                      checkValidity();
                    },
                  ),
                  AppSizes.w(10),
                  Text(
                    'Paid Event',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ],
              ),
              AppSizes.h(20),
              Row(
                children: [
                  CustomToggle(
                    initialValue: _isExternalEvent,
                    onChanged: (value) {
                      setState(() {
                        _isExternalEvent = value;
                      });
                      checkValidity();
                    },
                  ),
                  AppSizes.w(10),
                  Text(
                    'External Event',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ],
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
      final selectedColor = AppColor.colorOptions[index % AppColor.colorOptions.length];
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

  void checkValidity() {
    setState(() {
      _isFormValid =
          _eventnameController.text.isNotEmpty &&
          _startDateController.text.isNotEmpty &&
          _endDateController.text.isNotEmpty &&
          _startTimeController.text.isNotEmpty &&
          _endTimeController.text.isNotEmpty &&
          _locationController.text.isNotEmpty &&
          _descriptionController.text.isNotEmpty &&
          _categoryController.text.isNotEmpty &&
          _tagsController.text.isNotEmpty &&
          (!_isExternalEvent || _externalLinkController.text.isNotEmpty);
    });
    widget.formCompleted(isCompleted: _isFormValid);
    widget.isPaidEvent(isPaidEvent: _isPaidEvent);
    final location = Location(
      address: _locationController.text,
      placeName: _selectedLocation.result?.name ?? '',
      coordinates: [
        _selectedLocation.result?.geometry?.location?.lng ?? 0.0,
        _selectedLocation.result?.geometry?.location?.lat ?? 0.0,
      ],
      type: 'Point',
    );
    context.read<TeventCubit>().updateEventData(
      eventName: _eventnameController.text,
      startDate: _startDateController.text,
      endDate: _endDateController.text,
      startTime: _startTimeController.text,
      endTime: _endTimeController.text,
      location: location,
      description: _descriptionController.text,
      categories: String.fromCharCodes(_categoryController.text.runes.skip(1)).trimLeft().toLowerCase(),
      tags: _tagsController.text.split(',').map((tag) => tag.trim()).where((tag) => tag.isNotEmpty).toList(),
      isPaidEvent: _isPaidEvent,
      isExternalEvent: _isExternalEvent,
      externalLink: _externalLinkController.text,
      socialLinks: const SocialLinks(),
      paymentProviders: [],
      ticketsVariation: _isPaidEvent ? 'paid' : 'free',
      visibility: 'public',
      capacity: 500,
      repeats: 0,
      eventType: 'live',
      currency: 'CAD',
    );
  }
}
