import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_animatedlist.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/radar/presentation/widget/eventcard.dart';
import 'package:tribe/features/yourevent/data/models/userevent_model.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/widget/youreventshimmer.dart';
import 'package:tribe/l10n/l10n.dart';

class All extends StatelessWidget {
  const All({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<YoureventBloc, YourEventState>(
      buildWhen: (previous, current) =>
          current.status == YourEventStatus.getUserEventLoading ||
          current.status == YourEventStatus.getUserEventError ||
          current.status == YourEventStatus.getUserEventSuccess,
      builder: (context, state) {
        if (state.status == YourEventStatus.getUserEventLoading) {
          return const YourEventShimmer();
        } else if (state.status == YourEventStatus.getUserEventError) {
          if (state.errorMessage.startsWith('Please')) {
            return CustomInternetError(
              title: l10n.internetError,
              useBtn: true,
              onPressed: () => getEvents(context),
            );
          } else {
            return CustomErrorState(
              title: l10n.getEventError,
              useBtn: true,
              onPressed: () => getEvents(context),
            );
          }
        }
        final groupedEvents = _groupEventsByDate(state.userEventModel ?? []);
        return Column(
          children: [
            if (groupedEvents.isEmpty)
              Expanded(
                child: CustomEmptyState(
                  title: l10n.noEvent,
                  useBtn: true,
                  onPressed: () => getEvents(context),
                ),
              )
            else
              Expanded(
                child: CustomRefreshIndicator(
                  onRefresh: () async {
                    getEvents(context);
                    await context.read<YoureventBloc>().stream.firstWhere(
                          (YourEventState state) => state.status == YourEventStatus.getUserEventSuccess,
                        );
                  },
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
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
                                final event = eventList[index].event;
                                final showBadge = UiHelpers.shouldShowBadge(
                                    event?.date?.start ?? DateTime.now(), event?.date?.end ?? DateTime.now());
                                return EventCard(
                                  imgUrl: event?.imageUrls?.firstOrNull ?? '',
                                  title: event?.title ?? '',
                                  event: event?.location?.placeName ?? '',
                                  venue: event?.location?.address ?? '',
                                  hostImgUrl: event?.hostImage ?? '',
                                  hostName: event?.hostname ?? '',
                                  showBadge: showBadge,
                                  eventTime: UiHelpers.formatEventTime(event?.date?.start ?? DateTime.now()),
                                  onTap: () => UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute,
                                      pathParameters: {'eventId': event?.id ?? ''}),
                                );
                              },
                            ),
                            AppSizes.h(16),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  // This method is used to get the events
  void getEvents(BuildContext context) {
    context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
  }

  // This method is used to group events by date
  Map<String, List<UserEventModel>> _groupEventsByDate(List<UserEventModel> events) {
    final groupedEvents = <String, List<UserEventModel>>{};
    for (final event in events) {
      final date = UiHelpers.formatDate(event.event?.date?.start ?? DateTime.now());
      if (groupedEvents.containsKey(date)) {
        groupedEvents[date]!.add(event);
      } else {
        groupedEvents[date] = [event];
      }
    }
    return groupedEvents;
  }
}
