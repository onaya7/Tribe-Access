import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customstate_widgets.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/home/presentation/widget/hometile.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/features/host/yourevent/presentation/cubit/geteventstats_cubit.dart';
import 'package:tribe/features/host/yourevent/presentation/widget/manageevent_shimmer.dart';
import 'package:tribe/features/host/yourevent/presentation/widget/statcard.dart';
import 'package:tribe/gen/assets.gen.dart';

class ManageEventView extends StatefulWidget {
  const ManageEventView({
    required this.eventId,
    required this.eventName,
    required this.eventLocation,
    required this.eventImgUrl,
    super.key,
  });
  final String eventId;
  final String eventName;
  final String eventLocation;
  final String eventImgUrl;

  @override
  State<ManageEventView> createState() => _ManageEventViewState();
}

class _ManageEventViewState extends State<ManageEventView> {
  final PageController _pageController = PageController();
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = 0;
    _getYoureventsStats(eventId: widget.eventId);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      extendBodyBehindAppBar: true,
      appBar: const CustomAppBar(backgroundColor: Colors.transparent),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundGlow.image().image, fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: CustomRefreshIndicator(
            onRefresh: () => _getYoureventsStats(eventId: widget.eventId),
            child: ListView(
              children: [
                NextEventCard(
                  name: widget.eventName,
                  location: widget.eventLocation,
                  imgUrl: widget.eventImgUrl,
                  removeStatistics: true,
                ),
                AppSizes.h(23),
                Text(
                  'Event Stats',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                AppSizes.h(12),
                BlocBuilder<GeteventstatsCubit, GeteventstatsState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      orElse: LoadingIndicator.new,
                      loading: ManageEventShimmer.new,
                      error: (message) => ErrorStateWidget(
                        message: message,
                        onRetry: () => _getYoureventsStats(eventId: widget.eventId),
                      ),
                      success: (data) => Column(
                        children: [
                          SizedBox(
                            height: 190,
                            child: PageView(
                              controller: _pageController,
                              onPageChanged: (index) {
                                setState(() {
                                  _currentPage = index;
                                });
                              },
                              children: [
                                StatsCard(
                                  // ticketsSold: 0,
                                  // totalRevenue: 0,
                                  // totalProfit: 0,
                                  // pageVisits: 0,
                                  ticketsSold: data.totalTicketsSold ?? 0,
                                  totalRevenue: data.totalRevenue ?? 0,
                                  totalProfit: data.totalProfit ?? 0,
                                  pageVisits: 0,
                                ),
                              ],
                            ),
                          ),
                          AppSizes.h(10),
                          Align(
                            child: AnimatedSmoothIndicator(
                              activeIndex: _currentPage,
                              count: 1,
                              effect: ExpandingDotsEffect(
                                dotWidth: 10,
                                dotHeight: 6,
                                activeDotColor: AppColor.white,
                                dotColor: AppColor.gray10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                AppSizes.h(20),
                Container(
                  decoration: BoxDecoration(color: AppColor.black, borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    children: [
                      Hometile(
                        title: 'Scan Tickets',
                        onTap: () => UiHelpers.navigateToPage(context, RoutesName.scanticketRoute),
                      ),
                      // Hometile(title: 'Guestlist', onTap: () {}),
                      Hometile(
                        title: 'Preview Event',
                        onTap: () => UiHelpers.navigateToPage(
                          context,
                          RoutesName.eventDetailsRoute,
                          pathParameters: {'eventId': widget.eventId},
                        ),
                      ),
                      Hometile(
                        title: 'Edit Event',
                        onTap: () => UiHelpers.navigateToPage(
                          context,
                          RoutesName.hostEditEventRoute,
                          extra: {'eventId': widget.eventId},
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

  Future<void> _getYoureventsStats({required String eventId}) async {
    await context.read<GeteventstatsCubit>().fetchEventStats(eventId);
  }
}
