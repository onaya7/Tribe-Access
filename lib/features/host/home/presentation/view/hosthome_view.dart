import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customstate_widgets.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/int_extension.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/home/presentation/cubit/gethomedashboard_cubit.dart';
import 'package:tribe/features/host/home/presentation/widget/hometile.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/features/user/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/user/home/presentation/widget/homeeventshimmer.dart';
import 'package:tribe/features/user/home/presentation/widget/notificationicon.dart';
import 'package:tribe/gen/assets.gen.dart';

class HostHomeView extends StatefulWidget {
  const HostHomeView({super.key});

  @override
  State<HostHomeView> createState() => _HostHomeViewState();
}

class _HostHomeViewState extends State<HostHomeView> {
  @override
  void initState() {
    super.initState();
    _getHomeStats();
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
              'Dashboard',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 30),
            ),
            BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                final count = state.notificationCount;
                return NotificationIcon(hasNotification: count > 0);
              },
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        decoration: BoxDecoration(
          image: DecorationImage(image: Assets.images.backgroundGlow.image().image, fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: BlocBuilder<GethomedashboardCubit, GethomedashboardState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: HostHomeEventShimmer.new,
                error: (message) => ErrorStateWidget(message: message, onRetry: _getHomeStats),
                orElse: LoadingIndicator.new,
                success: (data) {
                  final totalEvents = data.totalEvents ?? 'N/A';
                  final ticketAttendes = data.totalTicketsSold ?? 'N/A';
                  final sales = data.totalRevenue ?? 0;
                  final profit = data.totalProfit ?? 0;
                  final id = data.nextEvent?.id ?? 'N/A';
                  final name = data.nextEvent?.title ?? 'N/A';
                  final location = data.nextEvent?.location?.address ?? 'N/A';
                  // const revenue = 0;
                  final ticketsSold = data.nextEvent?.totalTicketsSold ?? 0;
                  // const pageVisits = 0;
                  final imgurl = data.nextEvent?.imageUrls?.firstOrNull ?? 'N/A';
                  return CustomRefreshIndicator(
                    onRefresh: _getHomeStats,
                    child: ListView(
                      children: [
                        Row(
                          children: [
                            _buildStatCard(context, count: totalEvents.toString(), title: 'Events'),
                            AppSizes.w(12),
                            _buildStatCard(context, count: ticketAttendes.toString(), title: 'Tickets Attendees'),
                          ],
                        ),
                        AppSizes.h(12),
                        Row(
                          children: [
                            _buildStatCard(context, count: sales.toCurrency(), title: 'Sales'),
                            AppSizes.w(12),
                            _buildStatCard(context, count: profit.toCurrency(), title: 'Profit'),
                          ],
                        ),
                        AppSizes.h(23),
                        Text(
                          'Next Event',
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                        AppSizes.h(12),
                        if (data.nextEvent != null) ...[
                          NextEventCard(
                            id: id,
                            name: name,
                            location: location,
                            ticketsSold: ticketsSold,
                            imgUrl: imgurl,
                          ),
                        ] else ...[
                          Column(
                            children: [
                              Icon(Icons.event_busy, size: 30, color: AppColor.gray10),
                              AppSizes.h(8),
                              Text(
                                'You have no upcoming events.',
                                style: Theme.of(
                                  context,
                                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500, fontSize: 16),
                              ),
                            ],
                          ),
                          AppSizes.h(12),
                        ],
                        AppSizes.h(23),
                        Container(
                          decoration: BoxDecoration(color: AppColor.black, borderRadius: BorderRadius.circular(10)),
                          child: Column(
                            children: [
                              Hometile(
                                title: 'Create New Event',
                                onTap: () => UiHelpers.goToPage(context, RoutesPath.hostCreateEventTab),
                              ),
                              Hometile(
                                title: 'View All Events',
                                onTap: () => UiHelpers.goToPage(context, RoutesPath.hostYourEventTab),
                              ),
                              // Hometile(title: 'Guestlist', onTap: () {}),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, {required String count, required String title}) {
    return Expanded(
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          color: AppColor.black,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColor.gray10.withValues(alpha: 0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              count,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w600),
            ),
            AppSizes.h(4),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppColor.white, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _getHomeStats() async {
    await context.read<GethomedashboardCubit>().fetchDashboardData();
  }
}
