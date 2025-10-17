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

  // User View -----------------------------------------------------------------
  // User Tabs
  static const String homeTab = '/homeTab';
  static const String radarTab = '/radarTab';
  static const String yourEventsTab = '/yourEventsTab';
  static const String profileTab = '/profileTab';

  // Home
  static const String homeRoute = '/homeView';
  static const String hnotificationsRoute = '/hnotificationsView';
  static const String searchRoute = '/searchView';

  // Radar
  static const String radarRoute = '/radarView';
  static const String radarSearchRoute = '/radarSearchView';
  static const String radarFilterRoute = '/radarFilterView';

  // Your Events
  static const String yourEventsRoute = '/yourEventsView';
  static const String eventDetailsRoute = '/eventDetailsView/:eventId';
  static const String orderSummaryRoute = '/orderSummaryView:eventId';
  static const String orderCompletedRoute = '/orderCompletedView/:paymentId';
  static const String orderFailureRoute = '/orderFailureView';
  static const String allTicketsRoute = '/allTicketsView';

  // Profile
  static const String profilePhotoRoute = '/profilePhotoView';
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
  static const String scanticketRoute = '/scanticketView';
  static const String payoutHistoryRoute = '/payoutHistoryView';
  static const String payoutSettingRoute = '/payoutSettingView';

  // Host View -----------------------------------------------------------------
  // Host Tabs
  static const String hostHomeTab = '/hostHomeTab';
  static const String hostYourEventTab = '/hostYourEventTab';
  static const String hostCreateEventTab = '/hostCreateEventTab';
  static const String hostProfileTab = '/hostProfileTab';

  // Your Events
  static const String manageEventRoute = '/manageEventView';

  // Create Event
  static const String eventStateRoute = '/eventStateView';

  // Edit Event
  static const String hostEditEventRoute = '/hostEditEventView';

  // DeepLink
  static const String deepLinkErrorRoute = '/deepLinkErrorView';

  // CustomView
  static const String customViewRoute = '/customView';
}
