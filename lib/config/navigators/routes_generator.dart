import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/config/navigators/undefined_route.dart';
import 'package:tribe/features/auth/presentation/view/splash_view.dart';

class RoutesGenerator {
  RoutesGenerator._();
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      //Auth--------------------------------------------------------------------
      case RoutesManager.splashRoute:
        return PageTransition(
          type: PageTransitionType.rightToLeft,
          duration: const Duration(milliseconds: 300),
          child: const SplashView(),
        );

      //Home--------------------------------------------------------------------

      //Default
      default:
        return MaterialPageRoute(builder: (context) => const UndefinedRoute());
    }
  }
}
