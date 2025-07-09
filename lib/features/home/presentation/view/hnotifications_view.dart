import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_divider.dart';
import 'package:tribe/core/components/custom_emptystate.dart';
import 'package:tribe/core/components/custom_errorstate.dart';
import 'package:tribe/core/components/custom_interneterror.dart';
import 'package:tribe/core/components/custom_refreshindicator.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/core/services/localnotification/localnotification_service.dart';
import 'package:tribe/features/home/data/models/notification_model.dart';
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class HnotificationsView extends StatefulWidget {
  const HnotificationsView({super.key});

  @override
  State<HnotificationsView> createState() => _HnotificationsViewState();
}

class _HnotificationsViewState extends State<HnotificationsView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    getNotifications(context);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state.status == HomeStatus.getNotificationsLoading) {
            return const CustomLoading(
              title: '',
              subtitile: '',
            );
          } else if (state.status == HomeStatus.getNotificationsError) {
            if (state.errorMessage.startsWith('Please')) {
              return CustomInternetError(
                title: l10n.internetError,
                useBtn: true,
                onPressed: () => getNotifications(context),
              );
            } else {
              return CustomErrorState(
                title: 'Failed to get notifications',
                useBtn: true,
                onPressed: () => getNotifications(context),
              );
            }
          }
          return Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              children: [
                if (state.notifications?.notifications?.isEmpty ?? true)
                  Expanded(
                    child: CustomEmptyState(
                      icon: Icons.notifications,
                      title: l10n.noNotificationsYet,
                    ),
                  )
                else
                  Expanded(
                    child: CustomRefreshIndicator(
                      onRefresh: () async {
                        getNotifications(context);
                        await context.read<HomeBloc>().stream.firstWhere(
                              (HomeState state) => state.status == HomeStatus.getNotificationsSuccess,
                            );
                      },
                      child: ListView.separated(
                        separatorBuilder: (context, index) => const CustomDivider(
                          height: 0,
                          thickness: 1.5,
                        ),
                        physics: const AlwaysScrollableScrollPhysics(),
                        controller: _scrollController,
                        itemCount: state.notifications?.notifications?.length ?? 0,
                        itemBuilder: (context, index) {
                          final data = state.notifications?.notifications?[index];
                          return CustomRipple(
                            // onTap: () => showSimpleNotification(),
                            onTap: () => navigateToEventDetails(data ?? const NotificationModel()),
                            color: Colors.transparent,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                              color: Colors.transparent,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    data?.title ?? '',
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          overflow: TextOverflow.ellipsis,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                  Text(
                                    UiHelpers.getTimeAgo(data?.createdAt ?? DateTime.now(), locale: l10n.localeName),
                                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                        overflow: TextOverflow.ellipsis, fontWeight: FontWeight.w400, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ColoredBox(
                  color: Colors.transparent,
                  child: BlocBuilder<HomeBloc, HomeState>(
                    builder: (context, state) {
                      if (state.status == HomeStatus.getMoreNotificationsLoading) {
                        return const Padding(
                          padding: EdgeInsets.all(8),
                          child: SpinKitThreeBounce(
                            color: AppColor.white,
                            size: 20,
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  void getNotifications(BuildContext context) {
    context.read<HomeBloc>().add(const GetNotificationsEvent(page: 1));
  }

  void _onScroll() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      context.read<HomeBloc>().add(const GetMoreNotificationsEvent());
    }
  }

  void navigateToEventDetails(NotificationModel data) {
    if (data.metadata?.screen == 'event-details') {
      UiHelpers.navigateToPage(
        context,
        RoutesName.eventDetailsRoute,
        pathParameters: {'eventId': data.metadata?.eventId ?? ''},
      );
    }
  }

  Future<void> getToken() async {
    final firebaseMessagingService = FirebaseMessagingService();
    final token = await firebaseMessagingService.getToken();
    logger.d(token);
  }

  void showSimpleNotification() {
    final payload = {
      'type': 'event',
      'screen': 'event-details',
      'parameters': {'eventId': '67781b720eeab181686b1ca8', 'userId': '67890'},
      'action': 'view_event',
      'extras': {'priority': 'high'}
    };

    LocalNotificationServices.showSimpleNotification(
      title: 'New Event ',
      body: 'A new event has been added check it out 😁 🤟',
      payload: jsonEncode(payload),
      // image: '',
    );
  }

  void showScheduledNotification() {
    LocalNotificationServices.showScheduleNotification(
      title: 'Welcome to 2025',
      body: 'This is a year of favour and divine breakthrough',
      payload: 'notificatiuon',
      scheduledDate: DateTime.now().add(const Duration(seconds: 5)),
    );
  }
}
