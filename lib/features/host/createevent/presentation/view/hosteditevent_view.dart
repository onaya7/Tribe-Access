// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/shared/loading/presentation/cubit/loading_cubit.dart';
import 'package:tribe/features/auth/presentation/widget/pageindicator.dart';
import 'package:tribe/features/host/createevent/data/models/event_request_model.dart';
import 'package:tribe/features/host/createevent/data/models/eventstate_model.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/editevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/publishevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/tevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/uploadeventimage_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/widget/editeventstep1.dart';
import 'package:tribe/features/host/createevent/presentation/widget/event_states.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventstep2.dart';
import 'package:tribe/features/host/createevent/presentation/widget/eventstep3.dart';
import 'package:tribe/utils/logger.dart';

class HostEditEventView extends StatefulWidget {
  const HostEditEventView({required this.eventId, super.key});

  final String eventId;

  @override
  State<HostEditEventView> createState() => _HostEditEventViewState();
}

class _HostEditEventViewState extends State<HostEditEventView> {
  final _pageController = PageController();
  late int _position;
  late bool _eventStep1Completed;
  late bool _eventStep2Completed;
  late bool _eventStep3Completed;
  late bool _isPaidEvent;
  late EventstateModel? _eventData;

  @override
  void initState() {
    _position = 0;
    _eventStep1Completed = false;
    _eventStep2Completed = false;
    _eventStep3Completed = false;
    _isPaidEvent = false;
    _eventData = null;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<EditeventCubit, EditeventState>(
          listener: (context, state) {
            state.maybeWhen(
              orElse: () => null,
              success: (data) {
                context.read<TeventCubit>().updateEventId(data.id ?? '');
                context.read<UploadeventimageCubit>().updateEventImage(eventId: data.id ?? '');
                _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
              },
              error: (message) => UiHelpers.showToast(context, 'error', message),
            );
          },
        ),
        BlocListener<TeventCubit, TeventState>(
          listenWhen: (previous, current) => current.maybeWhen(orElse: () => false, updateState: (data) => true),
          listener: (context, state) {
            state.maybeWhen(orElse: () {}, updateState: (data) => {_eventData = data});
          },
        ),
        BlocListener<PublisheventCubit, PublisheventState>(
          listener: (context, state) {
            state.maybeWhen(
              loading: () => context.read<LoadingCubit>().show(),
              orElse: () {},
              success: () {
                _pageController.jumpToPage(0);
                context.read<LoadingCubit>().hide();
                UiHelpers.navigateToPage(
                  context,
                  RoutesName.eventStateRoute,
                  extra: {'status': EventStatus.created.name, 'id': _eventData?.id ?? ''},
                );
              },
              error: (message) {
                context.read<LoadingCubit>().hide();
                UiHelpers.navigateToPage(
                  context,
                  RoutesName.eventStateRoute,
                  extra: {'status': EventStatus.failed.name, 'id': _eventData?.id ?? ''},
                );
              },
            );
          },
        ),
      ],
      child: CustomScaffold(
        extendBodyBehindAppBar: true,
        appBar: CustomAppBar(
          backgroundColor: Colors.transparent,
          useLeading: false,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Edit Event',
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
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      EditEventStep1(
                        formCompleted: ({required bool isCompleted}) {
                          logger.i('Step 1 completed: $isCompleted');
                          _onFormStepCompleted(1, isCompleted);
                        },
                        isPaidEvent: ({required isPaidEvent}) => setState(() {
                          _isPaidEvent = isPaidEvent;
                        }),
                      ),
                      EventStep2(
                        formCompleted: ({required bool isCompleted}) {
                          logger.i('Step 2 completed: $isCompleted');
                          _onFormStepCompleted(2, isCompleted);
                        },
                      ),
                      if (_isPaidEvent)
                        EventStep3(
                          formCompleted: ({required bool isCompleted}) {
                            logger.i('Step 3 completed: $isCompleted');
                            _onFormStepCompleted(3, isCompleted);
                          },
                        ),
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
        bottomNavigationBar: SafeArea(
          child: Container(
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
                        child: CustomButton(
                          text: _buttonText(),
                          disabled: _disabled(),
                          onPressed: _onNextPressed,
                          isLoading: _isLoading(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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

  bool _isLoading() {
    return switch (_position) {
      0 => context.watch<EditeventCubit>().state.maybeWhen(orElse: () => false, loading: () => true),
      1 => context.watch<PublisheventCubit>().state.maybeWhen(orElse: () => false, loading: () => true),
      2 => context.watch<PublisheventCubit>().state.maybeWhen(orElse: () => false, loading: () => true),
      _ => false,
    };
  }

  Future<void> _onNextPressed() async {
    final isLastStep = _position == (_isPaidEvent ? 2 : 1);

    if (!isLastStep && !_disabled()) {
      // Page 0: Create Event
      if (_position == 0) {
        final data = _eventData;
        final user = await sl<LocalDataStorage>().getUserDetails();
        final apiRequestData = EventRequestModel(
          title: data?.eventName ?? '',
          description: data?.description ?? '',
          isExternalEvent: data?.isExternalEvent ?? false,
          hostname: user.name ?? '',
          hostNumber: user.phone ?? '',
          hostEmailAddress: user.email ?? '',
          date: Date(
            start: combineDateAndTime(date: data?.startDate ?? '', time: data?.startTime ?? ''),
            end: combineDateAndTime(date: data?.endDate ?? '', time: data?.endTime ?? ''),
          ),
          location: data?.location ?? const Location(),
          tags: data?.tags ?? [],
          capacity: 500,
          visibility: data?.visibility ?? '',
          socialLinks: data?.socialLinks ?? const SocialLinks(),
          paymentProviders: data?.paymentProviders ?? const [],
          eventType: data?.eventType ?? 'live',
          repeats: data?.repeats ?? 0,
          category: data?.categories ?? '',
          currency: data?.currency ?? '',
          ticketsVariation: data?.ticketsVariation ?? '',
        );

        await context.read<EditeventCubit>().editEvent(eventId: widget.eventId, body: apiRequestData);
      }
      // Page 1: Upload Event (only if not last step)
      else if (_position == 1 && !isLastStep) {
        await _pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
      }
    } else if (isLastStep && !_disabled()) {
      // Page 1 or 2: Publish Event
      final eventId = _eventData?.id ?? '';
      if (eventId.isNotEmpty) {
        await context.read<PublisheventCubit>().publishEvent(eventId: eventId);
      }
    }
  }

  void _onBackPressed() {
    if (_position > 0) {
      _pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  DateTime? combineDateAndTime({required String date, required String time}) {
    try {
      if (date.isEmpty || time.isEmpty) {
        throw const FormatException('Date or time string is empty');
      }
      final dateFormat = DateFormat('MM/dd/yyyy');
      final timeFormat = DateFormat('hh:mm a');
      final parsedDate = dateFormat.parse(date);
      final parsedTime = timeFormat.parse(time);
      // Combine date and time
      return DateTime(parsedDate.year, parsedDate.month, parsedDate.day, parsedTime.hour, parsedTime.minute);
    } catch (e, stack) {
      logger.e('Failed to combine date and time: $e\n$stack');
      return null;
    }
  }
}
