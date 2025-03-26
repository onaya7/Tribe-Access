import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_animatedlist.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/home/presentation/widget/eventshimmer.dart';
import 'package:tribe/features/home/presentation/widget/homeeventcard.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class Explore extends StatefulWidget {
  const Explore({
    super.key,
  });

  @override
  State<Explore> createState() => _ExploreState();
}

class _ExploreState extends State<Explore> {
  late int _limit;
  late bool _isLoadingMore;
  late bool _hasMorePages;

  @override
  void initState() {
    super.initState();
    _isLoadingMore = false;
    _hasMorePages = true;
    _limit = 10;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    logger.d('Explore build');
    final l10n = context.l10n;
    return BlocConsumer<HomeBloc, HomeState>(
      buildWhen: (previous, current) =>
          current.status == HomeStatus.getEventWithLimitSuccess ||
          current.status == HomeStatus.getEventWithLimitError ||
          current.status == HomeStatus.getEventWithLimitLoading,
      listener: (context, state) {
        if (state.status == HomeStatus.getEventWithLimitError) {
          setState(() {
            _isLoadingMore = false;
          });
        } else if (state.status == HomeStatus.getEventWithLimitSuccess) {
          setState(() {
            _isLoadingMore = false;
            _hasMorePages =
                state.exploreEventModel?.metadata?.totalPages != state.exploreEventModel?.metadata?.currentPage;
          });
        }
      },
      builder: (context, state) {
        if (state.status == HomeStatus.getEventWithLimitLoading && !_isLoadingMore) {
          return const EventShimmer();
        } else if (state.exploreEventModel?.events?.isEmpty ?? true) {
          return CustomEmptyState(title: l10n.noEventRightNow);
        } else if (state.status == HomeStatus.getEventWithLimitError) {
          if (state.errorMessage.startsWith('Please')) {
            return CustomInternetError(
              title: l10n.internetError,
              useBtn: true,
              onPressed: () => _retry(),
            );
          } else {
            return CustomErrorState(
              title: l10n.getEventError,
              useBtn: true,
              onPressed: () => _retry(),
            );
          }
        }
        return CustomRefreshIndicator(
          onRefresh: () async {
            _limit = 10;
            _hasMorePages = true;
            context.read<HomeBloc>().add(GetEventWithLimitEvent(page: '1', limit: _limit.toString()));
            await context
                .read<HomeBloc>()
                .stream
                .firstWhere((state) => state.status == HomeStatus.getEventWithLimitSuccess);
          },
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              _scrollListener(notification);
              return false;
            },
            child: ListView.separated(
              padding: EdgeInsets.zero,
              physics: const ClampingScrollPhysics(),
              itemCount: (state.exploreEventModel?.events?.length ?? 0) + (_isLoadingMore ? 1 : 0),
              separatorBuilder: (context, index) => AppSizes.h(16),
              itemBuilder: (context, index) {
                if (index == state.exploreEventModel?.events?.length) {
                  return const Center(
                    child: SizedBox(
                      width: 70,
                      height: 60,
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: SpinKitThreeBounce(
                          color: AppColor.white,
                          size: 20,
                        ),
                      ),
                    ),
                  );
                }
                final event = state.exploreEventModel?.events?[index];
                return CustomAnimatedListItem(
                  position: index,
                  child: HomeEventCard(
                    imageUrls: event?.imageUrls ?? [],
                    hostImage: event?.hostImage ?? '',
                    hostName: event?.hostname ?? '',
                    address: event?.location?.placeName ?? '',
                    date: event?.date?.start ?? DateTime.now(),
                    eventName: event?.title ?? '',
                    eventDescription: event?.description ?? '',
                    onAttend: () {},
                    onMoreInfo: () => UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute,
                        pathParameters: {'eventId': event?.id ?? ''}),
                    onShare: () => UiHelpers.onShareWithResult(context, uri: 'https://flutter.dev/'),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  void _scrollListener(ScrollNotification notification) {
    if (notification.metrics.pixels >= notification.metrics.maxScrollExtent) {
      _loadMoreEvents();
    }
  }

  void _loadMoreEvents() {
    if (!_isLoadingMore && _hasMorePages) {
      setState(() {
        _isLoadingMore = true;
        _limit += 10;
      });
      context.read<HomeBloc>().add(GetEventWithLimitEvent(page: '1', limit: _limit.toString()));
    }
  }

  void _retry() {
    context.read<HomeBloc>().add(GetEventWithLimitEvent(page: '1', limit: _limit.toString()));
  }
}
