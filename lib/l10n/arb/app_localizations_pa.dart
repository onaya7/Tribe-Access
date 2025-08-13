// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get onboardingTitle =>
      'ਦੋਸਤਾਂ ਨਾਲ ਹੈਂਗਆਊਟ ਕਰੋ, ਆਪਣੇ ਸ਼ਹਿਰ ਨੂੰ ਮੁੜ ਖੋਜੋ।';

  @override
  String get continueWithEmail => 'ਈਮੇਲ ਨਾਲ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get continueWithApple => 'ਐਪਲ ਨਾਲ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get continueWithGoogle => 'ਗੂਗਲ ਨਾਲ ਜਾਰੀ ਰੱਖੋ';

  @override
  String get termsAndPrivacy =>
      'ਜਾਰੀ ਕਰਨ ਨਾਲ, ਤੁਸੀਂ ਸਾਡੀਆਂ ਸ਼ਰਤਾਂ ਅਤੇ ਪ੍ਰਾਈਵੇਸੀ ਪਾਲਿਸੀ ਨਾਲ ਸਹਿਮਤ ਹੋ ਜਾਂਦੇ ਹੋ';

  @override
  String get googleAuthError => 'ਗੂਗਲ ਪ੍ਰਮਾਣਿਕਤਾ ਦੌਰਾਨ ਇੱਕ ਗਲਤੀ ਹੋਈ।';

  @override
  String get googleAuthSuccess => 'ਗੂਗਲ ਪ੍ਰਮਾਣਿਕਤਾ ਸਫਲ ਰਹੀ।';

  @override
  String get appleAuthError => 'ਐਪਲ ਪ੍ਰਮਾਣਿਕਤਾ ਦੌਰਾਨ ਇੱਕ ਗਲਤੀ ਹੋਈ।';

  @override
  String get appleAuthSuccess => 'ਐਪਲ ਪ੍ਰਮਾਣਿਕਤਾ ਸਫਲ ਰਹੀ।';

  @override
  String get enterCode => 'ਕੋਡ ਦਰਜ ਕਰੋ';

  @override
  String get signInDescription => 'ਆਪਣੇ ਈਮੇਲ ਨਾਲ ਸਾਈਨ ਇਨ ਜਾਂ ਸਾਈਨ ਅੱਪ ਕਰੋ।';

  @override
  String enterCodeDescription(String email) {
    return 'ਦਰਜ ਕਰੋ ਵੈਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਜੋ ਅਸੀਂ ਤੁਹਾਡੇ ਈਮੇਲ ਤੇ ਭੇਜਿਆ ਹੈ: $email';
  }

  @override
  String get emailAddress => 'ਈਮੇਲ ਪਤਾ';

  @override
  String get enter6DigitCode => '6 ਅੰਕਾਂ ਦਾ ਕੋਡ ਦਰਜ ਕਰੋ';

  @override
  String get next => 'ਅਗਲਾ';

  @override
  String get submit => 'ਜਮ੍ਹਾਂ ਕਰੋ';

  @override
  String get emailSentSuccess => 'ਈਮੇਲ ਸਫਲਤਾਪੂਰਵਕ ਭੇਜੀ ਗਈ';

  @override
  String get welcomeToTribe => 'ਟਰਾਈਬ ਵਿੱਚ ਜੀ ਆਇਆਂ ਨੂੰ';

  @override
  String get errorOccurred => 'ਇੱਕ ਗਲਤੀ ਹੋਈ';

  @override
  String get fullName => 'ਪੂਰਾ ਨਾਮ';

  @override
  String get fullNameHint => 'ਤੁਹਾਡ�� ਨਾਮ ਕੀ ਹੈ?';

  @override
  String get fullNameDesc => 'ਇੱਥੇ ਇੱਕ ਦੋਸਤਾਨਾ ਪਾਠ ਹੈ';

  @override
  String get phoneNumberHint => 'ਫੋਨ ਨੰਬਰ';

  @override
  String get phoneNumberDesc => 'ਆਪਣਾ ਫੋਨ ਨੰਬਰ ਦਰਜ ਕਰੋ';

  @override
  String enterCodePhoneDesc(String phone) {
    return 'ਦਰਜ ਕਰੋ ਵੈਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਜੋ ਅਸੀਂ ਤੁਹਾਡੇ ਫੋਨ ਤੇ ਭੇਜਿਆ ਹੈ: $phone';
  }

  @override
  String get birthday => 'ਜਨਮ ਦਿਨ';

  @override
  String get birthdayHint => 'ਤੁਸੀਂ ਆਪਣਾ ਜਨਮ ਦਿਨ ਕਦੋਂ ਮਨਾਉਂਦੇ ਹੋ?';

  @override
  String get birthdayDesc => 'ਇੱਥੇ ਇੱਕ ਦੋਸਤਾਨਾ ਪਾਠ ਹੈ';

  @override
  String get about => 'ਛੋਟੀ ਜੀਵਨੀ';

  @override
  String get aboutHint => 'ਲੋਕਾਂ ਨੂੰ ਆਪਣੇ ਬਾਰੇ ਦੱਸੋ';

  @override
  String get aboutDesc =>
      'ਇੱਥੇ ਇੱਕ ਦੋਸਤਾਨਾ ਪਾਠ ਹੈ ਜੋ ਸਮਝਾਉਂਦਾ ਹੈ ਕਿ ਸਾਨੂੰ ਇਹ ਜਾਣਕਾਰੀ ਕਿਉਂ ਚਾਹੀਦੀ ਹੈ';

  @override
  String get nextButton => 'ਅਗਲਾ';

  @override
  String get errorToast => 'ਇੱਕ ਗਲਤੀ ਹੋਈ';

  @override
  String get successToast => 'ਕਾਰਵਾਈ ਸਫਲ ਰਹੀ';

  @override
  String get toastPhoneError => 'ਫੋਨ ਨੰਬਰ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ।';

  @override
  String get toastPhoneSuccess => 'ਫੋਨ ਨੰਬਰ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋ ਗਿਆ।';

  @override
  String get verifyPhoneError => 'ਫੋਨ ਪ੍ਰਮਾਣਿਕਤਾ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ।';

  @override
  String get verifyPhoneSuccess => 'ਫੋਨ ਸਫਲਤਾਪੂਰਵਕ ਪ੍ਰਮਾਣਿਕਤਾ ਹੋ ਗਿਆ।';

  @override
  String get verifyEmailError => 'ਈਮੇਲ ਪਤਾ ਪ੍ਰਮਾਣਿਕਤਾ ਕਰਨ ਵਿੱਚ ਗਲਤੀ, ਅਵੈਧ ਕੋਡ।';

  @override
  String get registerUserError => 'ਉਪਭੋਗਤਾ ਨੂੰ ਰਜਿਸਟਰ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ।';

  @override
  String get saveUserSuccess => 'ਉਪਭੋਗਤਾ ਜਾਣਕਾਰੀ ਸਫਲਤਾਪੂਰਵਕ ਸੰਭਾਲੀ ਗਈ।';

  @override
  String get navigateToTopics => 'ਵਿਸ਼ਿਆਂ ਵੱਲ ਜਾ ਰਹੇ ਹਾਂ...';

  @override
  String get interestsTitle => 'ਇੱਕ ਆਖਰੀ ਗੱਲ...\nਤੁਹਾਨੂੰ ਕੀ ਦਿਲਚਸਪੀ ਹੈ?';

  @override
  String get interestsDesc =>
      'ਘੱਟੋ ਘੱਟ 3 ਵਿਸ਼ਿਆਂ ਦੀ ਚੋਣ ਕਰੋ ਜੋ ਤੁਹਾਨੂੰ ਦਿਲਚਸਪੀ ਦਿੰਦੇ ਹਨ, ਤਾਂ ਜੋ ਅਸੀਂ ਤੁਹਾਨੂੰ ਸਭ ਤੋਂ ਵਧੀਆ ਸਮਾਗਮਾਂ ਦੀ ਸਿਫਾਰਸ਼ ਕਰ ਸਕੀਏ!';

  @override
  String get updateIntrestErrror => 'ਦਿਲਚਸਪੀਆਂ ਨੂੰ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ।';

  @override
  String get updateIntrestSuccess => 'ਦਿਲਚਸਪੀਆਂ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋ ਗਈਆਂ।';

  @override
  String get selected => 'ਚੁਣਿਆ ਗਿਆ';

  @override
  String welcomeTitle(String firstname) {
    return 'ਹੈਲੋ $firstname! \nਕੀ ਤੁਸੀਂ ਆਪਣੇ ਸ਼ਹਿਰ ਨੂੰ ਮੁੜ ਖੋਜਣ ਲਈ ਤਿਆਰ ਹੋ?';
  }

  @override
  String get home => 'ਮੁੱਖ';

  @override
  String get radar => 'ਰੇਡਾਰ';

  @override
  String get yourEvents => 'ਤੁਹਾਡੇ ਸਮਾਗਮ';

  @override
  String get profile => 'ਪ੍ਰੋਫਾਈਲ';

  @override
  String get editProfile => 'ਪ੍ਰੋਫਾਈਲ ਸੋਧੋ';

  @override
  String get preference => 'ਪਸੰਦ ਅਤੇ ਦਿਲਚਸਪੀਆਂ';

  @override
  String get preferredinterests => 'ਪਸੰਦੀਦਾ ਦਿਲਚਸਪੀਆਂ';

  @override
  String get notifications => 'ਨੋਟੀਫਿਕੇਸ਼ਨ';

  @override
  String get language => 'ਭਾਸ਼ਾ';

  @override
  String get accountsettings => 'ਖਾਤਾ ਸੈਟਿੰਗਜ਼';

  @override
  String get dataprivacysettings => 'ਡੇਟਾ ਅਤੇ ਪ੍ਰਾਈਵੇਸੀ ਸੈਟਿੰਗਜ਼';

  @override
  String get accountdeletion => 'ਖਾਤਾ ਮਿਟਾਉਣ';

  @override
  String get legalpolicies => 'ਕਾਨੂੰਨੀ ਅਤੇ ਨੀਤੀਆਂ';

  @override
  String get termsofservice => 'ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ';

  @override
  String get privacypolicy => 'ਪ੍ਰਾਈਵੇਸੀ ਨੀਤੀ';

  @override
  String get neweventnearyou => 'ਤੁਹਾਡੇ ਨੇੜੇ ਨਵੇਂ ਸਮਾਗਮ';

  @override
  String get eventsbasedonyourinterests =>
      'ਤੁਹਾਡੀਆਂ ਦਿਲਚਸਪੀਆਂ ਉੱਤੇ ਆਧਾਰਿਤ ਸਮਾਗਮ';

  @override
  String get remainderforattendingevents => 'ਸਮਾਗਮਾਂ ਵਿੱਚ ਭਾਗ ਲੈਣ ਲਈ ਰਿਮਾਈਂਡਰ';

  @override
  String get exclusiveoffersdiscounts => 'ਖਾਸ ਪੇਸ਼ਕਸ਼ਾਂ ਅਤੇ ਛੂਟਾਂ';

  @override
  String get appupdatesannouncement => 'ਐਪ ਅੱਪਡੇਟਸ ਅਤੇ ਐਲਾਨ';

  @override
  String get usesystemlang => 'ਸਿਸਟਮ ਭਾਸ਼ਾ ਵਰਤੋਂ ਕਰੋ';

  @override
  String get selectlang => 'ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get english => 'ਅੰਗਰੇਜ਼ੀ';

  @override
  String get spanish => 'ਸਪੈਨਿਸ਼';

  @override
  String get savechanges => 'ਤਬਦੀਲੀਆਂ ਸੰਭਾਲੋ';

  @override
  String get dataprivacy => 'ਡੇਟਾ ਅਤੇ ਪ੍ਰਾਈਵੇਸੀ';

  @override
  String get shareanonymizeddata => 'ਵਿਸ਼ਲੇਸ਼ਣ ਲਈ ਗੁਮਨਾਮ ਡੇਟਾ ਸਾਂਝਾ ਕਰੋ';

  @override
  String get blockedaccounts => 'ਬਲਾਕ ਕੀਤੇ ਖਾਤੇ';

  @override
  String get unblock => 'ਅਣਬਲਾਕ ਕਰੋ';

  @override
  String get hiking => 'ਹਾਈਕਿੰਗ';

  @override
  String get biking => 'ਬਾਈਕਿੰਗ';

  @override
  String get dancing => 'ਨਾਚਣਾ';

  @override
  String get cafe => 'ਕੈਫੇ';

  @override
  String get bar => 'ਬਾਰ';

  @override
  String get movies => 'ਫਿਲਮਾਂ';

  @override
  String get activity => 'ਕ੍ਰਿਆਕਲਾਪ';

  @override
  String get dining => 'ਖਾਣਾ';

  @override
  String get florist => 'ਫੁਲਵਾੜੀ';

  @override
  String get grocery => 'ਗਰੋਸਰੀ';

  @override
  String get hospital => 'ਹਸਪਤਾਲ';

  @override
  String get laundry => 'ਲਾਂਡਰੀ';

  @override
  String get library => 'ਲਾਇਬ੍ਰੇਰੀ';

  @override
  String get mall => 'ਮਾਲ';

  @override
  String get profilepicture => 'ਪ੍ਰੋਫਾਈਲ ਤਸਵੀਰ';

  @override
  String get removephoto => 'ਫੋਟੋ ਹਟਾਓ';

  @override
  String get changephoto => 'ਫੋਟੋ ਬਦਲੋ';

  @override
  String get uploadaphoto => 'ਫੋਟੋ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get bio => 'ਜੀਵਨੀ';

  @override
  String get email => 'ਈਮੇਲ';

  @override
  String get change => 'ਬਦਲੋ';

  @override
  String get savingchanges => 'ਤਬਦੀਲੀਆਂ ਸੰਭਾਲੀ ਜਾ ਰਹੀਆਂ ਹਨ';

  @override
  String get updateuserphotoerror =>
      'ਉਪਭੋਗਤਾ ਦੀ ਫੋਟੋ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get deleteuserphotoerror =>
      'ਉਪਭੋਗਤਾ ਦੀ ਫੋਟੋ ਮਿਟਾਉਣ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get updateuserphotosuccess =>
      'ਉਪਭੋਗਤਾ ਦੀ ਫੋਟੋ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋ ਗਈ।';

  @override
  String get updateusererror =>
      'ਉਪਭੋਗਤਾ ਨੂੰ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get updateusersuccess => 'ਉਪਭੋਗਤਾ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋ ਗਿਆ।';

  @override
  String get uploadphoto => 'ਫੋਟੋ ਅੱਪਲੋਡ ਕਰੋ';

  @override
  String get fromdevice => 'ਜੰਤਰ ਤੋਂ';

  @override
  String get opencamera => 'ਕੈਮਰਾ ਖੋਲ੍ਹੋ';

  @override
  String get updateemailaddress => 'ਈਮੇਲ ਪਤਾ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get updateemailaddressdesc =>
      'ਆਪਣਾ ਨਵਾਂ ਈਮੇਲ ਪਤਾ ਦਰਜ ਕਰੋ। ਅਸੀਂ ਤੁਹਾਨੂੰ ਇੱਕ ਵੈਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਭੇਜਾਂਗੇ।';

  @override
  String get updateemaillabelhint => 'ਨਵਾਂ ਈਮੇਲ ਪਤਾ ਦਰਜ ਕਰੋ';

  @override
  String get confirm => 'ਪੁਸ਼ਟੀ ਕਰੋ';

  @override
  String get updateuseremailerror =>
      'ਈਮੇਲ ਪਤਾ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ��';

  @override
  String get verifyemailaddress => 'ਆਪਣਾ ਈਮੇਲ ਪਤਾ ਪ੍ਰਮਾਣਿਕਤਾ ਕਰੋ';

  @override
  String verifyemailaddressdesc(String email) {
    return 'ਦਰਜ ਕਰੋ ਵੈਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਜੋ ਅਸੀਂ ਤੁਹਾਡੇ ਈਮੇਲ ਤੇ ਭੇਜਿਆ ਹੈ: $email';
  }

  @override
  String get updatephonenumber => 'ਫੋਨ ਨੰਬਰ ਅੱਪਡੇਟ ਕਰੋ';

  @override
  String get updatephonenumberdesc =>
      'ਆਪਣਾ ਨਵਾਂ ਫੋਨ ਨੰਬਰ ਦਰਜ ਕਰੋ। ਅਸੀਂ ਤੁਹਾਨੂੰ ਇੱਕ ਵੈਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਭੇਜਾਂਗੇ।';

  @override
  String get updatephonenumberlabelhint => 'ਨਵਾਂ ਫੋਨ ਨੰਬਰ ਦਰਜ ਕਰੋ';

  @override
  String get updateuserphoneerror =>
      'ਫੋਨ ਨੰਬਰ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get verifyphonenumber => 'ਆਪਣਾ ਫੋਨ ਨੰਬਰ ਪ੍ਰਮਾਣਿਕਤਾ ਕਰੋ';

  @override
  String verifyphonenumberdesc(String phone) {
    return 'ਦਰਜ ਕਰੋ ਵੈਰੀਫਿਕੇਸ਼ਨ ਕੋਡ ਜੋ ਅਸੀਂ $phone ਤੇ ਭੇਜਿਆ ਹੈ';
  }

  @override
  String get verifyphoneerror =>
      'ਫੋਨ ਨੰਬਰ ਪ੍ਰ��ਾਣਿਕਤਾ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਅਵੈਧ ਕੋਡ।';

  @override
  String get updateLanguagePreferenceError =>
      'ਭਾਸ਼ਾ ਪਸੰਦ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ।';

  @override
  String get updateLanguagePreferenceSuccess =>
      'ਭਾਸ਼ਾ ਪਸੰਦ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋ ਗਈ।';

  @override
  String get savingYourPreferences => 'ਤੁਹਾਡੀਆਂ ਪਸੰਦਾਂ ਸੰਭਾਲੀ ਜਾ ਰਹੀਆਂ ਹਨ';

  @override
  String get pleaseWait => 'ਕਿਰਪਾ ਕਰਕੇ ਉਡੀਕ ਕਰੋ...';

  @override
  String get updateSharePrivateDataError =>
      'ਡੇਟਾ ਪ੍ਰਾਈਵੇਸੀ ਪਸੰਦਾਂ ਅੱਪਡੇਟ ਕਰਨ ਵਿੱਚ ਗਲਤੀ ਹੋਈ';

  @override
  String get updateSharePrivateDataSuccess =>
      'ਡੇਟਾ ਪ੍ਰਾਈਵੇਸੀ ਪਸੰਦਾਂ ਸਫਲਤਾਪੂਰਵਕ ਅੱਪਡੇਟ ਹੋ ਗਈਆਂ';

  @override
  String get accountDeletionHeader1 =>
      'ਅਸੀਂ ਤੁਹਾਨੂੰ ਜਾਂਦਾ ਵੇਖ ਕੇ ਅਫ਼ਸੋਸ ਕਰਦੇ ਹਾਂ! ਆਪਣਾ ਖਾਤਾ ਮਿਟਾਉਣ ਨਾਲ, ਤੁਸੀਂ ਆਪਣੀਆਂ ਸਾਰੀਆਂ ਵਿਅਕਤੀਗਤ ਜਾਣਕਾਰੀਆਂ ਸਾਡੀ ਪ੍ਰਣਾਲੀ ਵਿੱਚੋਂ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾ ਦੇਵੋਗੇ, ਜਿਸ ਵਿੱਚ ਸ਼ਾਮਲ ਹਨ:';

  @override
  String get accountDeletionDetails =>
      '• ਤੁਹਾਡੀ ਪ੍ਰੋਫਾਈਲ ਜਾਣਕਾਰੀ\n• ਸਮਾਗਮ ਇਤਿਹਾਸ ਅਤੇ ਆਰਐਸਵੀਪੀਜ਼\n• ਸੰਭਾਲੀਆਂ ਗਈਆਂ ਪਸੰਦਾਂ ਅਤੇ ਸੈਟਿੰਗਜ਼\n• ਕੋਈ ਵੀ ਭੁਗਤਾਨ ਜਾਣਕਾਰੀ (ਜੇਕਰ ਸਟੋਰ ਕੀਤੀ ਹੋਈ ਹੈ)';

  @override
  String get accountDeletionHeader2 => 'ਇੱਕ ਵਾਰ ਤੁਹਾਡਾ ਖਾਤਾ ਮਿਟਾਇਆ ਜਾਵੇਗਾ:';

  @override
  String get accountDeletionDetails2 =>
      '• ਤੁਸੀਂ ਆਪਣੇ ਸਮਾਗਮ ਇਤਿਹਾਸ ਜਾਂ ਸੰਭਾਲੀਆਂ ਗਈਆਂ ਪਸੰਦਾਂ ਤੱਕ ਪਹੁੰਚ ਨਹੀਂ ਰਹੇਗੀ।\n• ਕੋਈ ਵੀ ਆਉਣ ਵਾਲੇ ਸਮਾਗਮ ਰਜਿਸਟ੍ਰੇਸ਼ਨ ਰੱਦ ਕਰ ਦਿੱਤੇ ਜਾਣਗੇ।\n• ਇਹ ਕਾਰਵਾਈ ਅਣਪਛਾਤੀ ਹੈ। ਐਪ ਨੂੰ ਮੁੜ ਵਰਤਣ ਲਈ ਤੁਹਾਨੂੰ ਇੱਕ ਨਵਾਂ ਖਾਤਾ ਬਣਾਉਣਾ ਪਵੇਗਾ।';

  @override
  String get accountDeletionHeader3 =>
      'ਕੀ ਤੁਸੀਂ ਪੱਕਾ ਆਪਣਾ ਖਾਤਾ ਮਿਟਾਉਣਾ ਚਾਹੁੰਦੇ ਹੋ?';

  @override
  String get continuebtn => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String toconfirmDelete(String delete) {
    return 'ਪੁਸ਼ਟੀ ਕਰਨ ਲਈ, ਕਿਰਪਾ ਕਰਕੇ \'$delete\' ਟਾਈਪ ਕਰੋ ਤਾਂ ਜੋ ਤੁਹਾਡਾ ਖਾਤਾ ਹਮੇਸ਼ਾ ਲਈ ਮਿਟਾ ਦਿੱਤਾ ਜਾਵੇ।​';
  }

  @override
  String get deleteAccountError =>
      'ਖਾਤਾ ਮਿਟਾਉਣ ਵਿੱਚ ਗਲਤੀ ਹੋਈ, ਕਿਰਪਾ ਕਰਕੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get deleteMyAccount => 'ਮੇਰਾ ਖਾਤਾ ਮਿਟਾਓ';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get delete => 'ਮਿਟਾਓ';

  @override
  String get logout => 'ਲੌਗ ਆਉਟ';

  @override
  String get internetError =>
      'ਕੁਝ ਗਲਤੀ ਹੋ ਗਈ ਹੈ, ਕਿਰਪਾ ਕਰਕੇ ਇੰਟਰਨੈੱਟ ਕਨੈਕਸ਼ਨ ਚੈੱਕ ਕਰੋ ਅਤੇ ਮੁੜ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get explore => 'ਖੋਜੋ';

  @override
  String get happeningnow => 'ਹੁਣ ਹੋ ਰਿਹਾ ਹੈ';

  @override
  String get djs => 'ਡੀਜੇ';

  @override
  String get concerts => 'ਕੰਸਰਟ';

  @override
  String get getEventError => 'ਇਵੈਂਟ ਪ੍ਰਾਪਤ ਕਰਨ ਵਿੱਚ ਅਸਫਲ';

  @override
  String get all => 'ਸਾਰੇ';

  @override
  String get attending => 'ਹਾਜ਼ਰ ਹੋਣਾ';

  @override
  String get saved => 'ਸੰਭਾਲਿਆ';

  @override
  String get noEvent => 'ਤੁਹਾਡੇ ਕੋਲ ਇਸ ਵੇਲੇ ਕੋਈ ਸਮਾਗਮ ਨਹੀਂ ਹਨ';

  @override
  String get noEventDesc => 'ਨਵੇਂ ਸਮਾਗਮਾਂ ਲਈ ਬਾਅਦ ਵਿੱਚ ਚੈੱਕ ਕਰੋ';

  @override
  String get noEventArround => 'ਤੁਹਾਡੇ ਆਲੇ-ਦੁਆਲੇ ਕੋਈ ਸਮਾਗਮ ਨਹੀਂ ਹਨ';

  @override
  String get noEventRightNow => 'ਹੁਣ ਕੋਈ ਸਮਾਗਮ ਨਹੀਂ ਹਨ';

  @override
  String get search => 'ਖੋਜ';

  @override
  String get attend => 'ਹਾਜ਼ਰ ਹੋਵੋ';

  @override
  String get moreInfo => 'ਹੋਰ ਜਾਣਕਾਰੀ';

  @override
  String get save => 'ਸੰਭਾਲੋ';

  @override
  String get eventInfo => 'ਸਮਾਗਮ ਜਾਣਕਾਰੀ';

  @override
  String get host => 'ਮੇਜ਼ਬਾਨ';

  @override
  String get location => 'ਸਥਾਨ';

  @override
  String get reportAnIssue => 'ਸਮੱਸਿਆ ਦੀ ਰਿਪੋਰਟ ਕਰੋ';

  @override
  String get orderSummary => 'ਆਰਡਰ ਸੰਖੇਪ';

  @override
  String get checkout => 'ਭੁਗਤਾਨ ਕਰੋ';

  @override
  String get subTotal => 'ਉਪ-ਕੁੱਲ';

  @override
  String get fees => 'ਫੀਸ';

  @override
  String get total => 'ਕੁੱਲ';

  @override
  String get iAccept => 'ਮੈਂ ਮੰਨਦਾ/ਮੰਨਦੀ ਹਾਂ';

  @override
  String get termsOfService => 'ਟਰਾਈਬ ਸੇਵਾ ਦੀਆਂ ਸ਼ਰਤਾਂ';

  @override
  String get pay => 'ਭੁਗਤਾਨ ਕਰੋ';

  @override
  String get orPaywithCard => 'ਜਾਂ ਕਾਰਡ ਨਾਲ ਭੁਗਤਾਨ ਕਰੋ';

  @override
  String get proceedToPayment => 'ਭੁਗਤਾਨ ਲਈ ਅੱਗੇ ਵਧੋ';

  @override
  String get orderComplete => 'ਆਰਡਰ ਪੂਰਾ ਹੋਇਆ';

  @override
  String get orderCompleteDesc1 =>
      'ਤੁਹਾਡਾ ਆਰਡਰ ਸਫਲਤਾਪੂਰਵਕ ਪੂਰਾ ਹੋ ਗਿਆ ਹੈ। ਹੇਠਾਂ ਵੇਰਵੇ ਹਨ';

  @override
  String get orderCompleteDesc2 =>
      'ਇੱਕ ਪੁਸ਼ਟੀਕਰਨ ਈਮੇਲ ਤੁਹਾਨੂੰ ਭੇਜੀ ਗਈ ਹੈ। ਤੁਸੀਂ ਇਹ ਜਾਣਕਾਰੀ \'ਤੁਹਾਡੇ ਸਮਾਗਮ\' ਟੈਬ ਵਿੱਚ ਵੀ ਪਾ ਸਕਦੇ ਹੋ।';

  @override
  String get gotoYourEvents => 'ਤੁਹਾਡੇ ਸਮਾਗਮਾਂ \'ਤੇ ਜਾਓ';

  @override
  String get seeAllTickets => 'ਸਾਰੇ ਟਿਕਟ ਵੇਖੋ';

  @override
  String get trySearchingForEvents => 'ਸਮਾਗਮਾਂ ਲਈ ਖੋਜਣ ਦੀ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get refresh => 'ਰਿਫਰੈਸ਼ ਕਰੋ';

  @override
  String get noNotificationsYet => 'ਅਜੇ ਕੋਈ ਨੋਟੀਫਿਕੇਸ਼ਨ ਨਹੀਂ';

  @override
  String get youHaveNoTicketPurchased => 'ਤੁਸੀਂ ਅਜੇ ਕੋਈ ਟਿਕਟ ਨਹੀਂ ਖਰੀਦੇ ਹਨ।';

  @override
  String get dateText => 'ਮਿਤੀ';

  @override
  String get locationText => 'ਸਥਾਨ';

  @override
  String get priceRangeText => 'ਕੀਮਤ ਰੇਂਜ';

  @override
  String get nearMeText => 'ਮੇਰੇ ਨੇੜੇ';

  @override
  String get customText => 'ਕਸਟਮ';

  @override
  String get searchRadiusText => 'ਖੋਜ ਦੀ ਰੇਂਜ';

  @override
  String get applyFiltersText => 'ਫਿਲਟਰ ਲਾਗੂ ਕਰੋ';
}
