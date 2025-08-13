import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/app/data/models/pushnotification_model.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/services/firebase/messaging/firebasemessaging_service.dart';
import 'package:tribe/features/home/presentation/bloc/home_bloc.dart';
import 'package:tribe/features/home/presentation/view/home.dart';
import 'package:tribe/features/profile/presentation/view/profile.dart';
import 'package:tribe/features/radar/presentation/view/radar.dart';
import 'package:tribe/features/yourevent/presentation/bloc/yourevent_bloc.dart';
import 'package:tribe/features/yourevent/presentation/view/yourevent.dart';
import 'package:tribe/utils/logger.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  late DashboardTab _currentTab;

  @override
  void initState() {
    _currentTab = DashboardTab.home;
    super.initState();
    initialize();
    // _handleDeepLinking();
    _handleNotification();
    // _navigateBasedOnState();
  }

  void initialize() {
    context.read<HomeBloc>().add(const GetEventWithLimitEvent(page: '1', limit: '10'));
    context.read<YoureventBloc>().add(const GetUserEvent(status: 'all'));
    // context.read<HomeBloc>().add(const GetNotificationsEvent());
    // context.read<HomeBloc>().add(const GetNotificationsEvent());
  }

  // void _goToTab(DashboardTab tabItem) {
  //   setState(() {
  //     _currentTab = tabItem;
  //   });
  // }
  // void _goToTab(DashboardTab tabItem) {
  //   setState(() {
  //     _currentTab = tabItem;
  //   });
  // }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: IndexedStack(
          index: DashboardTab.values.indexOf(_currentTab),
          children: const [Home(), Radar(), YourEvents(), Profile()],
        ),
      ),
      // bottomNavigationBar: AnimatedSwitcher(
      //   duration: const Duration(milliseconds: 500),
      //   transitionBuilder: (Widget child, Animation<double> animation) {
      //     return SlideTransition(
      //       position: Tween<Offset>(
      //         begin: const Offset(0, 1),
      //         end: Offset.zero,
      //       ).animate(animation),
      //       child: child,
      //     );
      //   },
      //   child: CustomNavigationBar(
      //     selectedIndex: DashboardTab.values.indexOf(_currentTab),
      //     onChange: (index) {
      //       _goToTab(DashboardTab.values[index]);
      //     },
      //   ),
      // ),
    );
  }

  void _handleNotification() {
    _handleInitialMessage();
    _handleOnMessageOpenedApp();
  }

  Future<void> _handleInitialMessage() async {
    final firebaseMessagingService = sl<FirebaseMessagingService>();
    final initialMessage = await firebaseMessagingService.initialMessage();
    if (initialMessage != null) {
      logger.i('initialMessage: $initialMessage');
      // UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute,
      //     pathParameters: {'eventId': '67781b720eeab181686b1ca8'});
    } else {
      logger.i('initialMessage: null');
      // UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute,
      //     pathParameters: {'eventId': '67781b720eeab181686b1ca8'});
    }
  }

  Future<void> _handleOnMessageOpenedApp() async {
    final firebaseMessagingService = sl<FirebaseMessagingService>();
    firebaseMessagingService.onMessageOpenedApp((onMessageOpenedApp) {
      if (onMessageOpenedApp.notification != null) {
        final data = PushNotificationModel.fromJson(onMessageOpenedApp.data);
        logger.i(data.toJson());
        if (data.screen == 'event-details') {
          UiHelpers.navigateToPage(
            context,
            RoutesName.eventDetailsRoute,
            pathParameters: {'eventId': data.eventId ?? ''},
          );
        } else {
          logger.i('No screen found');
        }
      } else {
        logger.i('onMessageOpenedApp: null');
        // UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute,
        //     pathParameters: {'eventId': '67781b720eeab181686b1ca8'});
      }
    });
  }
}
