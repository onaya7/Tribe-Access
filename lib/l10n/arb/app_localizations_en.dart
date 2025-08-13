// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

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
  String get termsAndPrivacy =>
      'By tapping Continue, you agree to our Terms and Privacy Policy';

  @override
  String get googleAuthError =>
      'An error occurred during Google authentication.';

  @override
  String get googleAuthSuccess => 'Google authentication was successful.';

  @override
  String get appleAuthError => 'An error occurred during Apple authentication.';

  @override
  String get appleAuthSuccess => 'Apple authentication was successful.';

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
  String get aboutDesc =>
      'A friendly text here that explain why we need this information';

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
  String get interestsDesc =>
      'Select at least 3 topics that interest you, so we can recommend the best events for you!';

  @override
  String get updateIntrestErrror => 'Error updating interests.';

  @override
  String get updateIntrestSuccess => 'Interests updated successfully.';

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

  @override
  String get hiking => 'Hiking';

  @override
  String get biking => 'Biking';

  @override
  String get dancing => 'Dancing';

  @override
  String get cafe => 'Cafe';

  @override
  String get bar => 'Bar';

  @override
  String get movies => 'Movies';

  @override
  String get activity => 'Activity';

  @override
  String get dining => 'Dining';

  @override
  String get florist => 'Florist';

  @override
  String get grocery => 'Grocery';

  @override
  String get hospital => 'Hospital';

  @override
  String get laundry => 'Laundry';

  @override
  String get library => 'Library';

  @override
  String get mall => 'Mall';

  @override
  String get profilepicture => 'Profile Picture';

  @override
  String get removephoto => 'Remove Photo';

  @override
  String get changephoto => 'Change Photo';

  @override
  String get uploadaphoto => 'Upload a Photo';

  @override
  String get bio => 'Bio';

  @override
  String get email => 'Email';

  @override
  String get change => 'Change';

  @override
  String get savingchanges => 'Saving Changes';

  @override
  String get updateuserphotoerror =>
      'Error updating user photo, please try again.';

  @override
  String get deleteuserphotoerror =>
      'Error deleting user photo, please try again.';

  @override
  String get updateuserphotosuccess => 'User photo updated successfully.';

  @override
  String get updateusererror => 'Error updating user, please try again.';

  @override
  String get updateusersuccess => 'User updated successfully.';

  @override
  String get uploadphoto => 'Upload Photo';

  @override
  String get fromdevice => 'From Device';

  @override
  String get opencamera => 'Open Camera';

  @override
  String get updateemailaddress => 'Update Email Address';

  @override
  String get updateemailaddressdesc =>
      'Enter your new email address. We’ll send you a verification code.';

  @override
  String get updateemaillabelhint => 'Enter new email address';

  @override
  String get confirm => 'Confirm';

  @override
  String get updateuseremailerror =>
      'Error updating email address, please try again.';

  @override
  String get verifyemailaddress => 'Verify your email address';

  @override
  String verifyemailaddressdesc(String email) {
    return 'Enter the verification code we sent to your email: $email';
  }

  @override
  String get updatephonenumber => 'Update phone number';

  @override
  String get updatephonenumberdesc =>
      'Enter your new phone number. We’ll send you a verification code.';

  @override
  String get updatephonenumberlabelhint => 'Enter new phone number';

  @override
  String get updateuserphoneerror =>
      'Error updating phone number, please try again.';

  @override
  String get verifyphonenumber => 'Verify your phone number';

  @override
  String verifyphonenumberdesc(String phone) {
    return 'Enter the verification code we sent to $phone';
  }

  @override
  String get verifyphoneerror => 'Error verifying phone number, Invalid code.';

  @override
  String get updateLanguagePreferenceError =>
      'Error updating language preference.';

  @override
  String get updateLanguagePreferenceSuccess =>
      'Language preference updated successfully.';

  @override
  String get savingYourPreferences => 'Saving your preferences';

  @override
  String get pleaseWait => 'Please wait ...';

  @override
  String get updateSharePrivateDataError =>
      'Error updating data privacy preferences';

  @override
  String get updateSharePrivateDataSuccess =>
      'Data privacy preferences updated successfully';

  @override
  String get accountDeletionHeader1 =>
      'We’re sorry to see you go! By deleting your account, you will permanently remove all of your personal data from our system, including:';

  @override
  String get accountDeletionDetails =>
      '• Your profile information\n• Event history and RSVPs\n• Saved preferences and settings\n• Any payment information (if stored)';

  @override
  String get accountDeletionHeader2 => 'Once your account is deleted:';

  @override
  String get accountDeletionDetails2 =>
      '• You will no longer have access to your event history or saved preferences.\n• Any upcoming event registrations will be canceled.\n• This action is irreversible. You will need to create a new account to use the app again.';

  @override
  String get accountDeletionHeader3 =>
      'Are you sure you want to delete your account?';

  @override
  String get continuebtn => 'Continue';

  @override
  String toconfirmDelete(String delete) {
    return 'To confirm, please type \'$delete\' to permanently delete your account.​';
  }

  @override
  String get deleteAccountError => 'Error deleting account, please try again.';

  @override
  String get deleteMyAccount => 'DELETE MY ACCOUNT';

  @override
  String get cancel => 'CANCEL';

  @override
  String get delete => 'Delete';

  @override
  String get logout => 'Logout';

  @override
  String get internetError =>
      'No internet connection. Please check your connection and try again.';

  @override
  String get explore => 'Explore';

  @override
  String get happeningnow => 'Happening Now';

  @override
  String get djs => 'DJs';

  @override
  String get concerts => 'Concerts';

  @override
  String get getEventError => 'Failed to get events';

  @override
  String get all => 'All';

  @override
  String get attending => 'Attending';

  @override
  String get saved => 'Saved';

  @override
  String get noEvent => 'You Currently Have No Events';

  @override
  String get noEventDesc => 'Check back later for new events';

  @override
  String get noEventArround => 'No events around you';

  @override
  String get noEventRightNow => 'No events right now';

  @override
  String get search => 'Search';

  @override
  String get attend => 'Attend';

  @override
  String get moreInfo => 'More Info';

  @override
  String get save => 'Save';

  @override
  String get eventInfo => 'Event Info';

  @override
  String get host => 'Host';

  @override
  String get location => 'Location';

  @override
  String get reportAnIssue => 'Report an Issue';

  @override
  String get orderSummary => 'Order Summary';

  @override
  String get checkout => 'Checkout';

  @override
  String get subTotal => 'Subtotal';

  @override
  String get fees => 'Fees';

  @override
  String get total => 'Total';

  @override
  String get iAccept => 'I accept the';

  @override
  String get termsOfService => 'TRIBE Terms of Service';

  @override
  String get pay => 'Pay';

  @override
  String get orPaywithCard => 'Or pay with card';

  @override
  String get proceedToPayment => 'Proceed to Payment';

  @override
  String get orderComplete => 'Order Complete';

  @override
  String get orderCompleteDesc1 =>
      'Your order has been successfully completed. Below are the details';

  @override
  String get orderCompleteDesc2 =>
      'A confirmation email has been sent to you. You can also find this information in the Your Events tab.';

  @override
  String get gotoYourEvents => 'Go to Your Events';

  @override
  String get seeAllTickets => 'See All Tickets';

  @override
  String get trySearchingForEvents => 'Try searching for events';

  @override
  String get refresh => 'Refresh';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String get youHaveNoTicketPurchased =>
      'You have not purchased any tickets yet.';

  @override
  String get dateText => 'Date';

  @override
  String get locationText => 'Location';

  @override
  String get priceRangeText => 'Price Range';

  @override
  String get nearMeText => 'Near me';

  @override
  String get customText => 'Custom';

  @override
  String get searchRadiusText => 'Search Radius';

  @override
  String get applyFiltersText => 'Apply Filters';
}
