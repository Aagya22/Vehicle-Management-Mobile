// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tagline => 'Your road, your ride.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get onboardTitle1 => 'A ride for every road';

  @override
  String get onboardText1 => 'Find cars, bikes and jeeps near you.';

  @override
  String get onboardTitle2 => 'Know the cost up front';

  @override
  String get onboardText2 => 'See the rent and deposit before you book.';

  @override
  String get onboardTitle3 => 'Earn from your vehicle';

  @override
  String get onboardText3 => 'List it and choose which requests to accept.';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get fullName => 'Full name';

  @override
  String get logIn => 'Log in';

  @override
  String get createAccount => 'Create account';

  @override
  String get invalidEmail => 'Enter a valid email';

  @override
  String get invalidName => 'Enter your full name';

  @override
  String get passwordRequired => 'Enter your password';

  @override
  String get shortPassword => 'Use at least 8 characters';

  @override
  String get roleCustomer => 'Rent';

  @override
  String get roleUser => 'List vehicle';

  @override
  String get errorCredentials => 'Wrong email or password';

  @override
  String get errorEmailTaken => 'This email is already registered';

  @override
  String get errorNetwork => 'Check your connection and try again';

  @override
  String get errorUnknown => 'Something went wrong. Try again.';

  @override
  String get logOut => 'Log out';
}
