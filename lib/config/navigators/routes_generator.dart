import 'dart:io';

import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/config/navigators/undefined_route.dart';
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
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      //Auth--------------------------------------------------------------------
      case RoutesManager.splashRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const SplashView(),
        );

      case RoutesManager.onboardingRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const OnBoardingView(),
        );
      case RoutesManager.signInRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const SignInView(),
        );

      case RoutesManager.signUpRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const SignUpView(),
        );
      case RoutesManager.topicRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const TopicView(),
        );

      case RoutesManager.welcomeRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const WelcomeView(),
        );

      //Dashboard --------------------------------------------------------------
      case RoutesManager.dashboardRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const DashboardView(),
        );

      //Profile ----------------------------------------------------------------
      case RoutesManager.editProfileRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const EditProfileView(),
        );

      case RoutesManager.updateEmailRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const UpdateEmailView(),
        );

      case RoutesManager.verifyEmailRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const VerifyEmailView(),
        );

      case RoutesManager.updatePhoneRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const UpdatePhoneView(),
        );

      case RoutesManager.verifyPhoneRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const VerifyPhoneView(),
        );

      case RoutesManager.preferredInterestsRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const PreferredInterestView(),
        );

      case RoutesManager.notificationsRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const NotificationsView(),
        );

      case RoutesManager.languageRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const LanguageView(),
        );

      case RoutesManager.dataPrivacyRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const DataPrivacyView(),
        );

      case RoutesManager.accountDeletionRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const AccountDeletionView(),
        );

      case RoutesManager.confirmDeletionRoute:
        return PageTransition(
          isIos: Platform.isIOS,
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const ConfirmDeletionView(),
        );

      //Default
      default:
        return MaterialPageRoute(builder: (context) => const UndefinedRoute());
    }
  }
}
