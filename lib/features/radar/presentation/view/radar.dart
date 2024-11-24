import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/radar/data/models/event_data.dart';
import 'package:tribe/features/radar/presentation/widget/eventcard.dart';
import 'package:tribe/gen/assets.gen.dart';

class Radar extends StatelessWidget {
  const Radar({super.key});

  @override
  Widget build(BuildContext context) {
    final hasActiveEvents = _hasActiveEvents();

    return CustomScaffold(
      appBar: hasActiveEvents
          ? null
          : const CustomAppBar(
              backgroundColor: Colors.transparent,
            ),
      body: Stack(
        children: [
          if (hasActiveEvents)
            Container(
              constraints: const BoxConstraints.expand(height: 400),
              child: Assets.images.map.image(
                fit: BoxFit.cover,
              ),
            ),
          if (hasActiveEvents)
            const CustomAppBar(
              backgroundColor: Colors.transparent,
            ),
          Positioned(
            top: hasActiveEvents ? 350 : 0,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: AppColor.black,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 28, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: events.length,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          final eventModel = events[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                UiHelpers.formatDate(eventModel.date ?? DateTime.now()),
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              AppSizes.h(16),
                              ListView.separated(
                                itemCount: eventModel.events?.length ?? 0,
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) => AppSizes.h(16),
                                itemBuilder: (context, index) {
                                  final event = eventModel.events?[index];
                                  final showBadge = UiHelpers.shouldShowBadge(event?.eventTime ?? DateTime.now());
                                  return EventCard(
                                    imgUrl: event?.imgUrl ?? '',
                                    title: event?.title ?? '',
                                    event: event?.event ?? '',
                                    venue: event?.venue ?? '',
                                    hostImgUrl: event?.hostImgUrl ?? '',
                                    hostName: event?.hostName ?? '',
                                    showBadge: showBadge,
                                    eventTime: UiHelpers.formatEventTime(event?.eventTime ?? DateTime.now()),
                                  );
                                },
                              ),
                              AppSizes.h(16),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _hasActiveEvents() {
    final now = DateTime.now();
    return events
        .any((eventModel) => eventModel.events?.any((event) => event.eventTime?.isAfter(now) ?? false) ?? false);
  }
}
