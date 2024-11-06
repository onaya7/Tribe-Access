import 'app_localizations.dart';

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboardingTitle => 'Hangout with Friends, Rediscover your City.';

  @override
  String get continueWithEmail => 'Continue with Email';

  @override
  String get continueWithApple => 'Continue with Apple';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get termsAndPrivacy => 'By tapping Continue, you agree to our Terms and Privacy Policy';

  @override
  String get googleAuthError => 'An error occurred during Google authentication.';

  @override
  String get googleAuthSuccess => 'Google authentication was successful.';

  @override
  String get enterCode => 'Enter Code';

  @override
  String get signInDescription => 'Sign in or sign up with your email.';

  @override
  String enterCodeDescription(String email) {
    return 'Enter the verification code we sent to your email: $email';
  }

  @override
  String get emailAddress => 'Email Address';

  @override
  String get enter6DigitCode => 'Enter 6 digit code';

  @override
  String get next => 'Next';

  @override
  String get submit => 'Submit';

  @override
  String get emailSentSuccess => 'Email sent successfully';

  @override
  String get welcomeToTribe => 'Welcome to Tribe';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullNameHint => 'What\'s Your Name?';

  @override
  String get fullNameDesc => 'A friendly text here';

  @override
  String get phoneNumberHint => 'Phone Number';

  @override
  String get phoneNumberDesc => 'Enter your phone number';

  @override
  String enterCodePhoneDesc(String phone) {
    return 'Enter the verification code we sent to your phone: $phone';
  }

  @override
  String get birthday => 'Birthday';

  @override
  String get birthdayHint => 'When do you celebrate your birthday?';

  @override
  String get birthdayDesc => 'A friendly text here';

  @override
  String get about => 'Short Bio';

  @override
  String get aboutHint => 'Tell People About Yourself';

  @override
  String get aboutDesc => 'A friendly text here that explain why we need this information';

  @override
  String get nextButton => 'Next';

  @override
  String get errorToast => 'An error occurred';

  @override
  String get successToast => 'Operation successful';

  @override
  String get toastPhoneError => 'Error updating phone number.';

  @override
  String get toastPhoneSuccess => 'Phone number updated successfully.';

  @override
  String get verifyPhoneError => 'Error verifying phone.';

  @override
  String get verifyPhoneSuccess => 'Phone verified successfully.';

  @override
  String get verifyEmailError => 'Error verifying email address invalid code.';

  @override
  String get registerUserError => 'An error occurred registering the user.';

  @override
  String get saveUserSuccess => 'User information saved successfully.';

  @override
  String get navigateToTopics => 'Navigating to topics...';

  @override
  String get interestsTitle => 'One last thing…\nWhat interests you?';

  @override
  String get interestsDesc => 'Select at least 3 topics that interest you, so we can recommend the best events for you!';

  @override
  String get selected => 'Selected';

  @override
  String welcomeTitle(String firstname) {
    return 'Hey $firstname! \nAre You Ready to Rediscover Your City?';
  }

  @override
  String get home => 'Home';

  @override
  String get radar => 'Radar';

  @override
  String get yourEvents => 'Your Events';

  @override
  String get profile => 'Profile';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get preference => 'Preferences & Interests';

  @override
  String get preferredinterests => 'Preferred Interests';

  @override
  String get notifications => 'Notifications';

  @override
  String get language => 'Language';

  @override
  String get accountsettings => 'Account Settings';

  @override
  String get dataprivacysettings => 'Data & Privacy Settings';

  @override
  String get accountdeletion => 'Account Deletion';

  @override
  String get legalpolicies => 'Legal & Policies';

  @override
  String get termsofservice => 'Terms of Service';

  @override
  String get privacypolicy => 'Privacy Policy';

  @override
  String get neweventnearyou => 'New events near you';

  @override
  String get eventsbasedonyourinterests => 'Events Based on Your Interests';

  @override
  String get remainderforattendingevents => 'Reminders for Attending Events';

  @override
  String get exclusiveoffersdiscounts => 'Exclusive Offers & Discounts';

  @override
  String get appupdatesannouncement => 'App Updates & Announcements';

  @override
  String get usesystemlang => 'Use System Language';

  @override
  String get selectlang => 'Select Language';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Spanish';

  @override
  String get savechanges => 'Save Changes';

  @override
  String get dataprivacy => 'Data & Privacy';

  @override
  String get shareanonymizeddata => 'Share Anonymized Data for Analytics';

  @override
  String get blockedaccounts => 'Blocked Accounts';

  @override
  String get unblock => 'Unblock';
}
