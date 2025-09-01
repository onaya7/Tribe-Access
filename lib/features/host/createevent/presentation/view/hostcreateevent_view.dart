import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_bottomsheet.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_inputfield_label.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/auth/presentation/widget/pageindicator.dart';
import 'package:tribe/features/host/createevent/presentation/widget/locationselection.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/utils/logger.dart';
import 'package:tribe/utils/validators.dart';

class HostCreateEventView extends StatefulWidget {
  const HostCreateEventView({super.key});

  @override
  State<HostCreateEventView> createState() => _HostCreateEventViewState();
}

class _HostCreateEventViewState extends State<HostCreateEventView> {
  final _pageController = PageController();
  late int _position;

  @override
  void initState() {
    _position = 0;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        useLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Create Event',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  // physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    EventStep1(),
                    Center(child: Text('Page 2')),
                    Center(child: Text('Page 3')),
                  ],
                  onPageChanged: (index) {
                    setState(() {
                      _position = index;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
        child: Column(
          children: [
            PageIndicator(itemCount: 3, currentIndex: _position),
            AppSizes.h(15),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Next',
                backgroundColor: AppColor.gray12,
                onPressed: () {
                  if (_position < 2) {
                    _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                  } else {}
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EventStep1 extends StatefulWidget {
  const EventStep1({super.key});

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
  final FocusNode _eventnameFocusNode = FocusNode();
  final FocusNode _startDateFocusNode = FocusNode();
  final FocusNode _endDateFocusNode = FocusNode();
  final FocusNode _locationFocusNode = FocusNode();
  final FocusNode _descriptionFocusNode = FocusNode();
  late String? _category;
  late String? _tags;

  @override
  void initState() {
    super.initState();
    _category = null;
    _tags = null;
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
                          hintText: '10/10/1990',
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
                          hintText: '10/10/1990',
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
                      logger.i('Place Id $p0');
                      checkValidity();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void checkValidity() {}
}
