import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_pagetransformer.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/custom_upgrade_alert.dart';
import 'package:tribe/core/components/customblurbg.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/services/deeplink/deeplink_service.dart';
import 'package:tribe/core/services/force_update_service/cubit/force_update_cubit.dart';
import 'package:tribe/core/services/push/pushnotification_service.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/features/user/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/user/home/presentation/widget/concerts.dart';
import 'package:tribe/features/user/home/presentation/widget/djs.dart';
import 'package:tribe/features/user/home/presentation/widget/explore.dart';
import 'package:tribe/features/user/home/presentation/widget/happennow.dart';
import 'package:tribe/features/user/home/presentation/widget/home_filter_button.dart';
import 'package:tribe/features/user/home/presentation/widget/homeappbarfilter.dart';
import 'package:tribe/features/user/home/presentation/widget/notificationicon.dart';
import 'package:tribe/features/user/home/presentation/widget/searchinputfield.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int _selectedIndex;
  late PageController _pageController;
  late ScrollController _scrollController;
  bool _showFab = true;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _pageController = PageController();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    _initializeHomeScreenServices();
  }

  void _initializeHomeScreenServices() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sl<DeepLinkService>().init();
      sl<PushNotificationService>().init();
      context.read<HomeBloc>().add(
        const GetEventWithLimitEvent(page: '1', limit: '10'),
      );
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          context.read<HomeBloc>().add(const GetNotificationCountEvent());
        }
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<ForceUpdateCubit, ForceUpdateState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () => null,
          recommended: () => CustomUpgradeAlert.show(
            context: context,
            isRequired: false,
            message:
                "New features and improvements await! We've enhanced Tribe with better performance, new events and ticketing options, and fixed several bugs. Update now for the best experience.",
          ),
          required: () => CustomUpgradeAlert.show(
            context: context,
            isRequired: true,
            message:
                'Important update required: This version is no longer supported. To continue accessing Tribe services and ensure your account security, please update to the latest version immediately.',
          ),
        );
      },
      child: CustomScaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: Assets.images.backgroundGlow.image().image,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            NestedScrollView(
              floatHeaderSlivers: true,
              controller: _scrollController,
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                    return <Widget>[
                      SliverAppBar(
                        floating: true,
                        snap: true,
                        backgroundColor: Colors.transparent,
                        flexibleSpace: FlexibleSpaceBar(
                          background: CustomBlurBg(
                            child: Container(color: Colors.transparent),
                          ),
                        ),
                        bottom: PreferredSize(
                          preferredSize: const Size.fromHeight(0),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              bottom: 10,
                            ),
                            child: Row(
                              children: [
                                BlocBuilder<HomeBloc, HomeState>(
                                  builder: (context, state) {
                                    final count = state.notificationCount;
                                    return NotificationIcon(
                                      hasNotification: count > 0,
                                    );
                                  },
                                ),
                                AppSizes.w(8),
                                HomeFilterButton(
                                  onFilterCallBack: (filterValues) {
                                    context.read<HomeBloc>().add(
                                      HomeEvent.getEventsByFilter(
                                        startDate:
                                            filterValues['startDate']
                                                as String? ??
                                            DateTime.now().toIso8601String(),
                                        endDate:
                                            filterValues['endDate']
                                                as String? ??
                                            DateTime.now().toIso8601String(),
                                        location:
                                            filterValues['location']
                                                as FilterLocation,
                                        priceRangeMax:
                                            filterValues['priceRangeMax']
                                                as double? ??
                                            1000000.0,
                                        priceRangeMin:
                                            filterValues['priceRangeMin']
                                                as double? ??
                                            0.0,
                                        searchRadiusKm:
                                            filterValues['searchRadiusKm']
                                                as double? ??
                                            10.0,
                                      ),
                                    );
                                  },
                                ),
                                AppSizes.w(8),
                                HomeAppBarFilter(
                                  selectedIndex: _selectedIndex,
                                  onChange: _onItemTapped,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ];
                  },
              body: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: CustomPageTransformer(
                  pageController: _pageController,
                  onPageChanged: _onPageChanged,
                  children: const <Widget>[
                    Explore(),
                    HappenNow(),
                    Djs(),
                    Concerts(),
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            );
          },
          child: _showFab
              ? Padding(
                  key: ValueKey<bool>(_showFab),
                  padding: const EdgeInsets.all(20),
                  child: GestureDetector(
                    onTap: () => UiHelpers.navigateToPage(
                      context,
                      RoutesName.searchRoute,
                    ),
                    child: SearchInputField(
                      prefixIconPath: Assets.icons.search.path,
                      hintText: l10n.search,
                      enabled: false,
                      fillColor: Colors.black,
                    ),
                  ),
                )
              : SizedBox.shrink(key: ValueKey<bool>(_showFab)),
        ),
      ),
    );
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection ==
        ScrollDirection.reverse) {
      if (_showFab) {
        setState(() {
          _showFab = false;
        });
      }
    } else if (_scrollController.position.userScrollDirection ==
        ScrollDirection.forward) {
      if (!_showFab) {
        setState(() {
          _showFab = true;
        });
      }
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onItemTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
    switch (index) {
      case 0:
        context.read<HomeBloc>().add(
          const GetEventWithLimitEvent(page: '1', limit: '10'),
        );
      case 1:
        context.read<HomeBloc>().add(
          GetEventWithDatesEvent(
            startDate: DateTime.now(),
            endDate: DateTime.now().add(const Duration(days: 1)),
          ),
        );
      case 2:
        context.read<HomeBloc>().add(const GetEventWithTagEvent(tag: 'DJs'));
      case 3:
        context.read<HomeBloc>().add(
          const GetEventWithTagEvent(tag: 'Concerts'),
        );
      default:
        break;
    }
  }
}
