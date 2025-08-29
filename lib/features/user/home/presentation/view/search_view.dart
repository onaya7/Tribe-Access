import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_animatedlist.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/user/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/user/home/presentation/widget/searchinputfield.dart';
import 'package:tribe/features/user/radar/presentation/widget/eventcard.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();
  late int _limit;
  late bool _isLoadingMore;
  late bool _hasMorePages;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _isLoadingMore = false;
    _hasMorePages = true;
    _limit = 10;
    _searchFocusNode.requestFocus();
    _scrollController.addListener(() {
      _scrollListener(_scrollController);
    });
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    _searchFocusNode.dispose();
    _debounce?.cancel();
  }

  void _performLocationSearch(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (value.isNotEmpty) {
        context.read<HomeBloc>().add(GetEventWithSearchEvent(search: value, page: '1', limit: _limit.toString()));
      } else {
        context.read<HomeBloc>().add(GetEventWithSearchEvent(search: '', page: '1', limit: _limit.toString()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
        child: Column(
          children: [
            SearchInputField(
              controller: _searchController,
              currentFocus: _searchFocusNode,
              prefixIconPath: Assets.icons.search.path,
              hintText: l10n.search,
              onChanged: _performLocationSearch,
            ),
            AppSizes.h(20),
            BlocConsumer<HomeBloc, HomeState>(
              listener: (context, state) {
                if (state.status == HomeStatus.getEventWithSearchError) {
                  setState(() {
                    _isLoadingMore = false;
                  });
                } else if (state.status == HomeStatus.getEventWithSearchSuccess) {
                  setState(() {
                    _isLoadingMore = false;
                    _hasMorePages = state.searchModel?.metadata?.totalPages != state.searchModel?.metadata?.currentPage;
                  });
                }
              },
              builder: (context, state) {
                if (state.status == HomeStatus.getEventWithSearchLoading) {
                  return const Loader();
                } else if (state.status == HomeStatus.getEventWithSearchSuccess) {
                  final groupedEvents = UiHelpers.groupEventsByDate(state.searchModel?.events ?? []);
                  return Expanded(
                    child: Column(
                      children: [
                        if (state.searchModel?.events?.isEmpty ?? true)
                          CustomEmptyState(
                            title: 'No results found for "${_searchController.text}"',
                            icon: Icons.search_off,
                          )
                        else
                          Expanded(
                            child: ListView.builder(
                              controller: _scrollController,
                              itemCount: groupedEvents.length,
                              physics: const ClampingScrollPhysics(),
                              itemBuilder: (context, index) {
                                if (index == state.searchModel?.events?.length) {
                                  return const Loader();
                                }
                                final date = groupedEvents.keys.elementAt(index);
                                final eventList = groupedEvents[date] ?? [];
                                return CustomAnimatedListItem(
                                  position: index,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        date,
                                        style: Theme.of(
                                          context,
                                        ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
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
                                            event.date?.start ?? DateTime.now(),
                                            event.date?.end ?? DateTime.now(),
                                          );
                                          return EventCard(
                                            imgUrl:
                                                (event.imageUrls != null && event.imageUrls!.isNotEmpty)
                                                    ? event.imageUrls!.first
                                                    : 'https://images.pexels.com/photos/1563356/pexels-photo-1563356.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                                            title: event.title ?? '',
                                            event: event.location?.placeName ?? '',
                                            venue: event.location?.address ?? '',
                                            hostImgUrl: event.hostImage ?? '',
                                            hostName: event.hostname ?? '',
                                            showBadge: showBadge,
                                            eventTime: UiHelpers.formatEventTime(event.date?.start ?? DateTime.now()),
                                            onTap:
                                                () => UiHelpers.navigateToPage(
                                                  context,
                                                  RoutesName.eventDetailsRoute,
                                                  pathParameters: {'eventId': event.id ?? ''},
                                                ),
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
                      ],
                    ),
                  );
                } else if (state.status == HomeStatus.getEventWithSearchError) {
                  if (state.errorMessage.startsWith('Please')) {
                    return Expanded(child: CustomInternetError(title: l10n.internetError));
                  } else {
                    return const Expanded(child: CustomErrorState());
                  }
                }
                return Text(
                  l10n.trySearchingForEvents,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _scrollListener(ScrollController scrollController) {
    if (scrollController.position.userScrollDirection == ScrollDirection.reverse) {
      if (_searchFocusNode.hasFocus) {
        _searchFocusNode.unfocus();
      }
    }
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent) {
      _loadMoreEvents(_searchController.text);
    }
  }

  void _loadMoreEvents(String query) {
    if (!_isLoadingMore && _hasMorePages) {
      setState(() {
        _isLoadingMore = true;
        _limit += 10;
      });
      context.read<HomeBloc>().add(GetEventWithSearchEvent(search: query, page: '1', limit: _limit.toString()));
    }
  }
}

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 70,
        height: 60,
        child: Padding(padding: EdgeInsets.all(10), child: SpinKitThreeBounce(color: AppColor.white, size: 20)),
      ),
    );
  }
}
