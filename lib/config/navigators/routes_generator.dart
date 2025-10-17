import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/config/navigators/undefined_route.dart';
import 'package:tribe/core/components/custom_navigationbar.dart';
import 'package:tribe/core/components/filter_screen.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/core/shared/location/domain/entities/filter_location.dart';
import 'package:tribe/features/auth/presentation/view/onboarding_view.dart';
import 'package:tribe/features/auth/presentation/view/sigin_view.dart';
import 'package:tribe/features/auth/presentation/view/signup_view.dart';
import 'package:tribe/features/auth/presentation/view/splash_view.dart';
import 'package:tribe/features/auth/presentation/view/topic_view.dart';
import 'package:tribe/features/auth/presentation/view/welcome_view.dart';
import 'package:tribe/features/host/createevent/presentation/view/hostcreateevent_view.dart';
import 'package:tribe/features/host/createevent/presentation/view/hosteditevent_view.dart';
import 'package:tribe/features/host/createevent/presentation/widget/event_states.dart';
import 'package:tribe/features/host/home/presentation/view/hosthome_view.dart';
import 'package:tribe/features/host/yourevent/presentation/view/hostyourevent_view.dart';
import 'package:tribe/features/host/yourevent/presentation/view/manageevent_view.dart';
import 'package:tribe/features/user/home/presentation/view/hnotifications_view.dart';
import 'package:tribe/features/user/home/presentation/view/home.dart';
import 'package:tribe/features/user/home/presentation/view/search_view.dart';
import 'package:tribe/features/user/profile/presentation/view/accountdeletion_view.dart';
import 'package:tribe/features/user/profile/presentation/view/confirmdeletion_view.dart';
import 'package:tribe/features/user/profile/presentation/view/dataprivacy_view.dart';
import 'package:tribe/features/user/profile/presentation/view/editprofile_view.dart';
import 'package:tribe/features/user/profile/presentation/view/language_view.dart';
import 'package:tribe/features/user/profile/presentation/view/notifications_view.dart';
import 'package:tribe/features/user/profile/presentation/view/payouthistory_view.dart';
import 'package:tribe/features/user/profile/presentation/view/payoutsetting_view.dart';
import 'package:tribe/features/user/profile/presentation/view/preferredinterest_view.dart';
import 'package:tribe/features/user/profile/presentation/view/profile.dart';
import 'package:tribe/features/user/profile/presentation/view/profilephoto_view.dart';
import 'package:tribe/features/user/profile/presentation/view/updateemail_view.dart';
import 'package:tribe/features/user/profile/presentation/view/updatephone_view.dart';
import 'package:tribe/features/user/profile/presentation/view/verifyemail_view.dart';
import 'package:tribe/features/user/profile/presentation/view/verifyphone_view.dart';
import 'package:tribe/features/user/radar/presentation/view/radar.dart';
import 'package:tribe/features/user/yourevent/data/models/paidticket_model.dart';
import 'package:tribe/features/user/yourevent/presentation/view/alltickets_view.dart';
import 'package:tribe/features/user/yourevent/presentation/view/eventdetails_view.dart';
import 'package:tribe/features/user/yourevent/presentation/view/ordercompleted_view.dart';
import 'package:tribe/features/user/yourevent/presentation/view/orderfailure_view.dart';
import 'package:tribe/features/user/yourevent/presentation/view/ordersummary_view.dart';
import 'package:tribe/features/user/yourevent/presentation/view/scanticket_view.dart';
import 'package:tribe/features/user/yourevent/presentation/view/yourevent.dart';

class RoutesGenerator {
  RoutesGenerator._();

  // GoRouter configuration
  static GoRouter router = GoRouter(
    navigatorKey: Keys.navigatorKey,
    initialLocation: RoutesPath.splashRoute,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RoutesPath.splashRoute,
        name: RoutesName.splashRoute,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: RoutesPath.onboardingRoute,
        name: RoutesName.onboardingRoute,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: RoutesPath.signInRoute,
        name: RoutesName.signInRoute,
        builder: (context, state) => const SignInView(),
      ),
      GoRoute(
        path: RoutesPath.signUpRoute,
        name: RoutesName.signUpRoute,
        builder: (context, state) => const SignUpView(),
      ),
      GoRoute(path: RoutesPath.topicRoute, name: RoutesName.topicRoute, builder: (context, state) => const TopicView()),
      GoRoute(
        path: RoutesPath.welcomeRoute,
        name: RoutesName.welcomeRoute,
        builder: (context, state) => const WelcomeView(),
      ),

      // Home Routes
      GoRoute(
        path: RoutesPath.hnotificationsRoute,
        name: RoutesName.hnotificationsRoute,
        builder: (context, state) => const HnotificationsView(),
      ),
      GoRoute(
        path: RoutesPath.searchRoute,
        name: RoutesName.searchRoute,
        builder: (context, state) => const SearchView(),
      ),

      // Your Events Routes
      GoRoute(
        path: RoutesPath.eventDetailsRoute,
        name: RoutesName.eventDetailsRoute,
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return EventDetailsView(eventId: eventId);
        },
      ),
      GoRoute(
        path: RoutesPath.orderSummaryRoute,
        name: RoutesName.orderSummaryRoute,
        builder: (context, state) {
          final eventId = state.pathParameters['eventId']!;
          return OrderSummaryView(eventId: eventId);
        },
      ),
      GoRoute(
        path: RoutesPath.orderCompletedRoute,
        name: RoutesName.orderCompletedRoute,
        builder: (context, state) {
          final paymentId = state.pathParameters['paymentId']!;
          return OrderCompletedView(paymentId: paymentId);
        },
      ),
      GoRoute(
        path: RoutesPath.orderFailureRoute,
        name: RoutesName.orderFailureRoute,
        builder: (context, state) => const OrderFailureView(),
      ),

      // Profile Routes
      GoRoute(
        path: RoutesPath.editProfileRoute,
        name: RoutesName.editProfileRoute,
        builder: (context, state) => const EditProfileView(),
      ),
      GoRoute(
        path: RoutesPath.updateEmailRoute,
        name: RoutesName.updateEmailRoute,
        builder: (context, state) => const UpdateEmailView(),
      ),
      GoRoute(
        path: RoutesPath.verifyEmailRoute,
        name: RoutesName.verifyEmailRoute,
        builder: (context, state) => const VerifyEmailView(),
      ),
      GoRoute(
        path: RoutesPath.updatePhoneRoute,
        name: RoutesName.updatePhoneRoute,
        builder: (context, state) => const UpdatePhoneView(),
      ),
      GoRoute(
        path: RoutesPath.verifyPhoneRoute,
        name: RoutesName.verifyPhoneRoute,
        builder: (context, state) => const VerifyPhoneView(),
      ),
      GoRoute(
        path: RoutesPath.preferredInterestsRoute,
        name: RoutesName.preferredInterestsRoute,
        builder: (context, state) => const PreferredInterestView(),
      ),
      GoRoute(
        path: RoutesPath.notificationsRoute,
        name: RoutesName.notificationsRoute,
        builder: (context, state) => const NotificationsView(),
      ),
      GoRoute(
        path: RoutesPath.languageRoute,
        name: RoutesName.languageRoute,
        builder: (context, state) => const LanguageView(),
      ),
      GoRoute(
        path: RoutesPath.dataPrivacyRoute,
        name: RoutesName.dataPrivacyRoute,
        builder: (context, state) => const DataPrivacyView(),
      ),
      GoRoute(
        path: RoutesPath.accountDeletionRoute,
        name: RoutesName.accountDeletionRoute,
        builder: (context, state) => const AccountDeletionView(),
      ),
      GoRoute(
        path: RoutesPath.confirmDeletionRoute,
        name: RoutesName.confirmDeletionRoute,
        builder: (context, state) => const ConfirmDeletionView(),
      ),
      GoRoute(
        path: RoutesPath.scanticketRoute,
        name: RoutesName.scanticketRoute,
        builder: (context, state) {
          return const ScanticketView();
        },
      ),
      GoRoute(
        path: RoutesPath.payoutHistoryRoute,
        name: RoutesName.payoutHistoryRoute,
        builder: (context, state) {
          return const PayouthistoryView();
        },
      ),
      GoRoute(
        path: RoutesPath.payoutSettingRoute,
        name: RoutesName.payoutSettingRoute,
        builder: (context, state) {
          return const PayoutsettingView();
        },
      ),

      GoRoute(
        path: RoutesPath.hostEditEventRoute,
        name: RoutesName.hostEditEventRoute,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          final eventId = extra['eventId'] as String? ?? '';
          return HostEditEventView(eventId: eventId);
        },
      ),

      GoRoute(
        path: RoutesPath.deepLinkErrorRoute,
        name: RoutesName.deepLinkErrorRoute,
        builder: (context, state) => const UndefinedRoute(),
      ),

      // Tribe Bottom Navigation Routes
      _buildMainNavigationRoutes(),
    ],
    errorPageBuilder: (context, state) => const MaterialPage(child: UndefinedRoute()),
  );

  // Tribe Bottom Navigation Route ------------------------------------------------
  static StatefulShellRoute _buildMainNavigationRoutes() {
    return StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        final showBottomNavigation = !_shouldHideBottomNavigation(state);
        return CustomNavigationBar(navigationShell: navigationShell, showBottomNavigation: showBottomNavigation);
      },
      branches: [
        // USER TABS ------------------------------------------------
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.homeTab,
              name: RoutesName.homeTab,
              builder: (context, state) {
                return const Home();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.radarTab,
              name: RoutesName.radarTab,
              builder: (context, state) => const Radar(),
              routes: [
                GoRoute(
                  path: RoutesPath.radarFilterRoute,
                  name: RoutesName.radarFilterRoute,
                  builder: (context, state) {
                    return FilterScreen(
                      location: state.extra! as FilterLocation,
                      startDate: state.uri.queryParameters['startDate'] ?? DateTime.now().toIso8601String(),
                      endDate:
                          state.uri.queryParameters['endDate'] ??
                          DateTime.now().add(const Duration(days: 1)).toIso8601String(),
                      priceRangeMin: double.tryParse(state.uri.queryParameters['priceRangeMin'] ?? '0') ?? 0.0,
                      priceRangeMax: double.tryParse(state.uri.queryParameters['priceRangeMax'] ?? '0') ?? 0.0,
                      searchRadiusKm: double.tryParse(state.uri.queryParameters['searchRadiusKm'] ?? '0') ?? 0.0,
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.yourEventsTab,
              name: RoutesName.yourEventsTab,
              builder: (context, state) => const YourEvents(),
              routes: [
                GoRoute(
                  path: RoutesPath.allTicketsRoute,
                  name: RoutesName.allTicketsRoute,
                  builder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>? ?? {};
                    final data = extra['data'] as List<PaidTicket>? ?? [];
                    return AllticketsView(cards: data);
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.profileTab,
              name: RoutesName.profileTab,
              builder: (context, state) => const Profile(),
              routes: [
                GoRoute(
                  path: RoutesPath.profilePhotoRoute,
                  name: RoutesName.profilePhotoRoute,
                  builder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>? ?? {};
                    final imageUrl = extra['imageUrl'] as String? ?? '';
                    final heroTag = extra['heroTag'] as String? ?? '';
                    return ProfilePhotoView(imageUrl: imageUrl, heroTag: heroTag);
                  },
                ),
              ],
            ),
          ],
        ),

        // HOST TABS ------------------------------------------------
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.hostHomeTab,
              name: RoutesName.hostHomeTab,
              builder: (context, state) {
                return const HostHomeView();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.hostYourEventTab,
              name: RoutesName.hostYourEventTab,
              builder: (context, state) {
                return const HostYourEventView();
              },
              routes: [
                GoRoute(
                  path: RoutesPath.manageEventRoute,
                  name: RoutesName.manageEventRoute,
                  builder: (context, state) {
                    final extra = state.extra as Map<String, dynamic>? ?? {};
                    final eventId = extra['eventId'] as String? ?? '';
                    final eventName = extra['eventName'] as String? ?? '';
                    final eventLocation = extra['eventLocation'] as String? ?? '';
                    final eventImgUrl = extra['eventImgUrl'] as String? ?? '';
                    return ManageEventView(
                      eventId: eventId,
                      eventName: eventName,
                      eventLocation: eventLocation,
                      eventImgUrl: eventImgUrl,
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.hostCreateEventTab,
              name: RoutesName.hostCreateEventTab,
              builder: (context, state) {
                return const HostCreateEventView();
              },
            ),
            GoRoute(
              path: RoutesPath.eventStateRoute,
              name: RoutesName.eventStateRoute,
              builder: (context, state) {
                final extra = state.extra as Map<String, dynamic>? ?? {};
                final statusStr = extra['status'] as String;
                final status = EventStatus.values.byName(statusStr);
                final id = extra['id'] as String;
                return EventState(status: status, id: id);
              },
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutesPath.hostProfileTab,
              name: RoutesName.hostProfileTab,
              builder: (context, state) {
                return const Profile();
              },
            ),
          ],
        ),
      ],
    );
  }

  /// Determines whether to hide the bottom navigation based on the current route
  static bool _shouldHideBottomNavigation(GoRouterState state) {
    const hideNavRoutePrefixes = ['/hnotificationsView', '/eventStateView'];
    final currentPath = state.uri.toString();
    return hideNavRoutePrefixes.any(currentPath.startsWith);
  }
}
