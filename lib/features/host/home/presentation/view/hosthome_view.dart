import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/host/home/presentation/cubit/gethomedashboard_cubit.dart';
import 'package:tribe/features/host/home/presentation/widget/hometile.dart';
import 'package:tribe/features/host/home/presentation/widget/nexteventcard.dart';
import 'package:tribe/features/user/home/presentation/bloc/home_bloc.dart';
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
    context.read<GethomedashboardCubit>().fetchDashboardData();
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
          child: ListView(
            children: [
              Row(
                children: [
                  _buildStatCard(context, count: '35', title: 'Events'),
                  AppSizes.w(12),
                  _buildStatCard(context, count: '175', title: 'Tickets Attendees'),
                ],
              ),
              AppSizes.h(12),
              Row(
                children: [
                  _buildStatCard(context, count: r'$2,985', title: 'Sales'),
                  AppSizes.w(12),
                  _buildStatCard(context, count: r'$2,104', title: 'Profit'),
                ],
              ),
              AppSizes.h(23),
              Text(
                'Next Event',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              AppSizes.h(12),
              const NextEventCard(),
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
                    Hometile(title: 'Guestlist', onTap: () {}),
                  ],
                ),
              ),
            ],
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
}
