import 'package:go_router/go_router.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/features/auth/presentation/view/onboarding_view.dart';
import 'package:tribe/features/auth/presentation/view/sigin_view.dart';
import 'package:tribe/features/auth/presentation/view/signup_view.dart';
import 'package:tribe/features/auth/presentation/view/splash_view.dart';
import 'package:tribe/features/auth/presentation/view/topic_view.dart';
import 'package:tribe/features/auth/presentation/view/welcome_view.dart';
import 'package:tribe/features/dashboard/presentation/view/dashboard_view.dart';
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
        name: RoutesNames.splashRoute,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: RoutesPath.onboardingRoute,
        name: RoutesNames.onboardingRoute,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: RoutesPath.signInRoute,
        name: RoutesNames.signInRoute,
        builder: (context, state) => const SignInView(),
      ),
      GoRoute(
        path: RoutesPath.signUpRoute,
        name: RoutesNames.signUpRoute,
        builder: (context, state) => const SignUpView(),
      ),
      GoRoute(
        path: RoutesPath.topicRoute,
        name: RoutesNames.topicRoute,
        builder: (context, state) => const TopicView(),
      ),
      GoRoute(
        path: RoutesPath.welcomeRoute,
        name: RoutesNames.welcomeRoute,
        builder: (context, state) => const WelcomeView(),
      ),

      // Dashboard Routes
      GoRoute(
        path: RoutesPath.dashboardRoute,
        name: RoutesNames.dashboardRoute,
        builder: (context, state) => const DashboardView(),
      ),

      // Profile Routes
      GoRoute(
        path: RoutesPath.editProfileRoute,
        name: RoutesNames.editProfileRoute,
        builder: (context, state) => const EditProfileView(),
      ),
      GoRoute(
        path: RoutesPath.updateEmailRoute,
        name: RoutesNames.updateEmailRoute,
        builder: (context, state) => const UpdateEmailView(),
      ),
      GoRoute(
        path: RoutesPath.verifyEmailRoute,
        name: RoutesNames.verifyEmailRoute,
        builder: (context, state) => const VerifyEmailView(),
      ),
      GoRoute(
        path: RoutesPath.updatePhoneRoute,
        name: RoutesNames.updatePhoneRoute,
        builder: (context, state) => const UpdatePhoneView(),
      ),
      GoRoute(
        path: RoutesPath.verifyPhoneRoute,
        name: RoutesNames.verifyPhoneRoute,
        builder: (context, state) => const VerifyPhoneView(),
      ),
      GoRoute(
        path: RoutesPath.preferredInterestsRoute,
        name: RoutesNames.preferredInterestsRoute,
        builder: (context, state) => const PreferredInterestView(),
      ),
      GoRoute(
        path: RoutesPath.notificationsRoute,
        name: RoutesNames.notificationsRoute,
        builder: (context, state) => const NotificationsView(),
      ),
      GoRoute(
        path: RoutesPath.languageRoute,
        name: RoutesNames.languageRoute,
        builder: (context, state) => const LanguageView(),
      ),
      GoRoute(
        path: RoutesPath.dataPrivacyRoute,
        name: RoutesNames.dataPrivacyRoute,
        builder: (context, state) => const DataPrivacyView(),
      ),
      GoRoute(
        path: RoutesPath.accountDeletionRoute,
        name: RoutesNames.accountDeletionRoute,
        builder: (context, state) => const AccountDeletionView(),
      ),
      GoRoute(
        path: RoutesPath.confirmDeletionRoute,
        name: RoutesNames.confirmDeletionRoute,
        builder: (context, state) => const ConfirmDeletionView(),
      ),
    ],
  );
}
