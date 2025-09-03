import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/auth/presentation/widget/pageindicator.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventstep1.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventstep2.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventstep3.dart';
import 'package:tribe/utils/logger.dart';

class HostCreateEventView extends StatefulWidget {
  const HostCreateEventView({super.key});

  @override
  State<HostCreateEventView> createState() => _HostCreateEventViewState();
}

class _HostCreateEventViewState extends State<HostCreateEventView> {
  final _pageController = PageController();
  late int _position;
  late bool _eventStep1Completed;
  late bool _eventStep2Completed;
  late bool _eventStep3Completed;
  late bool _isPaidEvent;

  @override
  void initState() {
    _position = 0;
    _eventStep1Completed = false;
    _eventStep2Completed = false;
    _eventStep3Completed = false;
    _isPaidEvent = false;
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
                  children: [
                    EventStep1(
                      formCompleted: ({required bool isCompleted}) {
                        logger.i('Step 1 completed: $isCompleted');
                        _onFormStepCompleted(1, isCompleted);
                      },
                      isPaidEvent: ({required isPaidEvent}) => setState(() {
                        _isPaidEvent = isPaidEvent;
                      }),
                    ),
                    const EventStep2(),
                    if (_isPaidEvent) const EventStep3(),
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
            PageIndicator(itemCount: _isPaidEvent ? 3 : 2, currentIndex: _position),
            AppSizes.h(15),
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  if (_position > 0)
                    Expanded(
                      child: CustomButton(text: 'Back', onPressed: _onBackPressed),
                    ),
                  AppSizes.w(10),
                  Expanded(
                    child: CustomButton(text: _buttonText(), disabled: _disabled(), onPressed: _onNextPressed),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _onFormStepCompleted(int step, bool isCompleted) {
    setState(() {
      switch (step) {
        case 1:
          _eventStep1Completed = isCompleted;
        case 2:
          _eventStep2Completed = isCompleted;
        case 3:
          _eventStep3Completed = isCompleted;
      }
    });
  }

  bool _disabled() {
    switch (_position) {
      case 0:
        return !_eventStep1Completed;
      case 1:
        return !_eventStep2Completed;
      case 2:
        return !_eventStep3Completed;
      default:
        return true;
    }
  }

  String _buttonText() {
    return _position == (_isPaidEvent ? 2 : 1) ? 'Publish Event' : 'Next';
  }

  void _onNextPressed() {
    if (_position < 2 && !_disabled()) {
      _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      // Final submission logic here
    }
  }

  void _onBackPressed() {
    if (_position > 0) {
      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }
}
