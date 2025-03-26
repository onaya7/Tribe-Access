import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/config/navigators/undefined_route.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/features/auth/presentation/view/onboarding_view.dart';
import 'package:tribe/features/auth/presentation/view/sigin_view.dart';
import 'package:tribe/features/auth/presentation/view/signup_view.dart';
import 'package:tribe/features/auth/presentation/view/splash_view.dart';
import 'package:tribe/features/auth/presentation/view/topic_view.dart';
import 'package:tribe/features/auth/presentation/view/welcome_view.dart';
import 'package:tribe/features/dashboard/presentation/view/dashboard_view.dart';
import 'package:tribe/features/home/presentation/view/hnotifications_view.dart';
import 'package:tribe/features/home/presentation/view/search_view.dart';
import 'package:tribe/features/profile/presentation/view/accountdeletion_view.dart';
import 'package:tribe/features/profile/presentation/view/confirmdeletion_view.dart';
import 'package:tribe/features/profile/presentation/view/dataprivacy_view.dart';
import 'package:tribe/features/profile/presentation/view/editprofile_view.dart';
import 'package:tribe/features/profile/presentation/view/language_view.dart';
import 'package:tribe/features/profile/presentation/view/notifications_view.dart';
import 'package:tribe/features/profile/presentation/view/preferredinterest_view.dart';
import 'package:tribe/features/profile/presentation/view/updateemail_view.dart';
import 'package:tribe/features/profile/presentation/view/updatephone_view.dart';
import 'package:tribe/features/profile/presentation/view/verifyemail_view.dart';
import 'package:tribe/features/profile/presentation/view/verifyphone_view.dart';
import 'package:tribe/features/yourevent/presentation/view/eventdetails_view.dart';
import 'package:tribe/features/yourevent/presentation/view/ordercompleted_view.dart';
import 'package:tribe/features/yourevent/presentation/view/orderfailure_view.dart';
import 'package:tribe/features/yourevent/presentation/view/ordersummary_view.dart';

class RoutesGenerator {
  RoutesGenerator._();

  // GoRouter configuration
  static GoRouter router = GoRouter(
    navigatorKey: Keys.navigatorKey,
    initialLocation: RoutesPath.splashRoute,
    routes: [
      // Auth Routes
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
      GoRoute(
        path: RoutesPath.topicRoute,
        name: RoutesName.topicRoute,
        builder: (context, state) => const TopicView(),
      ),
      GoRoute(
        path: RoutesPath.welcomeRoute,
        name: RoutesName.welcomeRoute,
        builder: (context, state) => const WelcomeView(),
      ),

      // Dashboard Routes
      GoRoute(
        path: RoutesPath.dashboardRoute,
        name: RoutesName.dashboardRoute,
        builder: (context, state) => const DashboardView(),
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
        builder: (context, state) => const OrderSummaryView(),
      ),
      GoRoute(
        path: RoutesPath.orderCompletedRoute,
        name: RoutesName.orderCompletedRoute,
        builder: (context, state) => const OrderCompletedView(),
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
    ],
    errorPageBuilder: (context, state) => const MaterialPage(child: UndefinedRoute()),
  );
}
