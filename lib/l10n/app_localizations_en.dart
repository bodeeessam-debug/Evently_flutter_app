// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get startTitle => 'Personalize Your Experience';

  @override
  String get startDescription =>
      'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get english => 'English';

  @override
  String get arabic => 'Arabic';

  @override
  String get createYourAccount => 'Create your account';

  @override
  String get enterYourName => 'Enter your name';

  @override
  String get pleaseEnterYourName => 'Please enter your name';

  @override
  String get enterYourEmail => 'Enter your email';

  @override
  String get pleaseEnterYourEmail => 'Please enter your email';

  @override
  String get pleaseEnterAValidEmail => 'Please enter a valid email';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get pleaseEnterYourPassword => 'Please enter your password';

  @override
  String get passwordRequirementError =>
      'Password must be 8+ chars (letters & numbers)';

  @override
  String get confirmYourPassword => 'Confirm your password';

  @override
  String get pleaseConfirmYourPassword => 'Please confirm your password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get successFormIsValid => 'Success! Form is valid.';

  @override
  String get signUp => 'Sign up';

  @override
  String get alreadyHaveAnAccount => 'Already have an account?';

  @override
  String get loginAction => ' Login';

  @override
  String get loginToYourAccount => 'Login to your account';

  @override
  String get emailIsRequired => 'Email is required';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get pleaseEnterAPassword => 'Please enter a password';

  @override
  String get passwordPolicyError =>
      'Must be 8+ chars with uppercase, lowercase, number, and special character.';

  @override
  String get forgetPassword => 'Forget Password?';

  @override
  String get loginButton => 'Login';

  @override
  String get dontHaveAnAccount => 'Don’t have an account ?';

  @override
  String get signupAction => ' Signup';
}
