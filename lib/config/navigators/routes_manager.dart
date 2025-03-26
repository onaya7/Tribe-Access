class RoutesPath {
  RoutesPath._();

  // Auth ----------------------------------------------------------------------
  // Splash
  static const String splashRoute = '/splashView';
  // Onboarding
  static const String onboardingRoute = '/onboardingView';

  // SignIn / SignUp
  static const String signInRoute = '/signInView';
  static const String signUpRoute = '/signUpView';

  // Topic
  static const String topicRoute = '/topicView';

  //Welcome
  static const String welcomeRoute = '/welcomeView';

  // Dashboard -----------------------------------------------------------------
  static const String dashboardRoute = '/dashboardView';

  // Home
  static const String homeRoute = '/homeView';
  static const String hnotificationsRoute = '/hnotificationsView';
  static const String searchRoute = '/searchView';

  // Your Events
  static const String yourEventsRoute = '/yourEventsView';
  static const String eventDetailsRoute = '/eventDetailsView:eventId';
  static const String orderSummaryRoute = '/orderSummaryView';
  static const String orderCompletedRoute = '/orderCompletedView';
  static const String orderFailureRoute = '/orderFailureView';

  // Profile
  static const String editProfileRoute = '/editProfileView';
  static const String updateEmailRoute = '/updateEmailView';
  static const String verifyEmailRoute = '/verifyEmailView';
  static const String updatePhoneRoute = '/updatePhoneView';
  static const String verifyPhoneRoute = '/verifyPhoneView';
  static const String preferredInterestsRoute = '/preferredInterestsView';
  static const String notificationsRoute = '/notificationsView';
  static const String languageRoute = '/languageView';
  static const String dataPrivacyRoute = '/dataPrivacyView';
  static const String accountDeletionRoute = '/accountDeletionView';
  static const String confirmDeletionRoute = '/confirmDeletionView';

  // CustomView
  static const String customViewRoute = '/customView';
}
