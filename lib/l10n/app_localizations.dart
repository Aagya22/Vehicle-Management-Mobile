import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
    Locale('ne'),
  ];

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Your road, your ride.'**
  String get tagline;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @onboardTitle1.
  ///
  /// In en, this message translates to:
  /// **'A ride for every road'**
  String get onboardTitle1;

  /// No description provided for @onboardText1.
  ///
  /// In en, this message translates to:
  /// **'Find cars, bikes and jeeps near you.'**
  String get onboardText1;

  /// No description provided for @onboardTitle2.
  ///
  /// In en, this message translates to:
  /// **'Know the cost up front'**
  String get onboardTitle2;

  /// No description provided for @onboardText2.
  ///
  /// In en, this message translates to:
  /// **'See the rent and deposit before you book.'**
  String get onboardText2;

  /// No description provided for @onboardTitle3.
  ///
  /// In en, this message translates to:
  /// **'Earn from your vehicle'**
  String get onboardTitle3;

  /// No description provided for @onboardText3.
  ///
  /// In en, this message translates to:
  /// **'List it and choose which requests to accept.'**
  String get onboardText3;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get invalidEmail;

  /// No description provided for @invalidName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get invalidName;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordRequired;

  /// No description provided for @shortPassword.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get shortPassword;

  /// No description provided for @roleCustomer.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get roleCustomer;

  /// No description provided for @roleUser.
  ///
  /// In en, this message translates to:
  /// **'List vehicle'**
  String get roleUser;

  /// No description provided for @errorCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password'**
  String get errorCredentials;

  /// No description provided for @errorEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get errorEmailTaken;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again'**
  String get errorNetwork;

  /// No description provided for @errorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errorUnknown;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get navExplore;

  /// No description provided for @navBookings.
  ///
  /// In en, this message translates to:
  /// **'My Bookings'**
  String get navBookings;

  /// No description provided for @navFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorites;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @namaste.
  ///
  /// In en, this message translates to:
  /// **'Namaste'**
  String get namaste;

  /// No description provided for @whereTo.
  ///
  /// In en, this message translates to:
  /// **'Where are you headed?'**
  String get whereTo;

  /// No description provided for @findVehicles.
  ///
  /// In en, this message translates to:
  /// **'Find vehicles'**
  String get findVehicles;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load. Tap to retry'**
  String get loadFailed;

  /// No description provided for @noMatch.
  ///
  /// In en, this message translates to:
  /// **'No vehicles match your filters.'**
  String get noMatch;

  /// No description provided for @cheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest first'**
  String get cheapest;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Vehicle details'**
  String get details;

  /// No description provided for @transmission.
  ///
  /// In en, this message translates to:
  /// **'Transmission'**
  String get transmission;

  /// No description provided for @fuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuel;

  /// No description provided for @seats.
  ///
  /// In en, this message translates to:
  /// **'Seats'**
  String get seats;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'Price per day'**
  String get perDay;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Security deposit'**
  String get deposit;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved vehicles'**
  String get saved;

  /// No description provided for @saveHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a vehicle to save it.'**
  String get saveHint;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending approval'**
  String get pending;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @noBookings.
  ///
  /// In en, this message translates to:
  /// **'No bookings here yet.'**
  String get noBookings;

  /// No description provided for @customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customer;

  /// No description provided for @soon.
  ///
  /// In en, this message translates to:
  /// **'Coming in a later step'**
  String get soon;

  /// No description provided for @logOutAsk.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutAsk;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get goBack;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @accountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account settings'**
  String get accountSettings;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get help;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book now'**
  String get bookNow;

  /// No description provided for @bookVehicle.
  ///
  /// In en, this message translates to:
  /// **'Book vehicle'**
  String get bookVehicle;

  /// No description provided for @chooseDates.
  ///
  /// In en, this message translates to:
  /// **'Choose dates'**
  String get chooseDates;

  /// No description provided for @rent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get rent;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @acceptPolicies.
  ///
  /// In en, this message translates to:
  /// **'I accept the rental policies'**
  String get acceptPolicies;

  /// No description provided for @sendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send booking request'**
  String get sendRequest;

  /// No description provided for @bookingStatus.
  ///
  /// In en, this message translates to:
  /// **'Booking status'**
  String get bookingStatus;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reference;

  /// No description provided for @pendingText.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the owner. You pay nothing until approved.'**
  String get pendingText;

  /// No description provided for @checkStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get checkStatus;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @paymentDone.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get paymentDone;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed. Try again.'**
  String get paymentFailed;

  /// No description provided for @cancelAsk.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get cancelAsk;

  /// No description provided for @refundNote.
  ///
  /// In en, this message translates to:
  /// **'Refunds depend on the listing’s policy.'**
  String get refundNote;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// No description provided for @bookingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Booking cancelled'**
  String get bookingCancelled;

  /// No description provided for @extend.
  ///
  /// In en, this message translates to:
  /// **'Request extension'**
  String get extend;

  /// No description provided for @extensionSent.
  ///
  /// In en, this message translates to:
  /// **'Extension requested'**
  String get extensionSent;

  /// No description provided for @agreement.
  ///
  /// In en, this message translates to:
  /// **'Rental agreement'**
  String get agreement;

  /// No description provided for @agreementText.
  ///
  /// In en, this message translates to:
  /// **'The final agreement will appear here.'**
  String get agreementText;

  /// No description provided for @returnGuide.
  ///
  /// In en, this message translates to:
  /// **'Return instructions'**
  String get returnGuide;

  /// No description provided for @returnText.
  ///
  /// In en, this message translates to:
  /// **'Return on time and photograph the vehicle with the owner.'**
  String get returnText;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get noNotifications;

  /// No description provided for @noteApproved.
  ///
  /// In en, this message translates to:
  /// **'Your booking was approved'**
  String get noteApproved;

  /// No description provided for @noteReturn.
  ///
  /// In en, this message translates to:
  /// **'Your rental return is due soon'**
  String get noteReturn;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @supportText.
  ///
  /// In en, this message translates to:
  /// **'Support contacts will be added.'**
  String get supportText;

  /// No description provided for @terms.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get terms;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacy;

  /// No description provided for @legalText.
  ///
  /// In en, this message translates to:
  /// **'Final text to be provided.'**
  String get legalText;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAsk.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAsk;

  /// No description provided for @deleteNote.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get deleteNote;

  /// No description provided for @checkDocs.
  ///
  /// In en, this message translates to:
  /// **'Licence and ID checked'**
  String get checkDocs;

  /// No description provided for @checkKeys.
  ///
  /// In en, this message translates to:
  /// **'Keys and vehicle papers handed over'**
  String get checkKeys;

  /// No description provided for @checkCondition.
  ///
  /// In en, this message translates to:
  /// **'Condition checked with owner'**
  String get checkCondition;

  /// No description provided for @conditionPhoto.
  ///
  /// In en, this message translates to:
  /// **'Vehicle condition photo'**
  String get conditionPhoto;

  /// No description provided for @odometer.
  ///
  /// In en, this message translates to:
  /// **'Odometer (km)'**
  String get odometer;

  /// No description provided for @quarter.
  ///
  /// In en, this message translates to:
  /// **'Quarter'**
  String get quarter;

  /// No description provided for @half.
  ///
  /// In en, this message translates to:
  /// **'Half'**
  String get half;

  /// No description provided for @full.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get full;

  /// No description provided for @startPickup.
  ///
  /// In en, this message translates to:
  /// **'Start pickup'**
  String get startPickup;

  /// No description provided for @startReturn.
  ///
  /// In en, this message translates to:
  /// **'Start return'**
  String get startReturn;

  /// No description provided for @settlementNote.
  ///
  /// In en, this message translates to:
  /// **'The owner confirms the deposit settlement.'**
  String get settlementNote;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @rateTrip.
  ///
  /// In en, this message translates to:
  /// **'Rate this trip'**
  String get rateTrip;

  /// No description provided for @vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicle;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback (optional)'**
  String get feedback;

  /// No description provided for @reviewSent.
  ///
  /// In en, this message translates to:
  /// **'Review submitted'**
  String get reviewSent;

  /// No description provided for @licence.
  ///
  /// In en, this message translates to:
  /// **'Driving licence'**
  String get licence;

  /// No description provided for @idCard.
  ///
  /// In en, this message translates to:
  /// **'Citizenship or passport'**
  String get idCard;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @myVehicles.
  ///
  /// In en, this message translates to:
  /// **'My Vehicles'**
  String get myVehicles;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnings;

  /// No description provided for @listed.
  ///
  /// In en, this message translates to:
  /// **'Listed vehicles'**
  String get listed;

  /// No description provided for @noVehicles.
  ///
  /// In en, this message translates to:
  /// **'No vehicles yet. Add your first one.'**
  String get noVehicles;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @addVehicle.
  ///
  /// In en, this message translates to:
  /// **'Add vehicle'**
  String get addVehicle;

  /// No description provided for @vehicleName.
  ///
  /// In en, this message translates to:
  /// **'Make and model'**
  String get vehicleName;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get vehicleType;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Manufacturing year'**
  String get year;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get registration;

  /// No description provided for @pickupPlace.
  ///
  /// In en, this message translates to:
  /// **'Pickup and drop-off'**
  String get pickupPlace;

  /// No description provided for @policies.
  ///
  /// In en, this message translates to:
  /// **'Rental policies'**
  String get policies;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @vehiclePhoto.
  ///
  /// In en, this message translates to:
  /// **'Vehicle photo'**
  String get vehiclePhoto;

  /// No description provided for @bluebook.
  ///
  /// In en, this message translates to:
  /// **'Bluebook'**
  String get bluebook;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit for approval'**
  String get submit;

  /// No description provided for @submitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted for approval'**
  String get submitted;

  /// No description provided for @requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @acceptAsk.
  ///
  /// In en, this message translates to:
  /// **'Accept this request?'**
  String get acceptAsk;

  /// No description provided for @rejectAsk.
  ///
  /// In en, this message translates to:
  /// **'Reject this request?'**
  String get rejectAsk;

  /// No description provided for @recordHandover.
  ///
  /// In en, this message translates to:
  /// **'Record handover'**
  String get recordHandover;

  /// No description provided for @recordReturn.
  ///
  /// In en, this message translates to:
  /// **'Record return'**
  String get recordReturn;

  /// No description provided for @totalEarnings.
  ///
  /// In en, this message translates to:
  /// **'Total earnings'**
  String get totalEarnings;

  /// No description provided for @pendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Pending payments'**
  String get pendingPayments;

  /// No description provided for @completedRentals.
  ///
  /// In en, this message translates to:
  /// **'Completed rentals'**
  String get completedRentals;

  /// No description provided for @payout.
  ///
  /// In en, this message translates to:
  /// **'Payout method'**
  String get payout;

  /// No description provided for @notAdded.
  ///
  /// In en, this message translates to:
  /// **'Not added'**
  String get notAdded;

  /// No description provided for @car.
  ///
  /// In en, this message translates to:
  /// **'Car'**
  String get car;

  /// No description provided for @suv.
  ///
  /// In en, this message translates to:
  /// **'SUV'**
  String get suv;

  /// No description provided for @jeep.
  ///
  /// In en, this message translates to:
  /// **'Jeep'**
  String get jeep;

  /// No description provided for @bike.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get bike;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get automatic;

  /// No description provided for @petrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol'**
  String get petrol;

  /// No description provided for @diesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get diesel;

  /// No description provided for @electric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get electric;

  /// No description provided for @maxPrice.
  ///
  /// In en, this message translates to:
  /// **'Max price'**
  String get maxPrice;

  /// No description provided for @anyPrice.
  ///
  /// In en, this message translates to:
  /// **'Any price'**
  String get anyPrice;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview listing'**
  String get preview;

  /// No description provided for @availability.
  ///
  /// In en, this message translates to:
  /// **'Availability dates'**
  String get availability;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ne':
      return AppLocalizationsNe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
