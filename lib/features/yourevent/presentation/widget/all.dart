import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/radar/data/models/event_data.dart';
import 'package:tribe/features/radar/presentation/widget/eventcard.dart';

class All extends StatelessWidget {
  const All({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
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
    );
  }
}
