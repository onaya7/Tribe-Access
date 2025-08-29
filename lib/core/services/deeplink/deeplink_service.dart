import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/constants/keys.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/utils/logger.dart';

@lazySingleton
class DeepLinkService {
  final AppLinks _appLinks = sl<AppLinks>();
  static final GlobalKey<NavigatorState> navigatorKey = Keys.navigatorKey;

  void init() {
    _appLinks.uriLinkStream.listen((uri) {
      logger.i('Received URI: $uri');
      _handleDeepLink(uri);
    });
  }

  void _handleDeepLink(Uri uri) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    logger.i('Handling deep link: $uri');
    logger.i('Handling path: ${uri.path}');

    // Split the path into segments
    final pathSegments = uri.pathSegments;
    logger.i('Path segments: $pathSegments');

    // Handle different route patterns
    if (pathSegments.length >= 3 && pathSegments[0] == 'app') {
      switch (pathSegments[1]) {
        case 'event':
          final eventId = pathSegments[2];
          logger.i('Navigating to event details with ID: $eventId');
          // Navigator.pushNamed(context, RoutesName.eventDetailsRoute, arguments: eventId);
          UiHelpers.navigateToPage(context, RoutesName.eventDetailsRoute, pathParameters: {'eventId': eventId});
        case 'ticket':
          final ticketId = pathSegments[2];
          logger.i('Navigating to ticket scanner with ID: $ticketId');
          // UiHelpers.navigateToPage(context, RoutesName.ticketScannerRoute, pathParameters: {'ticketId': ticketId});
        case 'profile':
          final userId = pathSegments[2];
          logger.i('Navigating to profile with ID: $userId');
        // UiHelpers.navigateToPage(context, RoutesName.profileRoute, pathParameters: {'userId': userId});
        default:
          _handleUnknownLink(context, uri);
      }
    } else {
      // Handle other route patterns
      switch (uri.path) {
        case '/search':
          Navigator.pushNamed(context, RoutesName.searchRoute);
        case '/home':
          final tab = uri.queryParameters['tab'];
          if (tab != null) {
            Navigator.pushNamedAndRemoveUntil(context, RoutesName.homeRoute, (route) => false, arguments: {'tab': tab});
          } else {
            Navigator.pushNamedAndRemoveUntil(context, RoutesName.homeRoute, (route) => false);
          }
        default:
          _handleUnknownLink(context, uri);
      }
    }
  }

  void _handleUnknownLink(BuildContext context, Uri uri) {
    logger.w('Unknown deep link: $uri, navigating to home');
    UiHelpers.navigateToPage(context, RoutesName.deepLinkErrorRoute);
  }
}
