import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('pa'),
    Locale('pt'),
    Locale('zh'),
  ];

  /// Title text shown on the onboarding screen
  ///
  /// In en, this message translates to:
  /// **'Hangout with Friends, Rediscover your City.'**
  String get onboardingTitle;

  /// Button text for continuing with email
  ///
  /// In en, this message translates to:
  /// **'Continue with Email'**
  String get continueWithEmail;

  /// Button text for continuing with Apple
  ///
  /// In en, this message translates to:
  /// **'Continue with Apple'**
  String get continueWithApple;

  /// Button text for continuing with Google
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Text shown for agreeing to terms and privacy policy
  ///
  /// In en, this message translates to:
  /// **'By tapping Continue, you agree to our Terms and Privacy Policy'**
  String get termsAndPrivacy;

  /// Error message shown when Google authentication fails
  ///
  /// In en, this message translates to:
  /// **'An error occurred during Google authentication.'**
  String get googleAuthError;

  /// Message shown when Google authentication is successful
  ///
  /// In en, this message translates to:
  /// **'Google authentication was successful.'**
  String get googleAuthSuccess;

  /// Error message shown when Apple authentication fails
  ///
  /// In en, this message translates to:
  /// **'An error occurred during Apple authentication.'**
  String get appleAuthError;

  /// Message shown when Apple authentication is successful
  ///
  /// In en, this message translates to:
  /// **'Apple authentication was successful.'**
  String get appleAuthSuccess;

  /// Title for the second page of the sign-in process
  ///
  /// In en, this message translates to:
  /// **'Enter Code'**
  String get enterCode;

  /// Description for the first page of the sign-in process
  ///
  /// In en, this message translates to:
  /// **'Sign in or sign up with your email.'**
  String get signInDescription;

  /// Description for the second page of the sign-in process
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code we sent to your email: {email}'**
  String enterCodeDescription(String email);

  /// Label for the email address input field
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// Label for the verification code input field
  ///
  /// In en, this message translates to:
  /// **'Enter 6 digit code'**
  String get enter6DigitCode;

  /// Text for the 'Next' button
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Text for the 'Submit' button
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// Message shown when the email is sent successfully
  ///
  /// In en, this message translates to:
  /// **'Email sent successfully'**
  String get emailSentSuccess;

  /// Message shown when the user successfully signs in
  ///
  /// In en, this message translates to:
  /// **'Welcome to Tribe'**
  String get welcomeToTribe;

  /// Generic error message
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// Label for the full name input field
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// Hint text for full name input field.
  ///
  /// In en, this message translates to:
  /// **'What\'s Your Name?'**
  String get fullNameHint;

  /// Description for the full name field.
  ///
  /// In en, this message translates to:
  /// **'A friendly text here'**
  String get fullNameDesc;

  /// Hint text for phone number input field.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumberHint;

  /// Description for the phone number field.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get phoneNumberDesc;

  /// Description for the phone verification code field.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code we sent to your phone: {phone}'**
  String enterCodePhoneDesc(String phone);

  /// Label for the birthday input field.
  ///
  /// In en, this message translates to:
  /// **'Birthday'**
  String get birthday;

  /// Hint text for birthday input field.
  ///
  /// In en, this message translates to:
  /// **'When do you celebrate your birthday?'**
  String get birthdayHint;

  /// Description for the birthday field.
  ///
  /// In en, this message translates to:
  /// **'A friendly text here'**
  String get birthdayDesc;

  /// Label for the short bio input field.
  ///
  /// In en, this message translates to:
  /// **'Short Bio'**
  String get about;

  /// Hint text for the short bio input field.
  ///
  /// In en, this message translates to:
  /// **'Tell People About Yourself'**
  String get aboutHint;

  /// Description for the short bio field.
  ///
  /// In en, this message translates to:
  /// **'A friendly text here that explain why we need this information'**
  String get aboutDesc;

  /// Label for the Next button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextButton;

  /// Toast message for an error.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorToast;

  /// Toast message for a successful operation.
  ///
  /// In en, this message translates to:
  /// **'Operation successful'**
  String get successToast;

  /// Toast message when there is an error updating the phone number.
  ///
  /// In en, this message translates to:
  /// **'Error updating phone number.'**
  String get toastPhoneError;

  /// Toast message when the phone number is updated successfully.
  ///
  /// In en, this message translates to:
  /// **'Phone number updated successfully.'**
  String get toastPhoneSuccess;

  /// Toast message when there is an error verifying the phone number.
  ///
  /// In en, this message translates to:
  /// **'Error verifying phone.'**
  String get verifyPhoneError;

  /// Toast message when the phone number is verified successfully.
  ///
  /// In en, this message translates to:
  /// **'Phone verified successfully.'**
  String get verifyPhoneSuccess;

  /// Toast message when there is an error verifying the email address.
  ///
  /// In en, this message translates to:
  /// **'Error verifying email address invalid code.'**
  String get verifyEmailError;

  /// Toast message when there is an error registering the user.
  ///
  /// In en, this message translates to:
  /// **'An error occurred registering the user.'**
  String get registerUserError;

  /// Toast message when user information is saved successfully.
  ///
  /// In en, this message translates to:
  /// **'User information saved successfully.'**
  String get saveUserSuccess;

  /// Text displayed when navigating to the topics page.
  ///
  /// In en, this message translates to:
  /// **'Navigating to topics...'**
  String get navigateToTopics;

  /// Title text shown on the interests screen
  ///
  /// In en, this message translates to:
  /// **'One last thing…\nWhat interests you?'**
  String get interestsTitle;

  /// Description text shown on the interests screen
  ///
  /// In en, this message translates to:
  /// **'Select at least 3 topics that interest you, so we can recommend the best events for you!'**
  String get interestsDesc;

  /// Toast message when there is an error updating the interests.
  ///
  /// In en, this message translates to:
  /// **'Error updating interests.'**
  String get updateIntrestErrror;

  /// Toast message when the interests are updated successfully.
  ///
  /// In en, this message translates to:
  /// **'Interests updated successfully.'**
  String get updateIntrestSuccess;

  /// Text shown when an item is selected
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// Title text shown on the welcome screen
  ///
  /// In en, this message translates to:
  /// **'Hey {firstname}! \nAre You Ready to Rediscover Your City?'**
  String welcomeTitle(String firstname);

  /// Text for the 'Home' tab
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Text for the 'Radar' tab
  ///
  /// In en, this message translates to:
  /// **'Radar'**
  String get radar;

  /// Text for the 'Your Events' tab
  ///
  /// In en, this message translates to:
  /// **'Your Events'**
  String get yourEvents;

  /// Text for the 'Profile' tab
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Text for the 'Edit Profile' button
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// Text for the 'Preferences & Interests' button
  ///
  /// In en, this message translates to:
  /// **'Preferences & Interests'**
  String get preference;

  /// Text for the 'Preferred Interests' button
  ///
  /// In en, this message translates to:
  /// **'Preferred Interests'**
  String get preferredinterests;

  /// Text for the 'Notifications' button
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Text for the 'Language' button
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Text for the 'Account Settings' button
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get accountsettings;

  /// Text for the 'Data & Privacy Settings' button
  ///
  /// In en, this message translates to:
  /// **'Data & Privacy Settings'**
  String get dataprivacysettings;

  /// Text for the 'Account Deletion' button
  ///
  /// In en, this message translates to:
  /// **'Account Deletion'**
  String get accountdeletion;

  /// Text for the 'Legal & Policies' button
  ///
  /// In en, this message translates to:
  /// **'Legal & Policies'**
  String get legalpolicies;

  /// Text for the 'Terms of Service' button
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsofservice;

  /// Text for the 'Privacy Policy' button
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacypolicy;

  /// Text for the 'New events near you' button
  ///
  /// In en, this message translates to:
  /// **'New events near you'**
  String get neweventnearyou;

  /// Text for the 'Events Based on Your Interests' button
  ///
  /// In en, this message translates to:
  /// **'Events Based on Your Interests'**
  String get eventsbasedonyourinterests;

  /// Text for the 'Reminders for Attending Events' button
  ///
  /// In en, this message translates to:
  /// **'Reminders for Attending Events'**
  String get remainderforattendingevents;

  /// Text for the 'Exclusive Offers & Discounts' button
  ///
  /// In en, this message translates to:
  /// **'Exclusive Offers & Discounts'**
  String get exclusiveoffersdiscounts;

  /// Text for the 'App Updates & Announcements' button
  ///
  /// In en, this message translates to:
  /// **'App Updates & Announcements'**
  String get appupdatesannouncement;

  /// Text for the 'Use System Language' button
  ///
  /// In en, this message translates to:
  /// **'Use System Language'**
  String get usesystemlang;

  /// Text for the 'Select Language' button
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectlang;

  /// Text for the 'English' language
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Text for the 'Spanish' language
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// Text for the 'Save Changes' button
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get savechanges;

  /// Text for the 'Data & Privacy' button
  ///
  /// In en, this message translates to:
  /// **'Data & Privacy'**
  String get dataprivacy;

  /// Text for the 'Share Anonymized Data for Analytics' button
  ///
  /// In en, this message translates to:
  /// **'Share Anonymized Data for Analytics'**
  String get shareanonymizeddata;

  /// Text for the 'Blocked Accounts' button
  ///
  /// In en, this message translates to:
  /// **'Blocked Accounts'**
  String get blockedaccounts;

  /// Text for the 'Unblock' button
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// Text for the 'Hiking' interest
  ///
  /// In en, this message translates to:
  /// **'Hiking'**
  String get hiking;

  /// Text for the 'Biking' interest
  ///
  /// In en, this message translates to:
  /// **'Biking'**
  String get biking;

  /// Text for the 'Dancing' interest
  ///
  /// In en, this message translates to:
  /// **'Dancing'**
  String get dancing;

  /// Text for the 'Cafe' interest
  ///
  /// In en, this message translates to:
  /// **'Cafe'**
  String get cafe;

  /// Text for the 'Bar' interest
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get bar;

  /// Text for the 'Movies' interest
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get movies;

  /// Text for the 'Activity' interest
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// Text for the 'Dining' interest
  ///
  /// In en, this message translates to:
  /// **'Dining'**
  String get dining;

  /// Text for the 'Florist' interest
  ///
  /// In en, this message translates to:
  /// **'Florist'**
  String get florist;

  /// Text for the 'Grocery' interest
  ///
  /// In en, this message translates to:
  /// **'Grocery'**
  String get grocery;

  /// Text for the 'Hospital' interest
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get hospital;

  /// Text for the 'Laundry' interest
  ///
  /// In en, this message translates to:
  /// **'Laundry'**
  String get laundry;

  /// Text for the 'Library' interest
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// Text for the 'Mall' interest
  ///
  /// In en, this message translates to:
  /// **'Mall'**
  String get mall;

  /// Text for the 'Profile Picture' button
  ///
  /// In en, this message translates to:
  /// **'Profile Picture'**
  String get profilepicture;

  /// Text for the 'Remove Photo' button
  ///
  /// In en, this message translates to:
  /// **'Remove Photo'**
  String get removephoto;

  /// Text for the 'Change Photo' button
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changephoto;

  /// Text for the 'Upload a Photo' button
  ///
  /// In en, this message translates to:
  /// **'Upload a Photo'**
  String get uploadaphoto;

  /// Text for the 'Bio' button
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// Text for the 'Email' button
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Text for the 'Change' button
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// Text for the 'Saving Changes' button
  ///
  /// In en, this message translates to:
  /// **'Saving Changes'**
  String get savingchanges;

  /// Toast message when there is an error updating the user photo.
  ///
  /// In en, this message translates to:
  /// **'Error updating user photo, please try again.'**
  String get updateuserphotoerror;

  /// Toast message when there is an error deleting the user photo.
  ///
  /// In en, this message translates to:
  /// **'Error deleting user photo, please try again.'**
  String get deleteuserphotoerror;

  /// Toast message when the user photo is updated successfully.
  ///
  /// In en, this message translates to:
  /// **'User photo updated successfully.'**
  String get updateuserphotosuccess;

  /// Toast message when there is an error updating the user.
  ///
  /// In en, this message translates to:
  /// **'Error updating user, please try again.'**
  String get updateusererror;

  /// Toast message when the user is updated successfully.
  ///
  /// In en, this message translates to:
  /// **'User updated successfully.'**
  String get updateusersuccess;

  /// Text for the 'Upload Photo' button
  ///
  /// In en, this message translates to:
  /// **'Upload Photo'**
  String get uploadphoto;

  /// Text for the 'From Device' button
  ///
  /// In en, this message translates to:
  /// **'From Device'**
  String get fromdevice;

  /// Text for the 'Open Camera' button
  ///
  /// In en, this message translates to:
  /// **'Open Camera'**
  String get opencamera;

  /// Text for the 'Update Email Address' button
  ///
  /// In en, this message translates to:
  /// **'Update Email Address'**
  String get updateemailaddress;

  /// Description for the 'Update Email Address' field.
  ///
  /// In en, this message translates to:
  /// **'Enter your new email address. We’ll send you a verification code.'**
  String get updateemailaddressdesc;

  /// Hint text for the new email address input field.
  ///
  /// In en, this message translates to:
  /// **'Enter new email address'**
  String get updateemaillabelhint;

  /// Text for the 'Confirm' button
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// Toast message when there is an error updating the email address.
  ///
  /// In en, this message translates to:
  /// **'Error updating email address, please try again.'**
  String get updateuseremailerror;

  /// Text for the 'Verify Email Address' button
  ///
  /// In en, this message translates to:
  /// **'Verify your email address'**
  String get verifyemailaddress;

  /// Description for the 'Verify Email Address' field.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code we sent to your email: {email}'**
  String verifyemailaddressdesc(String email);

  /// Text for the 'Update Phone Number' button
  ///
  /// In en, this message translates to:
  /// **'Update phone number'**
  String get updatephonenumber;

  /// Description for the 'Update Phone Number' field.
  ///
  /// In en, this message translates to:
  /// **'Enter your new phone number. We’ll send you a verification code.'**
  String get updatephonenumberdesc;

  /// Hint text for the new phone number input field.
  ///
  /// In en, this message translates to:
  /// **'Enter new phone number'**
  String get updatephonenumberlabelhint;

  /// Toast message when there is an error updating the phone number.
  ///
  /// In en, this message translates to:
  /// **'Error updating phone number, please try again.'**
  String get updateuserphoneerror;

  /// Text for the 'Verify Phone Number' button
  ///
  /// In en, this message translates to:
  /// **'Verify your phone number'**
  String get verifyphonenumber;

  /// Description for the 'Verify Phone Number' field.
  ///
  /// In en, this message translates to:
  /// **'Enter the verification code we sent to {phone}'**
  String verifyphonenumberdesc(String phone);

  /// Toast message when there is an error verifying the phone number.
  ///
  /// In en, this message translates to:
  /// **'Error verifying phone number, Invalid code.'**
  String get verifyphoneerror;

  /// Toast message when there is an error updating the language preference.
  ///
  /// In en, this message translates to:
  /// **'Error updating language preference.'**
  String get updateLanguagePreferenceError;

  /// Toast message when the language preference is updated successfully.
  ///
  /// In en, this message translates to:
  /// **'Language preference updated successfully.'**
  String get updateLanguagePreferenceSuccess;

  /// Text for the 'Saving your preferences' button
  ///
  /// In en, this message translates to:
  /// **'Saving your preferences'**
  String get savingYourPreferences;

  /// Text for the 'Please wait' button
  ///
  /// In en, this message translates to:
  /// **'Please wait ...'**
  String get pleaseWait;

  /// Toast message when there is an error updating the share private data preference.
  ///
  /// In en, this message translates to:
  /// **'Error updating data privacy preferences'**
  String get updateSharePrivateDataError;

  /// Toast message when the share private data preference is updated successfully.
  ///
  /// In en, this message translates to:
  /// **'Data privacy preferences updated successfully'**
  String get updateSharePrivateDataSuccess;

  /// Text for the 'Account Deletion Header 1' button
  ///
  /// In en, this message translates to:
  /// **'We’re sorry to see you go! By deleting your account, you will permanently remove all of your personal data from our system, including:'**
  String get accountDeletionHeader1;

  /// Text for the 'Account Deletion Details' button
  ///
  /// In en, this message translates to:
  /// **'• Your profile information\n• Event history and RSVPs\n• Saved preferences and settings\n• Any payment information (if stored)'**
  String get accountDeletionDetails;

  /// Text for the 'Account Deletion Header 2' button
  ///
  /// In en, this message translates to:
  /// **'Once your account is deleted:'**
  String get accountDeletionHeader2;

  /// Text for the 'Account Deletion Details 2' button
  ///
  /// In en, this message translates to:
  /// **'• You will no longer have access to your event history or saved preferences.\n• Any upcoming event registrations will be canceled.\n• This action is irreversible. You will need to create a new account to use the app again.'**
  String get accountDeletionDetails2;

  /// Text for the 'Account Deletion Header 3' button
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account?'**
  String get accountDeletionHeader3;

  /// Text for the 'Continue' button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continuebtn;

  /// Text for the 'To confirm delete' button
  ///
  /// In en, this message translates to:
  /// **'To confirm, please type \'{delete}\' to permanently delete your account.​'**
  String toconfirmDelete(String delete);

  /// Toast message when there is an error deleting the account.
  ///
  /// In en, this message translates to:
  /// **'Error deleting account, please try again.'**
  String get deleteAccountError;

  /// Text for the 'Delete My Account' button
  ///
  /// In en, this message translates to:
  /// **'DELETE MY ACCOUNT'**
  String get deleteMyAccount;

  /// Text for the 'Cancel' button
  ///
  /// In en, this message translates to:
  /// **'CANCEL'**
  String get cancel;

  /// Text for the 'Delete' button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Text for the 'Logout' button
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Error message shown when there is no internet connection
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please check your connection and try again.'**
  String get internetError;

  /// Text for the 'Explore' button
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// Text for the 'Happening Now' button
  ///
  /// In en, this message translates to:
  /// **'Happening Now'**
  String get happeningnow;

  /// Text for the 'DJs' button
  ///
  /// In en, this message translates to:
  /// **'DJs'**
  String get djs;

  /// Text for the 'Concerts' button
  ///
  /// In en, this message translates to:
  /// **'Concerts'**
  String get concerts;

  /// Error message shown when there is an error getting events
  ///
  /// In en, this message translates to:
  /// **'Failed to get events'**
  String get getEventError;

  /// Text for the 'All' button
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Text for the 'Attending' button
  ///
  /// In en, this message translates to:
  /// **'Attending'**
  String get attending;

  /// Text for the 'Saved' button
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// Error message shown when there are no events
  ///
  /// In en, this message translates to:
  /// **'You Currently Have No Events'**
  String get noEvent;

  /// Description for the no events message
  ///
  /// In en, this message translates to:
  /// **'Check back later for new events'**
  String get noEventDesc;

  /// Error message shown when there are no events around you
  ///
  /// In en, this message translates to:
  /// **'No events around you'**
  String get noEventArround;

  /// Error message shown when there are no events right now
  ///
  /// In en, this message translates to:
  /// **'No events right now'**
  String get noEventRightNow;

  /// Text for the 'Search' button
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Text for the 'Attend' button
  ///
  /// In en, this message translates to:
  /// **'Attend'**
  String get attend;

  /// Text for the 'More Info' button
  ///
  /// In en, this message translates to:
  /// **'More Info'**
  String get moreInfo;

  /// Text for the 'Save' button
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Text for the 'Event Info' text
  ///
  /// In en, this message translates to:
  /// **'Event Info'**
  String get eventInfo;

  /// Text for the 'Host' text
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get host;

  /// Text for the 'Location' text
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// Text for the 'Report an Issue' button
  ///
  /// In en, this message translates to:
  /// **'Report an Issue'**
  String get reportAnIssue;

  /// Text for the 'Order Summary' text
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// Text for the 'Checkout' text
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// Text for the 'Subtotal' text
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subTotal;

  /// Text for the 'Fees' text
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get fees;

  /// Text for the 'Total' text
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Text for the 'I accept the' text
  ///
  /// In en, this message translates to:
  /// **'I accept the'**
  String get iAccept;

  /// Text for the 'Terms of Service' text
  ///
  /// In en, this message translates to:
  /// **'TRIBE Terms of Service'**
  String get termsOfService;

  /// Text for the 'Pay' button
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// Text for the 'Or pay with card' text
  ///
  /// In en, this message translates to:
  /// **'Or pay with card'**
  String get orPaywithCard;

  /// Text for the 'Proceed to Payment' button
  ///
  /// In en, this message translates to:
  /// **'Proceed to Payment'**
  String get proceedToPayment;

  /// Text for the 'Order Complete' text
  ///
  /// In en, this message translates to:
  /// **'Order Complete'**
  String get orderComplete;

  /// Description for the 'Order Complete' text
  ///
  /// In en, this message translates to:
  /// **'Your order has been successfully completed. Below are the details'**
  String get orderCompleteDesc1;

  /// Description for the 'Order Complete' text
  ///
  /// In en, this message translates to:
  /// **'A confirmation email has been sent to you. You can also find this information in the Your Events tab.'**
  String get orderCompleteDesc2;

  /// Text for the 'Go to Your Events' button
  ///
  /// In en, this message translates to:
  /// **'Go to Your Events'**
  String get gotoYourEvents;

  /// Text for the 'See All Tickets' text
  ///
  /// In en, this message translates to:
  /// **'See All Tickets'**
  String get seeAllTickets;

  /// Text for the 'Try searching for events' text
  ///
  /// In en, this message translates to:
  /// **'Try searching for events'**
  String get trySearchingForEvents;

  /// Text for the 'Refresh' button
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// Text for the 'No notifications yet' text
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// Text for the 'You have not purchased any tickets yet.' text
  ///
  /// In en, this message translates to:
  /// **'You have not purchased any tickets yet.'**
  String get youHaveNoTicketPurchased;

  /// Text name for 'Date'
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateText;

  /// Text name for 'Location'
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationText;

  /// Text name for 'Price Range'
  ///
  /// In en, this message translates to:
  /// **'Price Range'**
  String get priceRangeText;

  /// Text name for 'Near me'
  ///
  /// In en, this message translates to:
  /// **'Near me'**
  String get nearMeText;

  /// Text name for 'Custom'
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customText;

  /// Text  for 'Search Radius'
  ///
  /// In en, this message translates to:
  /// **'Search Radius'**
  String get searchRadiusText;

  /// Text  for 'Apply Filters'
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFiltersText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'es',
    'fr',
    'ja',
    'pa',
    'pt',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'pa':
      return AppLocalizationsPa();
    case 'pt':
      return AppLocalizationsPt();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
