import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_animatedlist.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/home/data/models/event_model.dart';
import 'package:tribe/features/radar/presentation/widget/eventcard.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/widget/youreventshimmer.dart';
import 'package:tribe/l10n/l10n.dart';

class Attending extends StatelessWidget {
  const Attending({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<YoureventBloc, YourEventState>(
      listener: (context, state) {
        if (state.status == YourEventStatus.getUserEventError) {
          if (state.errorMessage.startsWith('Please')) {
            UiHelpers.showToast(context, 'error', l10n.internetError);
          } else {
            UiHelpers.showToast(context, 'error', state.errorMessage);
          }
        }
      },
      builder: (context, state) {
        if (state.status == YourEventStatus.getUserEventLoading) {
          return const YourEventShimmer();
        } else if (state.userEventModel?.isEmpty ?? true) {
          return CustomEmptyState(
            title: l10n.noEvent,
          );
        }
        final groupedEvents = _groupEventsByDate(state.userEventModel ?? []);
        return CustomRefreshIndicator(
          onRefresh: () async {
            getEvents(context);
            await context.read<YoureventBloc>().stream.firstWhere(
                  (YourEventState state) => state.status == YourEventStatus.getUserEventSuccess,
                );
          },
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 45, 16, 0),
            itemCount: groupedEvents.length,
            physics: const ClampingScrollPhysics(),
            itemBuilder: (context, index) {
              final date = groupedEvents.keys.elementAt(index);
              final eventList = groupedEvents[date] ?? [];
              return CustomAnimatedListItem(
                position: index,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      date,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    AppSizes.h(16),
                    ListView.separated(
                      itemCount: eventList.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) => AppSizes.h(16),
                      itemBuilder: (context, index) {
                        final event = eventList[index];
                        final showBadge = UiHelpers.shouldShowBadge(
                            event.date?.start ?? DateTime.now(), event.date?.end ?? DateTime.now());
                        return EventCard(
                          imgUrl: event.imageUrls?.first ?? '',
                          title: event.title ?? '',
                          event: event.location?.placeName ?? '',
                          venue: event.location?.address ?? '',
                          hostImgUrl: event.hostImage ?? '',
                          hostName: event.hostname ?? '',
                          showBadge: showBadge,
                          eventTime: UiHelpers.formatEventTime(event.date?.start ?? DateTime.now()),
                        );
                      },
                    ),
                    AppSizes.h(16),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  // This method is used to get the events
  void getEvents(BuildContext context) {
    context.read<YoureventBloc>().add(const GetUserEvent(status: 'attending'));
  }

  // This method is used to group events by date
  Map<String, List<Event>> _groupEventsByDate(List<Event> events) {
    final groupedEvents = <String, List<Event>>{};
    for (final event in events) {
      final date = UiHelpers.formatDate(event.date?.start ?? DateTime.now());
      if (groupedEvents.containsKey(date)) {
        groupedEvents[date]!.add(event);
      } else {
        groupedEvents[date] = [event];
      }
    }
    return groupedEvents;
  }
}
