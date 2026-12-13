import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_sw.dart';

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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('sw'),
    Locale('en')
  ];

  /// No description provided for @networkRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Network request failed'**
  String get networkRequestFailed;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get serverError;

  /// No description provided for @authenticationRequired.
  ///
  /// In en, this message translates to:
  /// **'Authentication required'**
  String get authenticationRequired;

  /// No description provided for @resourceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Resource not found'**
  String get resourceNotFound;

  /// No description provided for @failedToParseResponse.
  ///
  /// In en, this message translates to:
  /// **'Failed to parse response'**
  String get failedToParseResponse;

  /// No description provided for @storageOperationFailed.
  ///
  /// In en, this message translates to:
  /// **'Storage operation failed'**
  String get storageOperationFailed;

  /// No description provided for @requestWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request was cancelled'**
  String get requestWasCancelled;

  /// No description provided for @anUnexpectedErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get anUnexpectedErrorOccurred;

  /// No description provided for @unableToReachTheServerPleaseCheckYourInternet.
  ///
  /// In en, this message translates to:
  /// **'Unable to reach the server. Please check your internet connection and try again.'**
  String get unableToReachTheServerPleaseCheckYourInternet;

  /// No description provided for @somethingWentWrongOnOurSidePleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again.'**
  String get somethingWentWrongOnOurSidePleaseTryAgain;

  /// No description provided for @theRequestCouldNotBeCompleted.
  ///
  /// In en, this message translates to:
  /// **'The request could not be completed.'**
  String get theRequestCouldNotBeCompleted;

  /// No description provided for @yourSessionHasExpiredPleaseSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get yourSessionHasExpiredPleaseSignInAgain;

  /// No description provided for @pleaseCheckYourInputAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please check your input and try again.'**
  String get pleaseCheckYourInputAndTryAgain;

  /// No description provided for @theRequestedItemCouldNotBeFound.
  ///
  /// In en, this message translates to:
  /// **'The requested item could not be found.'**
  String get theRequestedItemCouldNotBeFound;

  /// No description provided for @theRequestWasCancelled.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get theRequestWasCancelled;

  /// No description provided for @somethingUnexpectedHappenedPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something unexpected happened. Please try again.'**
  String get somethingUnexpectedHappenedPleaseTryAgain;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @theRequestTimedOutPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'The request timed out. Please try again.'**
  String get theRequestTimedOutPleaseTryAgain;

  /// No description provided for @theServerCertificateCouldNotBeVerified.
  ///
  /// In en, this message translates to:
  /// **'The server certificate could not be verified.'**
  String get theServerCertificateCouldNotBeVerified;

  /// No description provided for @couldNotReachTheServer.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server.'**
  String get couldNotReachTheServer;

  /// No description provided for @noResponseFromServer.
  ///
  /// In en, this message translates to:
  /// **'No response from server.'**
  String get noResponseFromServer;

  /// No description provided for @unexpectedResponseStatus.
  ///
  /// In en, this message translates to:
  /// **'Unexpected response (status {statusCode}).'**
  String unexpectedResponseStatus(Object statusCode);

  /// No description provided for @authenticationRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Authentication required.'**
  String get authenticationRequiredLabel;

  /// No description provided for @youDoNotHaveAccessToThisResource.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this resource.'**
  String get youDoNotHaveAccessToThisResource;

  /// No description provided for @somethingWentWrongOnOurSide.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side.'**
  String get somethingWentWrongOnOurSide;

  /// No description provided for @pageNotFound.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFound;

  /// No description provided for @noRouteFor.
  ///
  /// In en, this message translates to:
  /// **'No route for \"{route}\".'**
  String noRouteFor(Object route);

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @officeScheduleIsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Office schedule is unavailable.'**
  String get officeScheduleIsUnavailable;

  /// No description provided for @noScheduleIsSetRequestsAreCurrentlyUnrestricted.
  ///
  /// In en, this message translates to:
  /// **'No schedule is set. Requests are currently unrestricted.'**
  String get noScheduleIsSetRequestsAreCurrentlyUnrestricted;

  /// No description provided for @requestsAreAvailableNowUntil.
  ///
  /// In en, this message translates to:
  /// **'Requests are available now until {time}.'**
  String requestsAreAvailableNowUntil(Object time);

  /// No description provided for @requestsOpenTodayAt.
  ///
  /// In en, this message translates to:
  /// **'Requests open today at {time}.'**
  String requestsOpenTodayAt(Object time);

  /// No description provided for @requestsNextOpenAt.
  ///
  /// In en, this message translates to:
  /// **'Requests next open {day} at {time}.'**
  String requestsNextOpenAt(Object day, Object time);

  /// No description provided for @thisOfficeIsClosedAllWeekRequestsAreUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This office is closed all week. Requests are unavailable.'**
  String get thisOfficeIsClosedAllWeekRequestsAreUnavailable;

  /// No description provided for @thisField.
  ///
  /// In en, this message translates to:
  /// **'This field'**
  String get thisField;

  /// No description provided for @isRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required.'**
  String isRequired(Object field);

  /// No description provided for @mustBeAtLeastCharacters.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at least {minimum} characters.'**
  String mustBeAtLeastCharacters(Object field, Object minimum);

  /// No description provided for @mustBeAtMostCharacters.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at most {maximum} characters.'**
  String mustBeAtMostCharacters(Object field, Object maximum);

  /// No description provided for @emailIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required.'**
  String get emailIsRequired;

  /// No description provided for @enterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get enterAValidEmailAddress;

  /// No description provided for @phoneNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required.'**
  String get phoneNumberIsRequired;

  /// No description provided for @enterAValidTanzaniaPhoneNumberEG0712.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid Tanzania phone number (e.g. 0712 345 678).'**
  String get enterAValidTanzaniaPhoneNumberEG0712;

  /// No description provided for @nidaNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'NIDA number is required.'**
  String get nidaNumberIsRequired;

  /// No description provided for @nidaNumberMustBeExactly20Digits.
  ///
  /// In en, this message translates to:
  /// **'NIDA number must be exactly 20 digits.'**
  String get nidaNumberMustBeExactly20Digits;

  /// No description provided for @plateNumberIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Plate number is required.'**
  String get plateNumberIsRequired;

  /// No description provided for @enterAValidPlateNumberEGAbc123Or.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid plate number (e.g. ABC123 or T123ABC).'**
  String get enterAValidPlateNumberEGAbc123Or;

  /// No description provided for @passwordIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required.'**
  String get passwordIsRequired;

  /// No description provided for @passwordMustBeAtLeastCharacters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least {minimum} characters.'**
  String passwordMustBeAtLeastCharacters(Object minimum);

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgent;

  /// No description provided for @receive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get receive;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @regional.
  ///
  /// In en, this message translates to:
  /// **'Regional'**
  String get regional;

  /// No description provided for @awaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get awaitingPayment;

  /// No description provided for @readyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get readyForPickup;

  /// No description provided for @batching.
  ///
  /// In en, this message translates to:
  /// **'Batching'**
  String get batching;

  /// No description provided for @riderAssigned.
  ///
  /// In en, this message translates to:
  /// **'Rider assigned'**
  String get riderAssigned;

  /// No description provided for @riderOnTheWay.
  ///
  /// In en, this message translates to:
  /// **'Rider on the way'**
  String get riderOnTheWay;

  /// No description provided for @pickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get pickedUp;

  /// No description provided for @dispatched.
  ///
  /// In en, this message translates to:
  /// **'Dispatched'**
  String get dispatched;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @transport.
  ///
  /// In en, this message translates to:
  /// **'{currency} {amount} + {fare} transport'**
  String transport(Object currency, Object amount, Object fare);

  /// No description provided for @item.
  ///
  /// In en, this message translates to:
  /// **'Item #{id}'**
  String item(Object id);

  /// No description provided for @bus.
  ///
  /// In en, this message translates to:
  /// **'Bus'**
  String get bus;

  /// No description provided for @cargo.
  ///
  /// In en, this message translates to:
  /// **'Cargo'**
  String get cargo;

  /// No description provided for @riderBaseline.
  ///
  /// In en, this message translates to:
  /// **'Rider baseline'**
  String get riderBaseline;

  /// No description provided for @riderBonus.
  ///
  /// In en, this message translates to:
  /// **'Rider bonus'**
  String get riderBonus;

  /// No description provided for @dispatcherPerPackage.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher (per package)'**
  String get dispatcherPerPackage;

  /// No description provided for @dispatcherShift.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher (shift)'**
  String get dispatcherShift;

  /// No description provided for @dispatcher.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher (%)'**
  String get dispatcher;

  /// No description provided for @adjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get adjustment;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @manual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get manual;

  /// No description provided for @fullPayment.
  ///
  /// In en, this message translates to:
  /// **'Full payment'**
  String get fullPayment;

  /// No description provided for @odsFee.
  ///
  /// In en, this message translates to:
  /// **'ODS fee'**
  String get odsFee;

  /// No description provided for @transportFare.
  ///
  /// In en, this message translates to:
  /// **'Transport fare'**
  String get transportFare;

  /// No description provided for @odsDeliveryFee.
  ///
  /// In en, this message translates to:
  /// **'ODS delivery fee'**
  String get odsDeliveryFee;

  /// No description provided for @clickpesa.
  ///
  /// In en, this message translates to:
  /// **'ClickPesa'**
  String get clickpesa;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get processing;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @refunded.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get refunded;

  /// No description provided for @mobileMoney.
  ///
  /// In en, this message translates to:
  /// **'Mobile money'**
  String get mobileMoney;

  /// No description provided for @bankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get bankTransfer;

  /// No description provided for @noExpirySet.
  ///
  /// In en, this message translates to:
  /// **'No expiry set'**
  String get noExpirySet;

  /// No description provided for @expiresSoon.
  ///
  /// In en, this message translates to:
  /// **'Expires soon'**
  String get expiresSoon;

  /// No description provided for @expiresInH.
  ///
  /// In en, this message translates to:
  /// **'Expires in {hours}h'**
  String expiresInH(Object hours);

  /// No description provided for @expiresInD.
  ///
  /// In en, this message translates to:
  /// **'Expires in {days}d'**
  String expiresInD(Object days);

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPassword;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get backToSignIn;

  /// No description provided for @resetYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetYourPassword;

  /// No description provided for @enterTheEmailAddressOnYourOdsAccountIf.
  ///
  /// In en, this message translates to:
  /// **'Enter the email address on your ODS account. If it matches, we will send a verification code to the phone registered to that account.'**
  String get enterTheEmailAddressOnYourOdsAccountIf;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @nameExampleCom.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get nameExampleCom;

  /// No description provided for @sendVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get sendVerificationCode;

  /// No description provided for @wait5MinutesBetweenRequestsUpTo5Codes.
  ///
  /// In en, this message translates to:
  /// **'Wait 5 minutes between requests (up to 5 codes in 12 hours). A code expires after 15 minutes.'**
  String get wait5MinutesBetweenRequestsUpTo5Codes;

  /// No description provided for @odsLogo.
  ///
  /// In en, this message translates to:
  /// **'ODS logo'**
  String get odsLogo;

  /// No description provided for @welcomeToOds.
  ///
  /// In en, this message translates to:
  /// **'Welcome to ODS'**
  String get welcomeToOds;

  /// No description provided for @youExampleCom.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get youExampleCom;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @forgotPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordLabel;

  /// No description provided for @donTHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get donTHaveAnAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created'**
  String get accountCreated;

  /// No description provided for @yourDistributorAccountHasBeenCreatedAndIsPending.
  ///
  /// In en, this message translates to:
  /// **'Your distributor account has been created and is pending approval. You will be able to sign in once an administrator approves your account.'**
  String get yourDistributorAccountHasBeenCreatedAndIsPending;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @distributorRegistration.
  ///
  /// In en, this message translates to:
  /// **'Distributor registration'**
  String get distributorRegistration;

  /// No description provided for @createYourOdsAccountAnAdministratorWillReviewAnd.
  ///
  /// In en, this message translates to:
  /// **'Create your ODS account. An administrator will review and approve it before you can sign in.'**
  String get createYourOdsAccountAnAdministratorWillReviewAnd;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @asItAppearsOnYourNeolifeAccount.
  ///
  /// In en, this message translates to:
  /// **'As it appears on your NeoLife account'**
  String get asItAppearsOnYourNeolifeAccount;

  /// No description provided for @yourFullName.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get yourFullName;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourName;

  /// No description provided for @distributorId.
  ///
  /// In en, this message translates to:
  /// **'Distributor ID'**
  String get distributorId;

  /// No description provided for @yourNeolifeDistributorId.
  ///
  /// In en, this message translates to:
  /// **'Your NeoLife distributor ID'**
  String get yourNeolifeDistributorId;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @atLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get atLeast8Characters;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccount;

  /// No description provided for @ifYouRequestedACodeInTheLast5.
  ///
  /// In en, this message translates to:
  /// **'If you requested a code in the last 5 minutes, use that code. Otherwise, a new code will be sent to the registered phone if this email matches an account.'**
  String get ifYouRequestedACodeInTheLast5;

  /// No description provided for @verifyAndReset.
  ///
  /// In en, this message translates to:
  /// **'Verify and reset'**
  String get verifyAndReset;

  /// No description provided for @enterYourVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your verification code'**
  String get enterYourVerificationCode;

  /// No description provided for @enterThe6DigitCodeFromYourSmsIt.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your SMS. It expires 15 minutes after it was issued.'**
  String get enterThe6DigitCodeFromYourSmsIt;

  /// No description provided for @label6DigitCode.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get label6DigitCode;

  /// No description provided for @label123456.
  ///
  /// In en, this message translates to:
  /// **'123456'**
  String get label123456;

  /// No description provided for @enterThe6DigitCodeFromYourSms.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your SMS.'**
  String get enterThe6DigitCodeFromYourSms;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @requestReceived.
  ///
  /// In en, this message translates to:
  /// **'Request received'**
  String get requestReceived;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordUpdated;

  /// No description provided for @yourPasswordHasBeenChangedSignInUsingYour.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed. Sign in using your new password.'**
  String get yourPasswordHasBeenChangedSignInUsingYour;

  /// No description provided for @returnToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Return to sign in'**
  String get returnToSignIn;

  /// No description provided for @sendingUssdPrompt.
  ///
  /// In en, this message translates to:
  /// **'Sending USSD prompt…'**
  String get sendingUssdPrompt;

  /// No description provided for @recordingManualPayment.
  ///
  /// In en, this message translates to:
  /// **'Recording manual payment…'**
  String get recordingManualPayment;

  /// No description provided for @takingLongerThanExpectedCheckYourPhoneOrTap.
  ///
  /// In en, this message translates to:
  /// **'Taking longer than expected. Check your phone, or tap Refresh status.'**
  String get takingLongerThanExpectedCheckYourPhoneOrTap;

  /// No description provided for @distributor.
  ///
  /// In en, this message translates to:
  /// **'Distributor'**
  String get distributor;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @deliveryCreatedCompletePaymentToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delivery {trackingId} created. Complete payment to confirm.'**
  String deliveryCreatedCompletePaymentToConfirm(Object trackingId);

  /// No description provided for @newDelivery.
  ///
  /// In en, this message translates to:
  /// **'New delivery'**
  String get newDelivery;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hours;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @trackingId.
  ///
  /// In en, this message translates to:
  /// **'Tracking ID'**
  String get trackingId;

  /// No description provided for @loadingDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Loading deliveries…'**
  String get loadingDeliveries;

  /// No description provided for @couldNotLoadYourDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Could not load your deliveries.'**
  String get couldNotLoadYourDeliveries;

  /// No description provided for @noDeliveries.
  ///
  /// In en, this message translates to:
  /// **'No deliveries'**
  String get noDeliveries;

  /// No description provided for @tryClearingTheFilters.
  ///
  /// In en, this message translates to:
  /// **'Try clearing the filters.'**
  String get tryClearingTheFilters;

  /// No description provided for @yourDeliveryHistoryWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your delivery history will appear here.'**
  String get yourDeliveryHistoryWillAppearHere;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @allServices.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get allServices;

  /// No description provided for @loadingYourDashboard.
  ///
  /// In en, this message translates to:
  /// **'Loading your dashboard…'**
  String get loadingYourDashboard;

  /// No description provided for @couldNotLoadYourDashboard.
  ///
  /// In en, this message translates to:
  /// **'Could not load your dashboard.'**
  String get couldNotLoadYourDashboard;

  /// No description provided for @yourDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Your deliveries'**
  String get yourDeliveries;

  /// No description provided for @deliveredThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Delivered this month'**
  String get deliveredThisMonth;

  /// No description provided for @totalThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Total this month'**
  String get totalThisMonth;

  /// No description provided for @spentThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Spent this month'**
  String get spentThisMonth;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @youHaveARewardAvailableUseItOnYour.
  ///
  /// In en, this message translates to:
  /// **'You have a reward available! Use it on your next delivery.'**
  String get youHaveARewardAvailableUseItOnYour;

  /// No description provided for @tzsM.
  ///
  /// In en, this message translates to:
  /// **'TZS {amount}M'**
  String tzsM(Object amount);

  /// No description provided for @tzsK.
  ///
  /// In en, this message translates to:
  /// **'TZS {amount}k'**
  String tzsK(Object amount);

  /// No description provided for @tzs.
  ///
  /// In en, this message translates to:
  /// **'TZS {amount}'**
  String tzs(Object amount);

  /// No description provided for @loadingOfficeHours.
  ///
  /// In en, this message translates to:
  /// **'Loading office hours…'**
  String get loadingOfficeHours;

  /// No description provided for @couldNotLoadOfficeHours.
  ///
  /// In en, this message translates to:
  /// **'Could not load office hours.'**
  String get couldNotLoadOfficeHours;

  /// No description provided for @noActiveOffices.
  ///
  /// In en, this message translates to:
  /// **'No active offices'**
  String get noActiveOffices;

  /// No description provided for @thereAreNoActivePickupBranchesToShow.
  ///
  /// In en, this message translates to:
  /// **'There are no active pickup branches to show.'**
  String get thereAreNoActivePickupBranchesToShow;

  /// No description provided for @officeHours.
  ///
  /// In en, this message translates to:
  /// **'Office hours'**
  String get officeHours;

  /// No description provided for @checkEachActiveBranchBeforeStartingADeliveryTimes.
  ///
  /// In en, this message translates to:
  /// **'Check each active branch before starting a delivery. Times are shown in Tanzania local time.'**
  String get checkEachActiveBranchBeforeStartingADeliveryTimes;

  /// No description provided for @notSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in.'**
  String get notSignedIn;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @pendingApproval.
  ///
  /// In en, this message translates to:
  /// **'Pending approval'**
  String get pendingApproval;

  /// No description provided for @suspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get suspended;

  /// No description provided for @deactivated.
  ///
  /// In en, this message translates to:
  /// **'Deactivated'**
  String get deactivated;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @notAssignedYet.
  ///
  /// In en, this message translates to:
  /// **'Not assigned yet'**
  String get notAssignedYet;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since'**
  String get memberSince;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branch;

  /// No description provided for @noBranchAssigned.
  ///
  /// In en, this message translates to:
  /// **'No branch assigned'**
  String get noBranchAssigned;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {versionNumber}'**
  String version(Object versionNumber);

  /// No description provided for @hoursNotSet.
  ///
  /// In en, this message translates to:
  /// **'Hours not set'**
  String get hoursNotSet;

  /// No description provided for @openNow.
  ///
  /// In en, this message translates to:
  /// **'Open now'**
  String get openNow;

  /// No description provided for @closedNow.
  ///
  /// In en, this message translates to:
  /// **'Closed now'**
  String get closedNow;

  /// No description provided for @unableToCheckPaymentStatusPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to check payment status. Please try again.'**
  String get unableToCheckPaymentStatusPleaseTryAgain;

  /// No description provided for @paymentApprovedYourDeliveryIsReadyForProcessing.
  ///
  /// In en, this message translates to:
  /// **'Payment approved. Your delivery is ready for processing.'**
  String get paymentApprovedYourDeliveryIsReadyForProcessing;

  /// No description provided for @paymentStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Payment status updated: {status}.'**
  String paymentStatusUpdated(Object status);

  /// No description provided for @paymentIsStillAwaitingManagerApproval.
  ///
  /// In en, this message translates to:
  /// **'Payment is still awaiting manager approval.'**
  String get paymentIsStillAwaitingManagerApproval;

  /// No description provided for @noManualPaymentIsAwaitingApprovalYouMayRetry.
  ///
  /// In en, this message translates to:
  /// **'No manual payment is awaiting approval. You may retry payment.'**
  String get noManualPaymentIsAwaitingApprovalYouMayRetry;

  /// No description provided for @manualPaymentPending.
  ///
  /// In en, this message translates to:
  /// **'Manual payment pending'**
  String get manualPaymentPending;

  /// No description provided for @paymentRequired.
  ///
  /// In en, this message translates to:
  /// **'Payment required'**
  String get paymentRequired;

  /// No description provided for @yourManualPaymentRequestIsWaitingForApprovalCheck.
  ///
  /// In en, this message translates to:
  /// **'Your manual payment request is waiting for approval. Check its status instead of submitting another payment.'**
  String get yourManualPaymentRequestIsWaitingForApprovalCheck;

  /// No description provided for @completePaymentToUnlockThisDeliveryForProcessing.
  ///
  /// In en, this message translates to:
  /// **'Complete payment to unlock this delivery for processing.'**
  String get completePaymentToUnlockThisDeliveryForProcessing;

  /// No description provided for @checkingStatus.
  ///
  /// In en, this message translates to:
  /// **'Checking status…'**
  String get checkingStatus;

  /// No description provided for @checkPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Check payment status'**
  String get checkPaymentStatus;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String pay(Object amount);

  /// No description provided for @checkingPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Checking payment status...'**
  String get checkingPaymentStatus;

  /// No description provided for @payForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Pay for delivery'**
  String get payForDelivery;

  /// No description provided for @totalDue.
  ///
  /// In en, this message translates to:
  /// **'Total due'**
  String get totalDue;

  /// No description provided for @ussdPromptWillBeSentTo.
  ///
  /// In en, this message translates to:
  /// **'USSD prompt will be sent to:'**
  String get ussdPromptWillBeSentTo;

  /// No description provided for @label0712345678Or255712345678.
  ///
  /// In en, this message translates to:
  /// **'0712 345 678 or 255712345678'**
  String get label0712345678Or255712345678;

  /// No description provided for @sendUssdPrompt.
  ///
  /// In en, this message translates to:
  /// **'Send USSD prompt'**
  String get sendUssdPrompt;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'— or —'**
  String get or;

  /// No description provided for @payAtBranchCash.
  ///
  /// In en, this message translates to:
  /// **'Pay at branch (cash)'**
  String get payAtBranchCash;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @stillAwaitingManagerApproval.
  ///
  /// In en, this message translates to:
  /// **'Still awaiting manager approval.'**
  String get stillAwaitingManagerApproval;

  /// No description provided for @checkYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Check your phone'**
  String get checkYourPhone;

  /// No description provided for @enterYourPinOnTheUssdPromptToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN on the USSD prompt to confirm payment.'**
  String get enterYourPinOnTheUssdPromptToConfirm;

  /// No description provided for @waitingForConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation…'**
  String get waitingForConfirmation;

  /// No description provided for @refreshStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh status'**
  String get refreshStatus;

  /// No description provided for @reference.
  ///
  /// In en, this message translates to:
  /// **'Reference: {referenceNumber}'**
  String reference(Object referenceNumber);

  /// No description provided for @closePaymentWillStillComplete.
  ///
  /// In en, this message translates to:
  /// **'Close (payment will still complete)'**
  String get closePaymentWillStillComplete;

  /// No description provided for @awaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Awaiting approval'**
  String get awaitingApproval;

  /// No description provided for @checkStatus.
  ///
  /// In en, this message translates to:
  /// **'Check status'**
  String get checkStatus;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @paymentReceived.
  ///
  /// In en, this message translates to:
  /// **'Payment received'**
  String get paymentReceived;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get paymentFailed;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @payAtBranch.
  ///
  /// In en, this message translates to:
  /// **'Pay at branch?'**
  String get payAtBranch;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @manualOther.
  ///
  /// In en, this message translates to:
  /// **'Manual / other'**
  String get manualOther;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @eGPaidAtBranchReception.
  ///
  /// In en, this message translates to:
  /// **'e.g. paid at branch reception'**
  String get eGPaidAtBranchReception;

  /// No description provided for @record.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get record;

  /// No description provided for @payAtBranchTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay at branch'**
  String get payAtBranchTitle;

  /// No description provided for @selectPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'How did you pay?'**
  String get selectPaymentMethod;

  /// No description provided for @amountPaid.
  ///
  /// In en, this message translates to:
  /// **'Amount paid'**
  String get amountPaid;

  /// No description provided for @payerName.
  ///
  /// In en, this message translates to:
  /// **'Payer name'**
  String get payerName;

  /// No description provided for @payerNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name shown on the payment or receipt'**
  String get payerNameHint;

  /// No description provided for @phoneOrPaymentReferenceOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone number or payment reference (optional)'**
  String get phoneOrPaymentReferenceOptional;

  /// No description provided for @eGTransactionIdOrSenderPhone.
  ///
  /// In en, this message translates to:
  /// **'e.g. transaction ID or sender phone'**
  String get eGTransactionIdOrSenderPhone;

  /// No description provided for @recordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record payment'**
  String get recordPayment;

  /// No description provided for @payer.
  ///
  /// In en, this message translates to:
  /// **'Payer'**
  String get payer;

  /// No description provided for @paymentReference.
  ///
  /// In en, this message translates to:
  /// **'Payment reference'**
  String get paymentReference;

  /// No description provided for @verificationCodes.
  ///
  /// In en, this message translates to:
  /// **'Verification codes'**
  String get verificationCodes;

  /// No description provided for @doneIHaveSavedTheCodes.
  ///
  /// In en, this message translates to:
  /// **'Done — I have saved the codes'**
  String get doneIHaveSavedTheCodes;

  /// No description provided for @distributorCode.
  ///
  /// In en, this message translates to:
  /// **'Distributor code'**
  String get distributorCode;

  /// No description provided for @giveToTheRiderOrReceiverAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Give to the Rider or Receiver at pickup.'**
  String get giveToTheRiderOrReceiverAtPickup;

  /// No description provided for @recipientCode.
  ///
  /// In en, this message translates to:
  /// **'Recipient code'**
  String get recipientCode;

  /// No description provided for @giveToTheRecipientAtDeliveryHandover.
  ///
  /// In en, this message translates to:
  /// **'Give to the recipient at delivery handover.'**
  String get giveToTheRecipientAtDeliveryHandover;

  /// No description provided for @codesAreEncryptedOnTheServerAndRemainAvailable.
  ///
  /// In en, this message translates to:
  /// **'Codes are encrypted on the server and remain available until they expire. Copy them before sharing.'**
  String get codesAreEncryptedOnTheServerAndRemainAvailable;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'{label} copied.'**
  String copied(Object label);

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// No description provided for @newDeliveryLabel.
  ///
  /// In en, this message translates to:
  /// **'New delivery · {step}'**
  String newDeliveryLabel(Object step);

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOf(Object step, Object total);

  /// No description provided for @recipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get recipient;

  /// No description provided for @busFare.
  ///
  /// In en, this message translates to:
  /// **'Bus fare'**
  String get busFare;

  /// No description provided for @newRegional.
  ///
  /// In en, this message translates to:
  /// **'New Regional · {step}'**
  String newRegional(Object step);

  /// No description provided for @pickupSource.
  ///
  /// In en, this message translates to:
  /// **'Pickup source'**
  String get pickupSource;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @newSend.
  ///
  /// In en, this message translates to:
  /// **'New Send · {step}'**
  String newSend(Object step);

  /// No description provided for @whereAreYouDispatchingFrom.
  ///
  /// In en, this message translates to:
  /// **'Where are you dispatching from?'**
  String get whereAreYouDispatchingFrom;

  /// No description provided for @enterYourCurrentLocationThisIsWhereTheRider.
  ///
  /// In en, this message translates to:
  /// **'Enter your current location — this is where the rider will collect the products.'**
  String get enterYourCurrentLocationThisIsWhereTheRider;

  /// No description provided for @whereIsThePackage.
  ///
  /// In en, this message translates to:
  /// **'Where is the package?'**
  String get whereIsThePackage;

  /// No description provided for @chooseThePickupPointARiderWillCollectThe.
  ///
  /// In en, this message translates to:
  /// **'Choose the pickup point. A rider will collect the package from there.'**
  String get chooseThePickupPointARiderWillCollectThe;

  /// No description provided for @myLocation.
  ///
  /// In en, this message translates to:
  /// **'My location'**
  String get myLocation;

  /// No description provided for @odsBranch.
  ///
  /// In en, this message translates to:
  /// **'ODS branch'**
  String get odsBranch;

  /// No description provided for @addAtLeastOneValidItem.
  ///
  /// In en, this message translates to:
  /// **'Add at least one valid item.'**
  String get addAtLeastOneValidItem;

  /// No description provided for @howDidYouPlaceThisOrder.
  ///
  /// In en, this message translates to:
  /// **'How did you place this order?'**
  String get howDidYouPlaceThisOrder;

  /// No description provided for @mCommerce.
  ///
  /// In en, this message translates to:
  /// **'M-Commerce'**
  String get mCommerce;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @pickupContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Pickup contact phone'**
  String get pickupContactPhone;

  /// No description provided for @usedByTheBranchAndRiderToReachYou.
  ///
  /// In en, this message translates to:
  /// **'Used by the branch and rider to reach you at pickup.'**
  String get usedByTheBranchAndRiderToReachYou;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @exgoOrderIds.
  ///
  /// In en, this message translates to:
  /// **'EXGO Order IDs'**
  String get exgoOrderIds;

  /// No description provided for @addAnother.
  ///
  /// In en, this message translates to:
  /// **'Add another'**
  String get addAnother;

  /// No description provided for @enterOneOrderIdPerRowAddMultipleIf.
  ///
  /// In en, this message translates to:
  /// **'Enter one order ID per row. Add multiple if this delivery includes more than one order.'**
  String get enterOneOrderIdPerRowAddMultipleIf;

  /// No description provided for @orderId.
  ///
  /// In en, this message translates to:
  /// **'Order ID {index}'**
  String orderId(Object index);

  /// No description provided for @exgo12345.
  ///
  /// In en, this message translates to:
  /// **'EXGO-12345'**
  String get exgo12345;

  /// No description provided for @enterAnOrderId.
  ///
  /// In en, this message translates to:
  /// **'Enter an order ID.'**
  String get enterAnOrderId;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add product'**
  String get addProduct;

  /// No description provided for @enterEachProductWithItsCodeAndQuantity.
  ///
  /// In en, this message translates to:
  /// **'Enter each product with its code and quantity.'**
  String get enterEachProductWithItsCodeAndQuantity;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product {index}'**
  String product(Object index);

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productName;

  /// No description provided for @salmonOil.
  ///
  /// In en, this message translates to:
  /// **'Salmon Oil'**
  String get salmonOil;

  /// No description provided for @productNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Product name is required.'**
  String get productNameIsRequired;

  /// No description provided for @productCode.
  ///
  /// In en, this message translates to:
  /// **'Product code'**
  String get productCode;

  /// No description provided for @slm001.
  ///
  /// In en, this message translates to:
  /// **'SLM-001'**
  String get slm001;

  /// No description provided for @productCodeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Product code is required.'**
  String get productCodeIsRequired;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @qtyLabel.
  ///
  /// In en, this message translates to:
  /// **'Qty?'**
  String get qtyLabel;

  /// No description provided for @loadingBranches.
  ///
  /// In en, this message translates to:
  /// **'Loading branches…'**
  String get loadingBranches;

  /// No description provided for @noPickupBranchesAvailable.
  ///
  /// In en, this message translates to:
  /// **'No pickup branches available'**
  String get noPickupBranchesAvailable;

  /// No description provided for @contactThePlatformOwnerNoActiveBranchesAreCurrently.
  ///
  /// In en, this message translates to:
  /// **'Contact the platform owner — no active branches are currently accepting pickups.'**
  String get contactThePlatformOwnerNoActiveBranchesAreCurrently;

  /// No description provided for @whereShouldWeDeliver.
  ///
  /// In en, this message translates to:
  /// **'Where should we deliver?'**
  String get whereShouldWeDeliver;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @streetAreaCity.
  ///
  /// In en, this message translates to:
  /// **'Street, area, city'**
  String get streetAreaCity;

  /// No description provided for @addressIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Address is required.'**
  String get addressIsRequired;

  /// No description provided for @addressIsTooShort.
  ///
  /// In en, this message translates to:
  /// **'Address is too short.'**
  String get addressIsTooShort;

  /// No description provided for @thisBranchIsCurrentlyClosedForDeliveryRequests.
  ///
  /// In en, this message translates to:
  /// **'This branch is currently closed for delivery requests.'**
  String get thisBranchIsCurrentlyClosedForDeliveryRequests;

  /// No description provided for @computingDeliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Computing delivery fee…'**
  String get computingDeliveryFee;

  /// No description provided for @submitPay.
  ///
  /// In en, this message translates to:
  /// **'Submit & pay'**
  String get submitPay;

  /// No description provided for @deliverTo.
  ///
  /// In en, this message translates to:
  /// **'Deliver to'**
  String get deliverTo;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items ({count})'**
  String items(Object count);

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @youWillBeRedirectedToPaymentAfterSubmitting.
  ///
  /// In en, this message translates to:
  /// **'You will be redirected to payment after submitting.'**
  String get youWillBeRedirectedToPaymentAfterSubmitting;

  /// No description provided for @transportChargesVaryByBusOrCargoProviderAgree.
  ///
  /// In en, this message translates to:
  /// **'Transport charges vary by bus or cargo provider. Agree the fare directly with them and pay outside the app.'**
  String get transportChargesVaryByBusOrCargoProviderAgree;

  /// No description provided for @couldNotLoadTheOdsFee.
  ///
  /// In en, this message translates to:
  /// **'Could not load the ODS fee: {errorMessage}'**
  String couldNotLoadTheOdsFee(Object errorMessage);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @odsDeliveryFeeTzs.
  ///
  /// In en, this message translates to:
  /// **'ODS delivery fee (TZS)'**
  String get odsDeliveryFeeTzs;

  /// No description provided for @setByTheManagerThisIsTheAmountPaid.
  ///
  /// In en, this message translates to:
  /// **'Set by the manager. This is the amount paid in the app.'**
  String get setByTheManagerThisIsTheAmountPaid;

  /// No description provided for @twoSeparateCharges.
  ///
  /// In en, this message translates to:
  /// **'Two separate charges'**
  String get twoSeparateCharges;

  /// No description provided for @regionalDeliveryHasTwoChargesOdsDeliveryFeeSet.
  ///
  /// In en, this message translates to:
  /// **'Regional delivery has two charges:\n• ODS delivery fee — set by the manager and paid in this app\n• Bus/cargo fare varies by provider. Agree the amount and pay the transport provider directly outside the app.'**
  String get regionalDeliveryHasTwoChargesOdsDeliveryFeeSet;

  /// No description provided for @whoIsReceivingTheProducts.
  ///
  /// In en, this message translates to:
  /// **'Who is receiving the products?'**
  String get whoIsReceivingTheProducts;

  /// No description provided for @theRecipientWillCollectThePackageFromTheBus.
  ///
  /// In en, this message translates to:
  /// **'The recipient will collect the package from the bus or cargo station in their region.'**
  String get theRecipientWillCollectThePackageFromTheBus;

  /// No description provided for @recipientName.
  ///
  /// In en, this message translates to:
  /// **'Recipient name'**
  String get recipientName;

  /// No description provided for @recipientNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Recipient name is required.'**
  String get recipientNameIsRequired;

  /// No description provided for @nameIsTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name is too short.'**
  String get nameIsTooShort;

  /// No description provided for @recipientPhone.
  ///
  /// In en, this message translates to:
  /// **'Recipient phone'**
  String get recipientPhone;

  /// No description provided for @destination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destination;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @eGArusha.
  ///
  /// In en, this message translates to:
  /// **'e.g. Arusha'**
  String get eGArusha;

  /// No description provided for @regionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Region is required.'**
  String get regionIsRequired;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @eGArushaCity.
  ///
  /// In en, this message translates to:
  /// **'e.g. Arusha City'**
  String get eGArushaCity;

  /// No description provided for @districtIsRequired.
  ///
  /// In en, this message translates to:
  /// **'District is required.'**
  String get districtIsRequired;

  /// No description provided for @busStopCollectionPoint.
  ///
  /// In en, this message translates to:
  /// **'Bus stop / collection point'**
  String get busStopCollectionPoint;

  /// No description provided for @eGNairobiRoadStation.
  ///
  /// In en, this message translates to:
  /// **'e.g. Nairobi Road Station'**
  String get eGNairobiRoadStation;

  /// No description provided for @whereTheRecipientWillCollectThePackage.
  ///
  /// In en, this message translates to:
  /// **'Where the recipient will collect the package.'**
  String get whereTheRecipientWillCollectThePackage;

  /// No description provided for @busStopCollectionPointIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Bus stop / collection point is required.'**
  String get busStopCollectionPointIsRequired;

  /// No description provided for @computingCharges.
  ///
  /// In en, this message translates to:
  /// **'Computing charges…'**
  String get computingCharges;

  /// No description provided for @pickupBranch.
  ///
  /// In en, this message translates to:
  /// **'Pickup branch'**
  String get pickupBranch;

  /// No description provided for @busStop.
  ///
  /// In en, this message translates to:
  /// **'Bus stop: {stop}'**
  String busStop(Object stop);

  /// No description provided for @charges.
  ///
  /// In en, this message translates to:
  /// **'Charges'**
  String get charges;

  /// No description provided for @busCargoFareVariesByProviderAgreeTheAmount.
  ///
  /// In en, this message translates to:
  /// **'Bus/cargo fare varies by provider. Agree the amount and pay the transport provider directly outside the app.'**
  String get busCargoFareVariesByProviderAgreeTheAmount;

  /// No description provided for @theRiderWillContactThisPersonAndDeliverTo.
  ///
  /// In en, this message translates to:
  /// **'The rider will contact this person and deliver to this address.'**
  String get theRiderWillContactThisPersonAndDeliverTo;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get deliveryAddress;

  /// No description provided for @theNearestOfficeIsClosedForDeliveryRequests.
  ///
  /// In en, this message translates to:
  /// **'The nearest office is closed for delivery requests.'**
  String get theNearestOfficeIsClosedForDeliveryRequests;

  /// No description provided for @couldNotCheckOfficeHoursRetryToContinue.
  ///
  /// In en, this message translates to:
  /// **'Could not check office hours. Retry to continue.'**
  String get couldNotCheckOfficeHoursRetryToContinue;

  /// No description provided for @noActiveOfficeFoundNearThisPickupLocation.
  ///
  /// In en, this message translates to:
  /// **'No active office found near this pickup location.'**
  String get noActiveOfficeFoundNearThisPickupLocation;

  /// No description provided for @pickupYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Pickup (your location)'**
  String get pickupYourLocation;

  /// No description provided for @pickupOdsBranch.
  ///
  /// In en, this message translates to:
  /// **'Pickup (ODS branch)'**
  String get pickupOdsBranch;

  /// No description provided for @chooseTheServiceYouNeed.
  ///
  /// In en, this message translates to:
  /// **'Choose the service you need.'**
  String get chooseTheServiceYouNeed;

  /// No description provided for @receiveParcelsOrProductsSentToYouAtA.
  ///
  /// In en, this message translates to:
  /// **'Receive parcels or products sent to you at a branch.'**
  String get receiveParcelsOrProductsSentToYouAtA;

  /// No description provided for @sendAPackageToARecipientAnywhereInTanzania.
  ///
  /// In en, this message translates to:
  /// **'Send a package to a recipient anywhere in Tanzania.'**
  String get sendAPackageToARecipientAnywhereInTanzania;

  /// No description provided for @sendGoodsToAnotherRegionViaBusOrCargo.
  ///
  /// In en, this message translates to:
  /// **'Send goods to another region via bus or cargo carrier.'**
  String get sendGoodsToAnotherRegionViaBusOrCargo;

  /// No description provided for @branchUpdated.
  ///
  /// In en, this message translates to:
  /// **'Branch updated.'**
  String get branchUpdated;

  /// No description provided for @editBranch.
  ///
  /// In en, this message translates to:
  /// **'Edit branch'**
  String get editBranch;

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @branchName.
  ///
  /// In en, this message translates to:
  /// **'Branch name'**
  String get branchName;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @locked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// No description provided for @latitudeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Latitude is required.'**
  String get latitudeIsRequired;

  /// No description provided for @mustBeBetween90And90.
  ///
  /// In en, this message translates to:
  /// **'Must be between -90 and 90.'**
  String get mustBeBetween90And90;

  /// No description provided for @longitudeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Longitude is required.'**
  String get longitudeIsRequired;

  /// No description provided for @mustBeBetween180And180.
  ///
  /// In en, this message translates to:
  /// **'Must be between -180 and 180.'**
  String get mustBeBetween180And180;

  /// No description provided for @manager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get manager;

  /// No description provided for @deliveries.
  ///
  /// In en, this message translates to:
  /// **'Deliveries'**
  String get deliveries;

  /// No description provided for @packages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get packages;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @couldNotLoadDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Could not load deliveries.'**
  String get couldNotLoadDeliveries;

  /// No description provided for @deliveriesWillAppearHereAsTheyComeIn.
  ///
  /// In en, this message translates to:
  /// **'Deliveries will appear here as they come in.'**
  String get deliveriesWillAppearHereAsTheyComeIn;

  /// No description provided for @waitingPickup.
  ///
  /// In en, this message translates to:
  /// **'Waiting pickup'**
  String get waitingPickup;

  /// No description provided for @inTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get inTransit;

  /// No description provided for @loadingBranchData.
  ///
  /// In en, this message translates to:
  /// **'Loading branch data…'**
  String get loadingBranchData;

  /// No description provided for @couldNotLoadYourBranchDashboard.
  ///
  /// In en, this message translates to:
  /// **'Could not load your branch dashboard.'**
  String get couldNotLoadYourBranchDashboard;

  /// No description provided for @askTheOwnerToAssignYouToABranch.
  ///
  /// In en, this message translates to:
  /// **'Ask the Owner to assign you to a branch.'**
  String get askTheOwnerToAssignYouToABranch;

  /// No description provided for @waitingForPickup.
  ///
  /// In en, this message translates to:
  /// **'Waiting for pickup'**
  String get waitingForPickup;

  /// No description provided for @deliveriesToday.
  ///
  /// In en, this message translates to:
  /// **'Deliveries today'**
  String get deliveriesToday;

  /// No description provided for @deliveredToday.
  ///
  /// In en, this message translates to:
  /// **'Delivered today'**
  String get deliveredToday;

  /// No description provided for @revenueToday.
  ///
  /// In en, this message translates to:
  /// **'Revenue today'**
  String get revenueToday;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get team;

  /// No description provided for @receivers.
  ///
  /// In en, this message translates to:
  /// **'Receivers'**
  String get receivers;

  /// No description provided for @riders.
  ///
  /// In en, this message translates to:
  /// **'Riders'**
  String get riders;

  /// No description provided for @totalActive.
  ///
  /// In en, this message translates to:
  /// **'Total active'**
  String get totalActive;

  /// No description provided for @pendingManualPayments.
  ///
  /// In en, this message translates to:
  /// **'Pending manual payments'**
  String get pendingManualPayments;

  /// No description provided for @pendingCashPaymentCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{One cash payment is waiting for your approval.} other{{count} cash payments are waiting for your approval.}}'**
  String pendingCashPaymentCount(int count);

  /// No description provided for @reviewPaymentCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Review 1 payment} other{Review {count} payments}}'**
  String reviewPaymentCount(int count);

  /// No description provided for @yourBranchIsCurrentlyInactiveContactTheOwnerTo.
  ///
  /// In en, this message translates to:
  /// **'Your branch is currently inactive. Contact the Owner to reactivate.'**
  String get yourBranchIsCurrentlyInactiveContactTheOwnerTo;

  /// No description provided for @loadingPackages.
  ///
  /// In en, this message translates to:
  /// **'Loading packages…'**
  String get loadingPackages;

  /// No description provided for @couldNotLoadPackagesAtBranch.
  ///
  /// In en, this message translates to:
  /// **'Could not load packages at branch.'**
  String get couldNotLoadPackagesAtBranch;

  /// No description provided for @noPackagesAtBranch.
  ///
  /// In en, this message translates to:
  /// **'No packages at branch'**
  String get noPackagesAtBranch;

  /// No description provided for @paidDeliveriesWaitingForARiderWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Paid deliveries waiting for a rider will appear here.'**
  String get paidDeliveriesWaitingForARiderWillAppearHere;

  /// No description provided for @noPackagesMatchThisFilter.
  ///
  /// In en, this message translates to:
  /// **'No packages match this filter.'**
  String get noPackagesMatchThisFilter;

  /// No description provided for @awaitingRiderAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Awaiting rider acceptance'**
  String get awaitingRiderAcceptance;

  /// No description provided for @readyForARider.
  ///
  /// In en, this message translates to:
  /// **'Ready for a rider'**
  String get readyForARider;

  /// No description provided for @assignedToWaitingInTheRiderTasksTab.
  ///
  /// In en, this message translates to:
  /// **'Assigned to {riderName} · waiting in the rider Tasks tab'**
  String assignedToWaitingInTheRiderTasksTab(Object riderName);

  /// No description provided for @noRiderAssignedYet.
  ///
  /// In en, this message translates to:
  /// **'No rider assigned yet'**
  String get noRiderAssignedYet;

  /// No description provided for @changeRider.
  ///
  /// In en, this message translates to:
  /// **'Change rider'**
  String get changeRider;

  /// No description provided for @assignRider.
  ///
  /// In en, this message translates to:
  /// **'Assign rider'**
  String get assignRider;

  /// No description provided for @noActiveRidersAreAvailableAtThisBranch.
  ///
  /// In en, this message translates to:
  /// **'No active riders are available at this branch.'**
  String get noActiveRidersAreAvailableAtThisBranch;

  /// No description provided for @changeAssignedRider.
  ///
  /// In en, this message translates to:
  /// **'Change assigned rider'**
  String get changeAssignedRider;

  /// No description provided for @assignARider.
  ///
  /// In en, this message translates to:
  /// **'Assign a rider'**
  String get assignARider;

  /// No description provided for @changeAssignment.
  ///
  /// In en, this message translates to:
  /// **'Change assignment'**
  String get changeAssignment;

  /// No description provided for @assignPackage.
  ///
  /// In en, this message translates to:
  /// **'Assign package'**
  String get assignPackage;

  /// No description provided for @fresh.
  ///
  /// In en, this message translates to:
  /// **'Fresh'**
  String get fresh;

  /// No description provided for @aging.
  ///
  /// In en, this message translates to:
  /// **'Aging'**
  String get aging;

  /// No description provided for @stale.
  ///
  /// In en, this message translates to:
  /// **'Stale'**
  String get stale;

  /// No description provided for @hAtBranch.
  ///
  /// In en, this message translates to:
  /// **'{hours}h at branch'**
  String hAtBranch(Object hours);

  /// No description provided for @dAtBranch.
  ///
  /// In en, this message translates to:
  /// **'{days}d at branch'**
  String dAtBranch(Object days);

  /// No description provided for @loadingYourBranch.
  ///
  /// In en, this message translates to:
  /// **'Loading your branch…'**
  String get loadingYourBranch;

  /// No description provided for @couldNotLoadYourBranch.
  ///
  /// In en, this message translates to:
  /// **'Could not load your branch.'**
  String get couldNotLoadYourBranch;

  /// No description provided for @thisBranchIsCurrentlyInactiveContactTheOwnerTo.
  ///
  /// In en, this message translates to:
  /// **'This branch is currently inactive. Contact the Owner to reactivate.'**
  String get thisBranchIsCurrentlyInactiveContactTheOwnerTo;

  /// No description provided for @branchDetails.
  ///
  /// In en, this message translates to:
  /// **'Branch details'**
  String get branchDetails;

  /// No description provided for @gps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get gps;

  /// No description provided for @notAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned'**
  String get notAssigned;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @configuredDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day configured} other{{count} days configured}}'**
  String configuredDays(int count);

  /// No description provided for @yourProfile.
  ///
  /// In en, this message translates to:
  /// **'Your profile'**
  String get yourProfile;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @assigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get assigned;

  /// No description provided for @editBranchDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit branch details'**
  String get editBranchDetails;

  /// No description provided for @loadingManagerSettings.
  ///
  /// In en, this message translates to:
  /// **'Loading manager settings…'**
  String get loadingManagerSettings;

  /// No description provided for @couldNotLoadManagerSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not load manager settings.'**
  String get couldNotLoadManagerSettings;

  /// No description provided for @batchingWindow.
  ///
  /// In en, this message translates to:
  /// **'Batching window'**
  String get batchingWindow;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @earlyClosure.
  ///
  /// In en, this message translates to:
  /// **'Early closure'**
  String get earlyClosure;

  /// No description provided for @maximumBatchSize.
  ///
  /// In en, this message translates to:
  /// **'Maximum batch size'**
  String get maximumBatchSize;

  /// No description provided for @pickupRadius.
  ///
  /// In en, this message translates to:
  /// **'Pickup radius'**
  String get pickupRadius;

  /// No description provided for @km.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get km;

  /// No description provided for @locationFreshness.
  ///
  /// In en, this message translates to:
  /// **'Location freshness'**
  String get locationFreshness;

  /// No description provided for @assignmentTimeout.
  ///
  /// In en, this message translates to:
  /// **'Assignment timeout'**
  String get assignmentTimeout;

  /// No description provided for @closingTimeMustBeLaterThanOpeningTime.
  ///
  /// In en, this message translates to:
  /// **'{weekday} closing time must be later than opening time.'**
  String closingTimeMustBeLaterThanOpeningTime(Object weekday);

  /// No description provided for @officeHoursSaved.
  ///
  /// In en, this message translates to:
  /// **'Office hours saved.'**
  String get officeHoursSaved;

  /// No description provided for @mustBeBetweenAnd.
  ///
  /// In en, this message translates to:
  /// **'{field} must be between {minimum} and {maximum}.'**
  String mustBeBetweenAnd(Object field, Object minimum, Object maximum);

  /// No description provided for @batchingAndLocationSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Batching and location settings saved.'**
  String get batchingAndLocationSettingsSaved;

  /// No description provided for @localRateMustBeBetween0And100000.
  ///
  /// In en, this message translates to:
  /// **'Local rate must be between 0 and 100,000 TZS.'**
  String get localRateMustBeBetween0And100000;

  /// No description provided for @localMinimumFeeMustBeBetween0And1.
  ///
  /// In en, this message translates to:
  /// **'Local minimum fee must be between 0 and 1,000,000 TZS.'**
  String get localMinimumFeeMustBeBetween0And1;

  /// No description provided for @localRoundingIncrementMustBeBetween1And10.
  ///
  /// In en, this message translates to:
  /// **'Local rounding increment must be between 1 and 10,000.'**
  String get localRoundingIncrementMustBeBetween1And10;

  /// No description provided for @odsBaseFeeMustBeBetween0And1.
  ///
  /// In en, this message translates to:
  /// **'ODS base fee must be between 0 and 1,000,000 TZS.'**
  String get odsBaseFeeMustBeBetween0And1;

  /// No description provided for @regionalMinimumFeeMustBeBetween0And1.
  ///
  /// In en, this message translates to:
  /// **'Regional minimum fee must be between 0 and 1,000,000 TZS.'**
  String get regionalMinimumFeeMustBeBetween0And1;

  /// No description provided for @regionalRoundingIncrementMustBeBetween1And10.
  ///
  /// In en, this message translates to:
  /// **'Regional rounding increment must be between 1 and 10,000.'**
  String get regionalRoundingIncrementMustBeBetween1And10;

  /// No description provided for @localAndRegionalDeliveryPricingSaved.
  ///
  /// In en, this message translates to:
  /// **'Local and regional delivery pricing saved.'**
  String get localAndRegionalDeliveryPricingSaved;

  /// No description provided for @staff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staff;

  /// No description provided for @addStaff.
  ///
  /// In en, this message translates to:
  /// **'Add staff'**
  String get addStaff;

  /// No description provided for @branchProfile.
  ///
  /// In en, this message translates to:
  /// **'Branch profile'**
  String get branchProfile;

  /// No description provided for @manageBranchHoursDeliveryOperationsAndPricing.
  ///
  /// In en, this message translates to:
  /// **'Manage branch hours, delivery operations, and pricing.'**
  String get manageBranchHoursDeliveryOperationsAndPricing;

  /// No description provided for @officeActiveDaysAndHours.
  ///
  /// In en, this message translates to:
  /// **'Office active days and hours'**
  String get officeActiveDaysAndHours;

  /// No description provided for @timesUseTanzaniaLocalTimeDistributorRequestsAreAccepted.
  ///
  /// In en, this message translates to:
  /// **'Times use Tanzania local time. Distributor requests are accepted only during these hours.'**
  String get timesUseTanzaniaLocalTimeDistributorRequestsAreAccepted;

  /// No description provided for @timesUseTanzaniaLocalTimeRequestsRemainUnrestrictedUntil.
  ///
  /// In en, this message translates to:
  /// **'Times use Tanzania local time. Requests remain unrestricted until you save an office schedule.'**
  String get timesUseTanzaniaLocalTimeRequestsRemainUnrestrictedUntil;

  /// No description provided for @saveOfficeHours.
  ///
  /// In en, this message translates to:
  /// **'Save office hours'**
  String get saveOfficeHours;

  /// No description provided for @opens.
  ///
  /// In en, this message translates to:
  /// **'Opens {time}'**
  String opens(Object time);

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @closes.
  ///
  /// In en, this message translates to:
  /// **'Closes {time}'**
  String closes(Object time);

  /// No description provided for @sharedBatchingConfigurationForAllBranches.
  ///
  /// In en, this message translates to:
  /// **'Shared batching configuration for all branches.'**
  String get sharedBatchingConfigurationForAllBranches;

  /// No description provided for @batchingEnabled.
  ///
  /// In en, this message translates to:
  /// **'Batching enabled'**
  String get batchingEnabled;

  /// No description provided for @saveBatching.
  ///
  /// In en, this message translates to:
  /// **'Save batching'**
  String get saveBatching;

  /// No description provided for @sharedRiderMatchingAndLocationFreshnessSettings.
  ///
  /// In en, this message translates to:
  /// **'Shared rider-matching and location-freshness settings.'**
  String get sharedRiderMatchingAndLocationFreshnessSettings;

  /// No description provided for @saveLocation.
  ///
  /// In en, this message translates to:
  /// **'Save location'**
  String get saveLocation;

  /// No description provided for @deliveryPricing.
  ///
  /// In en, this message translates to:
  /// **'Delivery pricing'**
  String get deliveryPricing;

  /// No description provided for @sharedRatesForAllNewLocalAndRegionalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Shared rates for all new local and regional deliveries.'**
  String get sharedRatesForAllNewLocalAndRegionalDeliveries;

  /// No description provided for @localDelivery.
  ///
  /// In en, this message translates to:
  /// **'Local delivery'**
  String get localDelivery;

  /// No description provided for @ratePerKm.
  ///
  /// In en, this message translates to:
  /// **'Rate per km'**
  String get ratePerKm;

  /// No description provided for @minimumFee.
  ///
  /// In en, this message translates to:
  /// **'Minimum fee'**
  String get minimumFee;

  /// No description provided for @roundingIncrement.
  ///
  /// In en, this message translates to:
  /// **'Rounding increment'**
  String get roundingIncrement;

  /// No description provided for @regionalDelivery.
  ///
  /// In en, this message translates to:
  /// **'Regional delivery'**
  String get regionalDelivery;

  /// No description provided for @odsFeeBase.
  ///
  /// In en, this message translates to:
  /// **'ODS fee base'**
  String get odsFeeBase;

  /// No description provided for @saveDeliveryPricing.
  ///
  /// In en, this message translates to:
  /// **'Save delivery pricing'**
  String get saveDeliveryPricing;

  /// No description provided for @nameEmailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Name, email, or phone'**
  String get nameEmailOrPhone;

  /// No description provided for @loadingStaff.
  ///
  /// In en, this message translates to:
  /// **'Loading staff…'**
  String get loadingStaff;

  /// No description provided for @couldNotLoadStaff.
  ///
  /// In en, this message translates to:
  /// **'Could not load staff.'**
  String get couldNotLoadStaff;

  /// No description provided for @noStaffFound.
  ///
  /// In en, this message translates to:
  /// **'No staff found'**
  String get noStaffFound;

  /// No description provided for @addYourFirstRiderToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Add your first Rider to get started.'**
  String get addYourFirstRiderToGetStarted;

  /// No description provided for @addFirstStaff.
  ///
  /// In en, this message translates to:
  /// **'Add first staff'**
  String get addFirstStaff;

  /// No description provided for @receiver.
  ///
  /// In en, this message translates to:
  /// **'Receiver'**
  String get receiver;

  /// No description provided for @manualPaymentApprovals.
  ///
  /// In en, this message translates to:
  /// **'Manual Payment Approvals'**
  String get manualPaymentApprovals;

  /// No description provided for @approvals.
  ///
  /// In en, this message translates to:
  /// **'Approvals'**
  String get approvals;

  /// No description provided for @loadingPendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Loading pending payments…'**
  String get loadingPendingPayments;

  /// No description provided for @couldNotLoadPendingPayments.
  ///
  /// In en, this message translates to:
  /// **'Could not load pending payments.'**
  String get couldNotLoadPendingPayments;

  /// No description provided for @noPendingApprovals.
  ///
  /// In en, this message translates to:
  /// **'No pending approvals'**
  String get noPendingApprovals;

  /// No description provided for @manualPaymentsWaitingForApprovalWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Manual payments waiting for approval will appear here.'**
  String get manualPaymentsWaitingForApprovalWillAppearHere;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @couldNotLoadOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Could not load order details.'**
  String get couldNotLoadOrderDetails;

  /// No description provided for @approvePayment.
  ///
  /// In en, this message translates to:
  /// **'Approve payment?'**
  String get approvePayment;

  /// No description provided for @thisDelivery.
  ///
  /// In en, this message translates to:
  /// **'this delivery'**
  String get thisDelivery;

  /// No description provided for @confirmThatYouHaveReceivedInFor.
  ///
  /// In en, this message translates to:
  /// **'Confirm that you have received {amount} in {method} for {delivery}.'**
  String confirmThatYouHaveReceivedInFor(
      Object amount, Object method, Object delivery);

  /// No description provided for @paymentApproved.
  ///
  /// In en, this message translates to:
  /// **'Payment approved.'**
  String get paymentApproved;

  /// No description provided for @paymentRejected.
  ///
  /// In en, this message translates to:
  /// **'Payment rejected.'**
  String get paymentRejected;

  /// No description provided for @rejectPayment.
  ///
  /// In en, this message translates to:
  /// **'Reject payment'**
  String get rejectPayment;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @eGCashNotReceivedAtBranch.
  ///
  /// In en, this message translates to:
  /// **'e.g. cash not received at branch'**
  String get eGCashNotReceivedAtBranch;

  /// No description provided for @atLeast5CharactersRequired.
  ///
  /// In en, this message translates to:
  /// **'At least 5 characters required.'**
  String get atLeast5CharactersRequired;

  /// No description provided for @staffMember.
  ///
  /// In en, this message translates to:
  /// **'Staff member'**
  String get staffMember;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @couldNotLoadStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Could not load staff member.'**
  String get couldNotLoadStaffMember;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get role;

  /// No description provided for @enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// No description provided for @notEnabled.
  ///
  /// In en, this message translates to:
  /// **'Not enabled'**
  String get notEnabled;

  /// No description provided for @riderDetails.
  ///
  /// In en, this message translates to:
  /// **'Rider details'**
  String get riderDetails;

  /// No description provided for @nida.
  ///
  /// In en, this message translates to:
  /// **'NIDA'**
  String get nida;

  /// No description provided for @sex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get sex;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicle;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @ownership.
  ///
  /// In en, this message translates to:
  /// **'Ownership'**
  String get ownership;

  /// No description provided for @plate.
  ///
  /// In en, this message translates to:
  /// **'Plate'**
  String get plate;

  /// No description provided for @suspendAccount.
  ///
  /// In en, this message translates to:
  /// **'Suspend account'**
  String get suspendAccount;

  /// No description provided for @reactivateAccount.
  ///
  /// In en, this message translates to:
  /// **'Reactivate account'**
  String get reactivateAccount;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPassword;

  /// No description provided for @suspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get suspend;

  /// No description provided for @reactivate.
  ///
  /// In en, this message translates to:
  /// **'Reactivate'**
  String get reactivate;

  /// No description provided for @theirActiveSessionsWillBeRevokedImmediatelyTheyWill.
  ///
  /// In en, this message translates to:
  /// **'Their active sessions will be revoked immediately. They will need to be reactivated to sign in.'**
  String get theirActiveSessionsWillBeRevokedImmediatelyTheyWill;

  /// No description provided for @theyWillBeAbleToSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'They will be able to sign in again.'**
  String get theyWillBeAbleToSignInAgain;

  /// No description provided for @passwordResetShareItSecurely.
  ///
  /// In en, this message translates to:
  /// **'Password reset. Share it securely.'**
  String get passwordResetShareItSecurely;

  /// No description provided for @passwordMustBeAtLeast8Characters.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get passwordMustBeAtLeast8Characters;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @editStaff.
  ///
  /// In en, this message translates to:
  /// **'Edit staff'**
  String get editStaff;

  /// No description provided for @addingTo.
  ///
  /// In en, this message translates to:
  /// **'Adding to: {branch} ({code})'**
  String addingTo(Object branch, Object code);

  /// No description provided for @riderAccount.
  ///
  /// In en, this message translates to:
  /// **'Rider account'**
  String get riderAccount;

  /// No description provided for @managersCanCreateRiderAccountsOnly.
  ///
  /// In en, this message translates to:
  /// **'Managers can create Rider accounts only.'**
  String get managersCanCreateRiderAccountsOnly;

  /// No description provided for @emailCannotBeChanged.
  ///
  /// In en, this message translates to:
  /// **'Email cannot be changed'**
  String get emailCannotBeChanged;

  /// No description provided for @dispatcherEnabled.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher enabled'**
  String get dispatcherEnabled;

  /// No description provided for @allowsThisReceiverToDispatchRegionalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Allows this receiver to dispatch regional deliveries.'**
  String get allowsThisReceiverToDispatchRegionalDeliveries;

  /// No description provided for @nidaNumber.
  ///
  /// In en, this message translates to:
  /// **'NIDA number'**
  String get nidaNumber;

  /// No description provided for @label20Digits.
  ///
  /// In en, this message translates to:
  /// **'20 digits'**
  String get label20Digits;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @yyyyMmDd.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD'**
  String get yyyyMmDd;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get vehicleType;

  /// No description provided for @motorcycleCarBicycle.
  ///
  /// In en, this message translates to:
  /// **'Motorcycle, Car, Bicycle…'**
  String get motorcycleCarBicycle;

  /// No description provided for @vehicleColor.
  ///
  /// In en, this message translates to:
  /// **'Vehicle color'**
  String get vehicleColor;

  /// No description provided for @red.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get red;

  /// No description provided for @vehicleOwnership.
  ///
  /// In en, this message translates to:
  /// **'Vehicle ownership'**
  String get vehicleOwnership;

  /// No description provided for @owned.
  ///
  /// In en, this message translates to:
  /// **'Owned'**
  String get owned;

  /// No description provided for @rented.
  ///
  /// In en, this message translates to:
  /// **'Rented'**
  String get rented;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @plateNumber.
  ///
  /// In en, this message translates to:
  /// **'Plate number'**
  String get plateNumber;

  /// No description provided for @t123abc.
  ///
  /// In en, this message translates to:
  /// **'T123ABC'**
  String get t123abc;

  /// No description provided for @createStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Create staff member'**
  String get createStaffMember;

  /// No description provided for @dateOfBirthIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Date of birth is required.'**
  String get dateOfBirthIsRequired;

  /// No description provided for @useTheFormatYyyyMmDd.
  ///
  /// In en, this message translates to:
  /// **'Use the format YYYY-MM-DD.'**
  String get useTheFormatYyyyMmDd;

  /// No description provided for @enterAValidDate.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid date.'**
  String get enterAValidDate;

  /// No description provided for @mustBeInThePast.
  ///
  /// In en, this message translates to:
  /// **'Must be in the past.'**
  String get mustBeInThePast;

  /// No description provided for @couldNotLoadBranch.
  ///
  /// In en, this message translates to:
  /// **'Could not load branch.'**
  String get couldNotLoadBranch;

  /// No description provided for @labelSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get labelSet;

  /// No description provided for @branchManager.
  ///
  /// In en, this message translates to:
  /// **'Branch manager'**
  String get branchManager;

  /// No description provided for @noManagerAssigned.
  ///
  /// In en, this message translates to:
  /// **'No manager assigned'**
  String get noManagerAssigned;

  /// No description provided for @assign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get assign;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @assignmentHistory.
  ///
  /// In en, this message translates to:
  /// **'Assignment history'**
  String get assignmentHistory;

  /// No description provided for @present.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get present;

  /// No description provided for @deactivateBranch.
  ///
  /// In en, this message translates to:
  /// **'Deactivate branch'**
  String get deactivateBranch;

  /// No description provided for @reactivateBranch.
  ///
  /// In en, this message translates to:
  /// **'Reactivate branch'**
  String get reactivateBranch;

  /// No description provided for @deactivateBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Deactivate branch?'**
  String get deactivateBranchLabel;

  /// No description provided for @reactivateBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'Reactivate branch?'**
  String get reactivateBranchLabel;

  /// No description provided for @deactivatedBranchesStopAppearingInPickupSelectionExistingDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Deactivated branches stop appearing in pickup selection. Existing deliveries are unaffected. You can reactivate at any time.'**
  String
      get deactivatedBranchesStopAppearingInPickupSelectionExistingDeliveries;

  /// No description provided for @reactivatedBranchesAppearInPickupSelectionAgain.
  ///
  /// In en, this message translates to:
  /// **'Reactivated branches appear in pickup selection again.'**
  String get reactivatedBranchesAppearInPickupSelectionAgain;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @newBranch.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get newBranch;

  /// No description provided for @eGDarEsSalaamCentral.
  ///
  /// In en, this message translates to:
  /// **'e.g. Dar es Salaam Central'**
  String get eGDarEsSalaamCentral;

  /// No description provided for @eGDsm01.
  ///
  /// In en, this message translates to:
  /// **'e.g. DSM-01'**
  String get eGDsm01;

  /// No description provided for @createBranch.
  ///
  /// In en, this message translates to:
  /// **'Create branch'**
  String get createBranch;

  /// No description provided for @codeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Code is required.'**
  String get codeIsRequired;

  /// No description provided for @codeMustBeAtLeast2Characters.
  ///
  /// In en, this message translates to:
  /// **'Code must be at least 2 characters.'**
  String get codeMustBeAtLeast2Characters;

  /// No description provided for @codeMayOnlyContainLettersNumbersAndHyphens.
  ///
  /// In en, this message translates to:
  /// **'Code may only contain letters, numbers, and hyphens.'**
  String get codeMayOnlyContainLettersNumbersAndHyphens;

  /// No description provided for @couldNotLoadBranchesPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not load branches. Please try again.'**
  String get couldNotLoadBranchesPleaseTryAgain;

  /// No description provided for @noBranchesYet.
  ///
  /// In en, this message translates to:
  /// **'No branches yet'**
  String get noBranchesYet;

  /// No description provided for @addYourFirstBranchToStartReceivingDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Add your first branch to start receiving deliveries.'**
  String get addYourFirstBranchToStartReceivingDeliveries;

  /// No description provided for @addFirstBranch.
  ///
  /// In en, this message translates to:
  /// **'Add first branch'**
  String get addFirstBranch;

  /// No description provided for @owner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get owner;

  /// No description provided for @branches.
  ///
  /// In en, this message translates to:
  /// **'Branches'**
  String get branches;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @finance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get finance;

  /// No description provided for @addUser.
  ///
  /// In en, this message translates to:
  /// **'Add user'**
  String get addUser;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get earnings;

  /// No description provided for @loadingEarnings.
  ///
  /// In en, this message translates to:
  /// **'Loading earnings…'**
  String get loadingEarnings;

  /// No description provided for @couldNotLoadEarnings.
  ///
  /// In en, this message translates to:
  /// **'Could not load earnings.'**
  String get couldNotLoadEarnings;

  /// No description provided for @noEarnings.
  ///
  /// In en, this message translates to:
  /// **'No earnings'**
  String get noEarnings;

  /// No description provided for @compensationAwardsWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Compensation awards will appear here.'**
  String get compensationAwardsWillAppearHere;

  /// No description provided for @allTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get allTypes;

  /// No description provided for @baseline.
  ///
  /// In en, this message translates to:
  /// **'Baseline'**
  String get baseline;

  /// No description provided for @bonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get bonus;

  /// No description provided for @dispFlat.
  ///
  /// In en, this message translates to:
  /// **'Disp. flat'**
  String get dispFlat;

  /// No description provided for @disp.
  ///
  /// In en, this message translates to:
  /// **'Disp. %'**
  String get disp;

  /// No description provided for @adjust.
  ///
  /// In en, this message translates to:
  /// **'Adjust.'**
  String get adjust;

  /// No description provided for @loadingFinanceSummary.
  ///
  /// In en, this message translates to:
  /// **'Loading finance summary…'**
  String get loadingFinanceSummary;

  /// No description provided for @couldNotLoadFinanceSummary.
  ///
  /// In en, this message translates to:
  /// **'Could not load finance summary.'**
  String get couldNotLoadFinanceSummary;

  /// No description provided for @revenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get revenue;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get thisMonth;

  /// No description provided for @allTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get allTime;

  /// No description provided for @outstandingPayables.
  ///
  /// In en, this message translates to:
  /// **'Outstanding payables'**
  String get outstandingPayables;

  /// No description provided for @totalOwed.
  ///
  /// In en, this message translates to:
  /// **'Total owed'**
  String get totalOwed;

  /// No description provided for @riderEarnings.
  ///
  /// In en, this message translates to:
  /// **'Rider earnings'**
  String get riderEarnings;

  /// No description provided for @dispatcherEarnings.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher earnings'**
  String get dispatcherEarnings;

  /// No description provided for @transportFareOwed.
  ///
  /// In en, this message translates to:
  /// **'Transport fare owed'**
  String get transportFareOwed;

  /// No description provided for @payouts.
  ///
  /// In en, this message translates to:
  /// **'Payouts'**
  String get payouts;

  /// No description provided for @costs.
  ///
  /// In en, this message translates to:
  /// **'Costs'**
  String get costs;

  /// No description provided for @transportPaid.
  ///
  /// In en, this message translates to:
  /// **'Transport paid'**
  String get transportPaid;

  /// No description provided for @expensesMonth.
  ///
  /// In en, this message translates to:
  /// **'Expenses (month)'**
  String get expensesMonth;

  /// No description provided for @expensesTotal.
  ///
  /// In en, this message translates to:
  /// **'Expenses (total)'**
  String get expensesTotal;

  /// No description provided for @reconciliation.
  ///
  /// In en, this message translates to:
  /// **'Reconciliation'**
  String get reconciliation;

  /// No description provided for @payoutsLabel.
  ///
  /// In en, this message translates to:
  /// **'− Payouts'**
  String get payoutsLabel;

  /// No description provided for @transportPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'− Transport paid'**
  String get transportPaidLabel;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'− Expenses'**
  String get expenses;

  /// No description provided for @operatingSurplus.
  ///
  /// In en, this message translates to:
  /// **'Operating surplus'**
  String get operatingSurplus;

  /// No description provided for @recentPayouts.
  ///
  /// In en, this message translates to:
  /// **'Recent payouts'**
  String get recentPayouts;

  /// No description provided for @noPayoutsRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No payouts recorded yet.'**
  String get noPayoutsRecordedYet;

  /// No description provided for @loadingDashboard.
  ///
  /// In en, this message translates to:
  /// **'Loading dashboard…'**
  String get loadingDashboard;

  /// No description provided for @couldNotLoadDashboardPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not load dashboard. Please try again.'**
  String get couldNotLoadDashboardPleaseTryAgain;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome{name}'**
  String welcome(Object name);

  /// No description provided for @pendingApprovals.
  ///
  /// In en, this message translates to:
  /// **'Pending approvals'**
  String get pendingApprovals;

  /// No description provided for @activeBranches.
  ///
  /// In en, this message translates to:
  /// **'Active branches'**
  String get activeBranches;

  /// No description provided for @financialSnapshot.
  ///
  /// In en, this message translates to:
  /// **'Financial snapshot'**
  String get financialSnapshot;

  /// No description provided for @deliveryOperations.
  ///
  /// In en, this message translates to:
  /// **'Delivery operations'**
  String get deliveryOperations;

  /// No description provided for @revenueThisWeek.
  ///
  /// In en, this message translates to:
  /// **'Revenue this week'**
  String get revenueThisWeek;

  /// No description provided for @revenueThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Revenue this month'**
  String get revenueThisMonth;

  /// No description provided for @pendingPayables.
  ///
  /// In en, this message translates to:
  /// **'Pending payables'**
  String get pendingPayables;

  /// No description provided for @managers.
  ///
  /// In en, this message translates to:
  /// **'Managers'**
  String get managers;

  /// No description provided for @deliveryAgents.
  ///
  /// In en, this message translates to:
  /// **'Delivery agents'**
  String get deliveryAgents;

  /// No description provided for @distributors.
  ///
  /// In en, this message translates to:
  /// **'Distributors'**
  String get distributors;

  /// No description provided for @totalActiveUsers.
  ///
  /// In en, this message translates to:
  /// **'Total active users'**
  String get totalActiveUsers;

  /// No description provided for @activeDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Active deliveries'**
  String get activeDeliveries;

  /// No description provided for @openDisputes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 open dispute needs attention} other{{count} open disputes need attention}}'**
  String openDisputes(int count);

  /// No description provided for @loadingPayments.
  ///
  /// In en, this message translates to:
  /// **'Loading payments…'**
  String get loadingPayments;

  /// No description provided for @couldNotLoadPayments.
  ///
  /// In en, this message translates to:
  /// **'Could not load payments.'**
  String get couldNotLoadPayments;

  /// No description provided for @noPayments.
  ///
  /// In en, this message translates to:
  /// **'No payments'**
  String get noPayments;

  /// No description provided for @paymentRecordsWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Payment records will appear here.'**
  String get paymentRecordsWillAppearHere;

  /// No description provided for @paymentDetail.
  ///
  /// In en, this message translates to:
  /// **'Payment Detail'**
  String get paymentDetail;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @couldNotLoadPayment.
  ///
  /// In en, this message translates to:
  /// **'Could not load payment.'**
  String get couldNotLoadPayment;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @stage.
  ///
  /// In en, this message translates to:
  /// **'Stage'**
  String get stage;

  /// No description provided for @providerRef.
  ///
  /// In en, this message translates to:
  /// **'Provider ref'**
  String get providerRef;

  /// No description provided for @failure.
  ///
  /// In en, this message translates to:
  /// **'Failure'**
  String get failure;

  /// No description provided for @initiatedBy.
  ///
  /// In en, this message translates to:
  /// **'Initiated by'**
  String get initiatedBy;

  /// No description provided for @created.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get created;

  /// No description provided for @paidAt.
  ///
  /// In en, this message translates to:
  /// **'Paid at'**
  String get paidAt;

  /// No description provided for @failedAt.
  ///
  /// In en, this message translates to:
  /// **'Failed at'**
  String get failedAt;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @tracking.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get tracking;

  /// No description provided for @service.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get service;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions ({count})'**
  String transactions(Object count);

  /// No description provided for @webhooks.
  ///
  /// In en, this message translates to:
  /// **'Webhooks ({count})'**
  String webhooks(Object count);

  /// No description provided for @clickpesaApiCalls.
  ///
  /// In en, this message translates to:
  /// **'ClickPesa API Calls ({count})'**
  String clickpesaApiCalls(Object count);

  /// No description provided for @loadingPayouts.
  ///
  /// In en, this message translates to:
  /// **'Loading payouts…'**
  String get loadingPayouts;

  /// No description provided for @couldNotLoadPayouts.
  ///
  /// In en, this message translates to:
  /// **'Could not load payouts.'**
  String get couldNotLoadPayouts;

  /// No description provided for @noPayouts.
  ///
  /// In en, this message translates to:
  /// **'No payouts'**
  String get noPayouts;

  /// No description provided for @payoutBatchesWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Payout batches will appear here.'**
  String get payoutBatchesWillAppearHere;

  /// No description provided for @payout.
  ///
  /// In en, this message translates to:
  /// **'Payout #{id}'**
  String payout(Object id);

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get myProfile;

  /// No description provided for @yourProfileInformationIsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your profile information is unavailable.'**
  String get yourProfileInformationIsUnavailable;

  /// No description provided for @emailStatus.
  ///
  /// In en, this message translates to:
  /// **'Email status'**
  String get emailStatus;

  /// No description provided for @notVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get notVerified;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @accountId.
  ///
  /// In en, this message translates to:
  /// **'Account ID'**
  String get accountId;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @lastRun.
  ///
  /// In en, this message translates to:
  /// **'Last run'**
  String get lastRun;

  /// No description provided for @couldNotLoadLastRun.
  ///
  /// In en, this message translates to:
  /// **'Could not load last run.'**
  String get couldNotLoadLastRun;

  /// No description provided for @noReconciliationHasRunYet.
  ///
  /// In en, this message translates to:
  /// **'No reconciliation has run yet.'**
  String get noReconciliationHasRunYet;

  /// No description provided for @ran.
  ///
  /// In en, this message translates to:
  /// **'Ran {time}'**
  String ran(Object time);

  /// No description provided for @runReconciliation.
  ///
  /// In en, this message translates to:
  /// **'Run reconciliation'**
  String get runReconciliation;

  /// No description provided for @lookBack.
  ///
  /// In en, this message translates to:
  /// **'Look back'**
  String get lookBack;

  /// No description provided for @last24Hours.
  ///
  /// In en, this message translates to:
  /// **'Last 24 hours'**
  String get last24Hours;

  /// No description provided for @last7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get last30Days;

  /// No description provided for @dryRun.
  ///
  /// In en, this message translates to:
  /// **'Dry run'**
  String get dryRun;

  /// No description provided for @reportOnlyDoNotApplyChanges.
  ///
  /// In en, this message translates to:
  /// **'Report only — do not apply changes.'**
  String get reportOnlyDoNotApplyChanges;

  /// No description provided for @runDryRun.
  ///
  /// In en, this message translates to:
  /// **'Run (dry run)'**
  String get runDryRun;

  /// No description provided for @dryRunResult.
  ///
  /// In en, this message translates to:
  /// **'Dry run result'**
  String get dryRunResult;

  /// No description provided for @result.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get result;

  /// No description provided for @localScanned.
  ///
  /// In en, this message translates to:
  /// **'Local scanned'**
  String get localScanned;

  /// No description provided for @providerFetched.
  ///
  /// In en, this message translates to:
  /// **'Provider fetched'**
  String get providerFetched;

  /// No description provided for @reconciled.
  ///
  /// In en, this message translates to:
  /// **'Reconciled'**
  String get reconciled;

  /// No description provided for @driftNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Drift (needs attention)'**
  String get driftNeedsAttention;

  /// No description provided for @orphans.
  ///
  /// In en, this message translates to:
  /// **'Orphans'**
  String get orphans;

  /// No description provided for @unchanged.
  ///
  /// In en, this message translates to:
  /// **'Unchanged'**
  String get unchanged;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get settingsSaved;

  /// No description provided for @loadingSettings.
  ///
  /// In en, this message translates to:
  /// **'Loading settings…'**
  String get loadingSettings;

  /// No description provided for @couldNotLoadSettings.
  ///
  /// In en, this message translates to:
  /// **'Could not load settings.'**
  String get couldNotLoadSettings;

  /// No description provided for @unsavedChanges.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 unsaved change} other{{count} unsaved changes}}'**
  String unsavedChanges(int count);

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @viewYourAccountEditDetailsOrChangePassword.
  ///
  /// In en, this message translates to:
  /// **'View your account, edit details or change password'**
  String get viewYourAccountEditDetailsOrChangePassword;

  /// No description provided for @pricingConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Pricing configuration'**
  String get pricingConfiguration;

  /// No description provided for @tapToEdit.
  ///
  /// In en, this message translates to:
  /// **'Tap to edit'**
  String get tapToEdit;

  /// No description provided for @tzsKmRider.
  ///
  /// In en, this message translates to:
  /// **'TZS {rate}/km · Rider {baseline}%+{bonus}%'**
  String tzsKmRider(Object rate, Object baseline, Object bonus);

  /// No description provided for @loadingUsers.
  ///
  /// In en, this message translates to:
  /// **'Loading users…'**
  String get loadingUsers;

  /// No description provided for @couldNotLoadUsers.
  ///
  /// In en, this message translates to:
  /// **'Could not load users.'**
  String get couldNotLoadUsers;

  /// No description provided for @noUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get noUsersFound;

  /// No description provided for @addYourFirstTeamMemberToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Add your first team member to get started.'**
  String get addYourFirstTeamMemberToGetStarted;

  /// No description provided for @addFirstUser.
  ///
  /// In en, this message translates to:
  /// **'Add first user'**
  String get addFirstUser;

  /// No description provided for @pricingConfigurationSaved.
  ///
  /// In en, this message translates to:
  /// **'Pricing configuration saved.'**
  String get pricingConfigurationSaved;

  /// No description provided for @couldNotLoadPricingConfig.
  ///
  /// In en, this message translates to:
  /// **'Could not load pricing config.'**
  String get couldNotLoadPricingConfig;

  /// No description provided for @sameDayDeliveriesWithinTheBranchSServiceArea.
  ///
  /// In en, this message translates to:
  /// **'Same-day deliveries within the branch\'s service area.'**
  String get sameDayDeliveriesWithinTheBranchSServiceArea;

  /// No description provided for @roundUpToTheNextIncrement.
  ///
  /// In en, this message translates to:
  /// **'Round up to the next increment'**
  String get roundUpToTheNextIncrement;

  /// No description provided for @setTheOdsRegionalFeeBusCargoFareIs.
  ///
  /// In en, this message translates to:
  /// **'Set the ODS regional fee. Bus/cargo fare is paid separately to the transport provider outside the app.'**
  String get setTheOdsRegionalFeeBusCargoFareIs;

  /// No description provided for @compensation.
  ///
  /// In en, this message translates to:
  /// **'Compensation'**
  String get compensation;

  /// No description provided for @riderEarningPercentagesAndDispatcherPayModel.
  ///
  /// In en, this message translates to:
  /// **'Rider earning percentages and dispatcher pay model.'**
  String get riderEarningPercentagesAndDispatcherPayModel;

  /// No description provided for @additionalOrderBonusOnTopOfBaseline.
  ///
  /// In en, this message translates to:
  /// **'Additional-order bonus on top of baseline'**
  String get additionalOrderBonusOnTopOfBaseline;

  /// No description provided for @dispatcherFeePerPackage.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher fee per package'**
  String get dispatcherFeePerPackage;

  /// No description provided for @shiftAllowance.
  ///
  /// In en, this message translates to:
  /// **'Shift allowance'**
  String get shiftAllowance;

  /// No description provided for @dispatcherPercent.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher percent'**
  String get dispatcherPercent;

  /// No description provided for @enterAValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get enterAValidNumber;

  /// No description provided for @mustBeNonNegative.
  ///
  /// In en, this message translates to:
  /// **'Must be non-negative.'**
  String get mustBeNonNegative;

  /// No description provided for @mustBeAtMost.
  ///
  /// In en, this message translates to:
  /// **'Must be at most {maximum}.'**
  String mustBeAtMost(Object maximum);

  /// No description provided for @dispatcherCompensationModel.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher compensation model'**
  String get dispatcherCompensationModel;

  /// No description provided for @fixedAmountPerPackage.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount per package'**
  String get fixedAmountPerPackage;

  /// No description provided for @percentageOfFee.
  ///
  /// In en, this message translates to:
  /// **'Percentage of fee'**
  String get percentageOfFee;

  /// No description provided for @couldNotLoadUser.
  ///
  /// In en, this message translates to:
  /// **'Could not load user.'**
  String get couldNotLoadUser;

  /// No description provided for @approveAccount.
  ///
  /// In en, this message translates to:
  /// **'Approve account'**
  String get approveAccount;

  /// No description provided for @accountApproved.
  ///
  /// In en, this message translates to:
  /// **'Account approved.'**
  String get accountApproved;

  /// No description provided for @changeStatusTo.
  ///
  /// In en, this message translates to:
  /// **'Change status to'**
  String get changeStatusTo;

  /// No description provided for @pleaseSelectABranch.
  ///
  /// In en, this message translates to:
  /// **'Please select a branch.'**
  String get pleaseSelectABranch;

  /// No description provided for @couldNotLoadBranches.
  ///
  /// In en, this message translates to:
  /// **'Could not load branches.'**
  String get couldNotLoadBranches;

  /// No description provided for @branchIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Branch is required.'**
  String get branchIsRequired;

  /// No description provided for @createUser.
  ///
  /// In en, this message translates to:
  /// **'Create user'**
  String get createUser;

  /// No description provided for @maximumDistanceToConsiderARiderForPickup.
  ///
  /// In en, this message translates to:
  /// **'Maximum distance to consider a rider for pickup'**
  String get maximumDistanceToConsiderARiderForPickup;

  /// No description provided for @howOldARiderLocationCanBeBeforeIt.
  ///
  /// In en, this message translates to:
  /// **'How old a rider location can be before it counts as stale'**
  String get howOldARiderLocationCanBeBeforeIt;

  /// No description provided for @howLongARiderHasToAcceptAnAssignment.
  ///
  /// In en, this message translates to:
  /// **'How long a rider has to accept an assignment'**
  String get howLongARiderHasToAcceptAnAssignment;

  /// No description provided for @allowTheSystemToGroupEligibleDeliveriesIntoBatches.
  ///
  /// In en, this message translates to:
  /// **'Allow the system to group eligible deliveries into batches'**
  String get allowTheSystemToGroupEligibleDeliveriesIntoBatches;

  /// No description provided for @windowForGroupingRegionalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Window for grouping regional deliveries'**
  String get windowForGroupingRegionalDeliveries;

  /// No description provided for @closeABatchEarlyIfNoNewOrdersArrive.
  ///
  /// In en, this message translates to:
  /// **'Close a batch early if no new orders arrive'**
  String get closeABatchEarlyIfNoNewOrdersArrive;

  /// No description provided for @maxBatchSize.
  ///
  /// In en, this message translates to:
  /// **'Max batch size'**
  String get maxBatchSize;

  /// No description provided for @maximumNumberOfDeliveriesPerBatch.
  ///
  /// In en, this message translates to:
  /// **'Maximum number of deliveries per batch'**
  String get maximumNumberOfDeliveriesPerBatch;

  /// No description provided for @payoutSchedule.
  ///
  /// In en, this message translates to:
  /// **'Payout schedule'**
  String get payoutSchedule;

  /// No description provided for @payoutDay.
  ///
  /// In en, this message translates to:
  /// **'Payout day'**
  String get payoutDay;

  /// No description provided for @expenseCategories.
  ///
  /// In en, this message translates to:
  /// **'Expense categories'**
  String get expenseCategories;

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment methods'**
  String get paymentMethods;

  /// No description provided for @refundWindow.
  ///
  /// In en, this message translates to:
  /// **'Refund window'**
  String get refundWindow;

  /// No description provided for @hoursLabel.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hoursLabel;

  /// No description provided for @timeDuringWhichAPaymentCanBeRefunded.
  ///
  /// In en, this message translates to:
  /// **'Time during which a payment can be refunded'**
  String get timeDuringWhichAPaymentCanBeRefunded;

  /// No description provided for @maxManualRefund.
  ///
  /// In en, this message translates to:
  /// **'Max manual refund'**
  String get maxManualRefund;

  /// No description provided for @largestManualRefundAManagerCanApprove.
  ///
  /// In en, this message translates to:
  /// **'Largest manual refund a Manager can approve'**
  String get largestManualRefundAManagerCanApprove;

  /// No description provided for @requireCodeAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Require code at pickup'**
  String get requireCodeAtPickup;

  /// No description provided for @distributorCodeMustBeEnteredAtPickup.
  ///
  /// In en, this message translates to:
  /// **'DISTRIBUTOR_CODE must be entered at pickup'**
  String get distributorCodeMustBeEnteredAtPickup;

  /// No description provided for @requireCodeAtDelivery.
  ///
  /// In en, this message translates to:
  /// **'Require code at delivery'**
  String get requireCodeAtDelivery;

  /// No description provided for @recipientCodeMustBeEnteredAtDelivery.
  ///
  /// In en, this message translates to:
  /// **'RECIPIENT_CODE must be entered at delivery'**
  String get recipientCodeMustBeEnteredAtDelivery;

  /// No description provided for @maxCodeAttempts.
  ///
  /// In en, this message translates to:
  /// **'Max code attempts'**
  String get maxCodeAttempts;

  /// No description provided for @wrongCodeAttemptsBeforeCodeExpires.
  ///
  /// In en, this message translates to:
  /// **'Wrong-code attempts before code expires'**
  String get wrongCodeAttemptsBeforeCodeExpires;

  /// No description provided for @codeValidity.
  ///
  /// In en, this message translates to:
  /// **'Code validity'**
  String get codeValidity;

  /// No description provided for @howLongAVerificationCodeRemainsValid.
  ///
  /// In en, this message translates to:
  /// **'How long a verification code remains valid'**
  String get howLongAVerificationCodeRemainsValid;

  /// No description provided for @smsNotifications.
  ///
  /// In en, this message translates to:
  /// **'SMS notifications'**
  String get smsNotifications;

  /// No description provided for @sendSmsViaBeemAfrica.
  ///
  /// In en, this message translates to:
  /// **'Send SMS via Beem Africa'**
  String get sendSmsViaBeemAfrica;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotifications;

  /// No description provided for @sendPushViaFcm.
  ///
  /// In en, this message translates to:
  /// **'Send push via FCM'**
  String get sendPushViaFcm;

  /// No description provided for @emailNotifications.
  ///
  /// In en, this message translates to:
  /// **'Email notifications'**
  String get emailNotifications;

  /// No description provided for @sendEmailNotifications.
  ///
  /// In en, this message translates to:
  /// **'Send email notifications'**
  String get sendEmailNotifications;

  /// No description provided for @minimumAppVersion.
  ///
  /// In en, this message translates to:
  /// **'Minimum app version'**
  String get minimumAppVersion;

  /// No description provided for @clientsOlderThanThisMustUpgradeEG0.
  ///
  /// In en, this message translates to:
  /// **'Clients older than this must upgrade (e.g. 0.1.0)'**
  String get clientsOlderThanThisMustUpgradeEG0;

  /// No description provided for @playStoreUpdateLink.
  ///
  /// In en, this message translates to:
  /// **'Play Store update link'**
  String get playStoreUpdateLink;

  /// No description provided for @googlePlayUrlOpenedByTheRequiredUpdateScreen.
  ///
  /// In en, this message translates to:
  /// **'Google Play URL opened by the required-update screen'**
  String get googlePlayUrlOpenedByTheRequiredUpdateScreen;

  /// No description provided for @maintenanceMode.
  ///
  /// In en, this message translates to:
  /// **'Maintenance mode'**
  String get maintenanceMode;

  /// No description provided for @onlyTheOwnerCanSignInWhileMaintenanceIs.
  ///
  /// In en, this message translates to:
  /// **'Only the owner can sign in while maintenance is enabled'**
  String get onlyTheOwnerCanSignInWhileMaintenanceIs;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'App name'**
  String get appName;

  /// No description provided for @displayedThroughoutTheApp.
  ///
  /// In en, this message translates to:
  /// **'Displayed throughout the app'**
  String get displayedThroughoutTheApp;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @app.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get app;

  /// No description provided for @assignBranchManager.
  ///
  /// In en, this message translates to:
  /// **'Assign branch manager'**
  String get assignBranchManager;

  /// No description provided for @onlyActiveManagersNotCurrentlyAssignedAreShown.
  ///
  /// In en, this message translates to:
  /// **'Only active Managers not currently assigned are shown.'**
  String get onlyActiveManagersNotCurrentlyAssignedAreShown;

  /// No description provided for @couldNotLoadManagers.
  ///
  /// In en, this message translates to:
  /// **'Could not load managers.'**
  String get couldNotLoadManagers;

  /// No description provided for @noAvailableManagers.
  ///
  /// In en, this message translates to:
  /// **'No available managers'**
  String get noAvailableManagers;

  /// No description provided for @createAManagerFromTheUsersTabToAssign.
  ///
  /// In en, this message translates to:
  /// **'Create a Manager from the Users tab to assign.'**
  String get createAManagerFromTheUsersTabToAssign;

  /// No description provided for @ledger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get ledger;

  /// No description provided for @allPaymentAttempts.
  ///
  /// In en, this message translates to:
  /// **'All payment attempts'**
  String get allPaymentAttempts;

  /// No description provided for @riderDispatcherCompensation.
  ///
  /// In en, this message translates to:
  /// **'Rider & dispatcher compensation'**
  String get riderDispatcherCompensation;

  /// No description provided for @payoutBatches.
  ///
  /// In en, this message translates to:
  /// **'Payout batches'**
  String get payoutBatches;

  /// No description provided for @paymentsOutToRiders.
  ///
  /// In en, this message translates to:
  /// **'Payments out to riders'**
  String get paymentsOutToRiders;

  /// No description provided for @manualApprovals.
  ///
  /// In en, this message translates to:
  /// **'Manual approvals'**
  String get manualApprovals;

  /// No description provided for @cashOffAppPayments.
  ///
  /// In en, this message translates to:
  /// **'Cash / off-app payments'**
  String get cashOffAppPayments;

  /// No description provided for @paymentReconciliation.
  ///
  /// In en, this message translates to:
  /// **'Payment reconciliation'**
  String get paymentReconciliation;

  /// No description provided for @reconcileLocalVsClickpesa.
  ///
  /// In en, this message translates to:
  /// **'Reconcile local vs ClickPesa'**
  String get reconcileLocalVsClickpesa;

  /// No description provided for @neverRun.
  ///
  /// In en, this message translates to:
  /// **'Never run'**
  String get neverRun;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @mAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String mAgo(Object minutes);

  /// No description provided for @hAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String hAgo(Object hours);

  /// No description provided for @dAgo.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String dAgo(Object days);

  /// No description provided for @loadingHistory.
  ///
  /// In en, this message translates to:
  /// **'Loading history…'**
  String get loadingHistory;

  /// No description provided for @couldNotLoadHistory.
  ///
  /// In en, this message translates to:
  /// **'Could not load history.'**
  String get couldNotLoadHistory;

  /// No description provided for @released.
  ///
  /// In en, this message translates to:
  /// **'Released'**
  String get released;

  /// No description provided for @updated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get updated;

  /// No description provided for @noHandoversYet.
  ///
  /// In en, this message translates to:
  /// **'No handovers yet'**
  String get noHandoversYet;

  /// No description provided for @packagesYouReleaseAndRegionalDeliveriesYouDispatchWill.
  ///
  /// In en, this message translates to:
  /// **'Packages you release and regional deliveries you dispatch will appear here.'**
  String get packagesYouReleaseAndRegionalDeliveriesYouDispatchWill;

  /// No description provided for @noHandoversMatchYourFilter.
  ///
  /// In en, this message translates to:
  /// **'No handovers match your filter'**
  String get noHandoversMatchYourFilter;

  /// No description provided for @clearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get clearFilter;

  /// No description provided for @couldNotLoadPackages.
  ///
  /// In en, this message translates to:
  /// **'Could not load packages.'**
  String get couldNotLoadPackages;

  /// No description provided for @packageCannotBeReleased.
  ///
  /// In en, this message translates to:
  /// **'Package cannot be released.'**
  String get packageCannotBeReleased;

  /// No description provided for @theAssignedRider.
  ///
  /// In en, this message translates to:
  /// **'the assigned rider'**
  String get theAssignedRider;

  /// No description provided for @packageReleased.
  ///
  /// In en, this message translates to:
  /// **'Package released.'**
  String get packageReleased;

  /// No description provided for @releasePackage.
  ///
  /// In en, this message translates to:
  /// **'Release package?'**
  String get releasePackage;

  /// No description provided for @releaseThisPackageTo.
  ///
  /// In en, this message translates to:
  /// **'Release this package to {riderName}?'**
  String releaseThisPackageTo(Object riderName);

  /// No description provided for @release.
  ///
  /// In en, this message translates to:
  /// **'Release'**
  String get release;

  /// No description provided for @cannotRelease.
  ///
  /// In en, this message translates to:
  /// **'Cannot release'**
  String get cannotRelease;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @batched.
  ///
  /// In en, this message translates to:
  /// **'Batched'**
  String get batched;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @awaitingRiderAssignment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting rider assignment.'**
  String get awaitingRiderAssignment;

  /// No description provided for @batchedAwaitingRiderAssignment.
  ///
  /// In en, this message translates to:
  /// **'Batched — awaiting rider assignment.'**
  String get batchedAwaitingRiderAssignment;

  /// No description provided for @riderNotifiedAwaitingAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Rider notified, awaiting acceptance.'**
  String get riderNotifiedAwaitingAcceptance;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait…'**
  String get pleaseWait;

  /// No description provided for @releaseToRider.
  ///
  /// In en, this message translates to:
  /// **'Release to rider'**
  String get releaseToRider;

  /// No description provided for @noPackagesAtYourBranch.
  ///
  /// In en, this message translates to:
  /// **'No packages at your branch'**
  String get noPackagesAtYourBranch;

  /// No description provided for @packagesWillAppearHereWhenTheyArriveAtYour.
  ///
  /// In en, this message translates to:
  /// **'Packages will appear here when they arrive at your branch.'**
  String get packagesWillAppearHereWhenTheyArriveAtYour;

  /// No description provided for @noPackagesMatchYourFilter.
  ///
  /// In en, this message translates to:
  /// **'No packages match your filter'**
  String get noPackagesMatchYourFilter;

  /// No description provided for @loadingRegionalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Loading regional deliveries…'**
  String get loadingRegionalDeliveries;

  /// No description provided for @couldNotLoadRegionalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Could not load regional deliveries.'**
  String get couldNotLoadRegionalDeliveries;

  /// No description provided for @dispatcherAssignedReadyToDispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher assigned. Ready to dispatch.'**
  String get dispatcherAssignedReadyToDispatch;

  /// No description provided for @dispatchedVia.
  ///
  /// In en, this message translates to:
  /// **'Dispatched via {provider}.'**
  String dispatchedVia(Object provider);

  /// No description provided for @dispatchedViaTicket.
  ///
  /// In en, this message translates to:
  /// **'Dispatched via {provider}. Ticket {ticket}.'**
  String dispatchedViaTicket(Object provider, Object ticket);

  /// No description provided for @theDestination.
  ///
  /// In en, this message translates to:
  /// **'the destination'**
  String get theDestination;

  /// No description provided for @confirmArrivalLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm arrival?'**
  String get confirmArrivalLabel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @arrivalConfirmedDeliveryComplete.
  ///
  /// In en, this message translates to:
  /// **'Arrival confirmed. Delivery complete.'**
  String get arrivalConfirmedDeliveryComplete;

  /// No description provided for @dispatchViaProvider.
  ///
  /// In en, this message translates to:
  /// **'Dispatch via provider'**
  String get dispatchViaProvider;

  /// No description provided for @assignToMe.
  ///
  /// In en, this message translates to:
  /// **'Assign to me'**
  String get assignToMe;

  /// No description provided for @confirmArrival.
  ///
  /// In en, this message translates to:
  /// **'Confirm arrival'**
  String get confirmArrival;

  /// No description provided for @estTransportFare.
  ///
  /// In en, this message translates to:
  /// **'Est. transport fare: {currency} {amount}'**
  String estTransportFare(Object currency, Object amount);

  /// No description provided for @viewFullDetails.
  ///
  /// In en, this message translates to:
  /// **'View full details'**
  String get viewFullDetails;

  /// No description provided for @regionalDestination.
  ///
  /// In en, this message translates to:
  /// **'Regional destination'**
  String get regionalDestination;

  /// No description provided for @transportFareLabel.
  ///
  /// In en, this message translates to:
  /// **'Transport fare: {fare}'**
  String transportFareLabel(Object fare);

  /// No description provided for @dispatchLabel.
  ///
  /// In en, this message translates to:
  /// **'Dispatch {trackingId}'**
  String dispatchLabel(Object trackingId);

  /// No description provided for @providerName.
  ///
  /// In en, this message translates to:
  /// **'Provider name'**
  String get providerName;

  /// No description provided for @eGKilimanjaroExpress.
  ///
  /// In en, this message translates to:
  /// **'e.g. Kilimanjaro Express'**
  String get eGKilimanjaroExpress;

  /// No description provided for @labelRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get labelRequired;

  /// No description provided for @providerType.
  ///
  /// In en, this message translates to:
  /// **'Provider type'**
  String get providerType;

  /// No description provided for @ticketNumberOptional.
  ///
  /// In en, this message translates to:
  /// **'Ticket number (optional)'**
  String get ticketNumberOptional;

  /// No description provided for @eGTkt1234.
  ///
  /// In en, this message translates to:
  /// **'e.g. TKT-1234'**
  String get eGTkt1234;

  /// No description provided for @routeFrom.
  ///
  /// In en, this message translates to:
  /// **'Route from'**
  String get routeFrom;

  /// No description provided for @routeTo.
  ///
  /// In en, this message translates to:
  /// **'Route to'**
  String get routeTo;

  /// No description provided for @transportFareOptional.
  ///
  /// In en, this message translates to:
  /// **'Transport fare (optional)'**
  String get transportFareOptional;

  /// No description provided for @leaveBlankToUseEstimate.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to use estimate'**
  String get leaveBlankToUseEstimate;

  /// No description provided for @enterAValidNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get enterAValidNumberLabel;

  /// No description provided for @dispatch.
  ///
  /// In en, this message translates to:
  /// **'Dispatch'**
  String get dispatch;

  /// No description provided for @dispatcherAccessRequired.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher access required'**
  String get dispatcherAccessRequired;

  /// No description provided for @askYourBranchManagerToEnableRegionalDispatcherPrivileges.
  ///
  /// In en, this message translates to:
  /// **'Ask your branch manager to enable Regional Dispatcher privileges on your account to manage regional dispatch.'**
  String get askYourBranchManagerToEnableRegionalDispatcherPrivileges;

  /// No description provided for @noRegionalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'No regional deliveries'**
  String get noRegionalDeliveries;

  /// No description provided for @regionalDeliveriesReadyForDispatchWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Regional deliveries ready for dispatch will appear here.'**
  String get regionalDeliveriesReadyForDispatchWillAppearHere;

  /// No description provided for @noDeliveriesMatchYourFilter.
  ///
  /// In en, this message translates to:
  /// **'No deliveries match your filter'**
  String get noDeliveriesMatchYourFilter;

  /// No description provided for @regionalDeliveryDetails.
  ///
  /// In en, this message translates to:
  /// **'Regional delivery details'**
  String get regionalDeliveryDetails;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @recipientDestination.
  ///
  /// In en, this message translates to:
  /// **'Recipient & destination'**
  String get recipientDestination;

  /// No description provided for @additionalAddress.
  ///
  /// In en, this message translates to:
  /// **'Additional address'**
  String get additionalAddress;

  /// No description provided for @orderRequest.
  ///
  /// In en, this message translates to:
  /// **'Order & request'**
  String get orderRequest;

  /// No description provided for @odsOrderId.
  ///
  /// In en, this message translates to:
  /// **'ODS order ID'**
  String get odsOrderId;

  /// No description provided for @deliveryRecord.
  ///
  /// In en, this message translates to:
  /// **'Delivery record'**
  String get deliveryRecord;

  /// No description provided for @branchAddress.
  ///
  /// In en, this message translates to:
  /// **'Branch address'**
  String get branchAddress;

  /// No description provided for @requestCreated.
  ///
  /// In en, this message translates to:
  /// **'Request created'**
  String get requestCreated;

  /// No description provided for @estimatedBusCargoFare.
  ///
  /// In en, this message translates to:
  /// **'Estimated bus/cargo fare'**
  String get estimatedBusCargoFare;

  /// No description provided for @totalRecorded.
  ///
  /// In en, this message translates to:
  /// **'Total recorded'**
  String get totalRecorded;

  /// No description provided for @distributorNotes.
  ///
  /// In en, this message translates to:
  /// **'Distributor notes'**
  String get distributorNotes;

  /// No description provided for @orderIdentifiersItems.
  ///
  /// In en, this message translates to:
  /// **'Order identifiers & items'**
  String get orderIdentifiersItems;

  /// No description provided for @noOrderIdentifiersOrItemsRecorded.
  ///
  /// In en, this message translates to:
  /// **'No order identifiers or items recorded.'**
  String get noOrderIdentifiersOrItemsRecorded;

  /// No description provided for @itemLabel.
  ///
  /// In en, this message translates to:
  /// **'Item {index}'**
  String itemLabel(Object index);

  /// No description provided for @itemCode.
  ///
  /// In en, this message translates to:
  /// **'Item {index} code'**
  String itemCode(Object index);

  /// No description provided for @itemNotes.
  ///
  /// In en, this message translates to:
  /// **'Item {index} notes'**
  String itemNotes(Object index);

  /// No description provided for @providerDispatch.
  ///
  /// In en, this message translates to:
  /// **'Provider dispatch'**
  String get providerDispatch;

  /// No description provided for @providerAndTicketDetailsWillAppearHereAfterDispatch.
  ///
  /// In en, this message translates to:
  /// **'Provider and ticket details will appear here after dispatch.'**
  String get providerAndTicketDetailsWillAppearHereAfterDispatch;

  /// No description provided for @provider.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get provider;

  /// No description provided for @ticketNumber.
  ///
  /// In en, this message translates to:
  /// **'Ticket number'**
  String get ticketNumber;

  /// No description provided for @notEntered.
  ///
  /// In en, this message translates to:
  /// **'Not entered'**
  String get notEntered;

  /// No description provided for @recordedBy.
  ///
  /// In en, this message translates to:
  /// **'Recorded by'**
  String get recordedBy;

  /// No description provided for @dispatchTime.
  ///
  /// In en, this message translates to:
  /// **'Dispatch time'**
  String get dispatchTime;

  /// No description provided for @providerConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Provider confirmation'**
  String get providerConfirmation;

  /// No description provided for @notConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not confirmed'**
  String get notConfirmed;

  /// No description provided for @ticketImage.
  ///
  /// In en, this message translates to:
  /// **'Ticket image'**
  String get ticketImage;

  /// No description provided for @attached.
  ///
  /// In en, this message translates to:
  /// **'Attached'**
  String get attached;

  /// No description provided for @notAttached.
  ///
  /// In en, this message translates to:
  /// **'Not attached'**
  String get notAttached;

  /// No description provided for @dispatchNotes.
  ///
  /// In en, this message translates to:
  /// **'Dispatch notes'**
  String get dispatchNotes;

  /// No description provided for @notRecorded.
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get notRecorded;

  /// No description provided for @at.
  ///
  /// In en, this message translates to:
  /// **'{date} at {time}'**
  String at(Object date, Object time);

  /// No description provided for @noInformationRecorded.
  ///
  /// In en, this message translates to:
  /// **'No information recorded.'**
  String get noInformationRecorded;

  /// No description provided for @couldNotLoadRiderDeliveriesForHome.
  ///
  /// In en, this message translates to:
  /// **'Could not load rider deliveries for home: {errorMessage}'**
  String couldNotLoadRiderDeliveriesForHome(Object errorMessage);

  /// No description provided for @loadingActiveDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Loading active deliveries…'**
  String get loadingActiveDeliveries;

  /// No description provided for @couldNotLoadActiveDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Could not load active deliveries.'**
  String get couldNotLoadActiveDeliveries;

  /// No description provided for @pickupPackageLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup package?'**
  String get pickupPackageLabel;

  /// No description provided for @confirmYouHaveCollectedFromTheBranchOnlyTap.
  ///
  /// In en, this message translates to:
  /// **'Confirm you have collected {trackingId} from the branch. Only tap Pickup once the package is physically in your hands.'**
  String confirmYouHaveCollectedFromTheBranchOnlyTap(Object trackingId);

  /// No description provided for @packagePickedUpConfirmDeliveryWhenYouHandIt.
  ///
  /// In en, this message translates to:
  /// **'Package picked up. Confirm delivery when you hand it over.'**
  String get packagePickedUpConfirmDeliveryWhenYouHandIt;

  /// No description provided for @confirmDeliveryLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm delivery?'**
  String get confirmDeliveryLabel;

  /// No description provided for @confirmThatHasBeenHandedOverToTheRecipient.
  ///
  /// In en, this message translates to:
  /// **'Confirm that {trackingId} has been handed over to the recipient. This completes the delivery.'**
  String confirmThatHasBeenHandedOverToTheRecipient(Object trackingId);

  /// No description provided for @deliveryCompletedNiceWork.
  ///
  /// In en, this message translates to:
  /// **'Delivery completed. Nice work!'**
  String get deliveryCompletedNiceWork;

  /// No description provided for @dropAt.
  ///
  /// In en, this message translates to:
  /// **'Drop at'**
  String get dropAt;

  /// No description provided for @pickupPackage.
  ///
  /// In en, this message translates to:
  /// **'Pickup package'**
  String get pickupPackage;

  /// No description provided for @confirmDelivery.
  ///
  /// In en, this message translates to:
  /// **'Confirm delivery'**
  String get confirmDelivery;

  /// No description provided for @noActiveDeliveries.
  ///
  /// In en, this message translates to:
  /// **'No active deliveries'**
  String get noActiveDeliveries;

  /// No description provided for @acceptATaskFromTheTasksTabToSee.
  ///
  /// In en, this message translates to:
  /// **'Accept a task from the Tasks tab to see it here.'**
  String get acceptATaskFromTheTasksTabToSee;

  /// No description provided for @deliveryAgent.
  ///
  /// In en, this message translates to:
  /// **'Delivery Agent'**
  String get deliveryAgent;

  /// No description provided for @tasks.
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get tasks;

  /// No description provided for @yourTasks.
  ///
  /// In en, this message translates to:
  /// **'Your tasks'**
  String get yourTasks;

  /// No description provided for @totalDelivered.
  ///
  /// In en, this message translates to:
  /// **'Total delivered'**
  String get totalDelivered;

  /// No description provided for @viewActiveDelivery.
  ///
  /// In en, this message translates to:
  /// **'View active delivery'**
  String get viewActiveDelivery;

  /// No description provided for @noTasksYet.
  ///
  /// In en, this message translates to:
  /// **'No tasks yet'**
  String get noTasksYet;

  /// No description provided for @newTasksWillAppearHereWhenADeliveryIs.
  ///
  /// In en, this message translates to:
  /// **'New tasks will appear here when a delivery is assigned to you.'**
  String get newTasksWillAppearHereWhenADeliveryIs;

  /// No description provided for @personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get personalDetails;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @loadingYourTasks.
  ///
  /// In en, this message translates to:
  /// **'Loading your tasks…'**
  String get loadingYourTasks;

  /// No description provided for @couldNotLoadYourTasks.
  ///
  /// In en, this message translates to:
  /// **'Could not load your tasks.'**
  String get couldNotLoadYourTasks;

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service:'**
  String get serviceLabel;

  /// No description provided for @noTasksMatchYourFilter.
  ///
  /// In en, this message translates to:
  /// **'No tasks match your filter'**
  String get noTasksMatchYourFilter;

  /// No description provided for @tryADifferentStatusOrServiceType.
  ///
  /// In en, this message translates to:
  /// **'Try a different status or service type.'**
  String get tryADifferentStatusOrServiceType;

  /// No description provided for @acceptThisTask.
  ///
  /// In en, this message translates to:
  /// **'Accept this task?'**
  String get acceptThisTask;

  /// No description provided for @youAreAcceptingToDeliverBeReadyToPick.
  ///
  /// In en, this message translates to:
  /// **'You are accepting to deliver {trackingId}. Be ready to pick it up from the branch.'**
  String youAreAcceptingToDeliverBeReadyToPick(Object trackingId);

  /// No description provided for @taskAcceptedOpenTheActiveTabToPickIt.
  ///
  /// In en, this message translates to:
  /// **'Task accepted. Open the Active tab to pick it up.'**
  String get taskAcceptedOpenTheActiveTabToPickIt;

  /// No description provided for @accepting.
  ///
  /// In en, this message translates to:
  /// **'Accepting…'**
  String get accepting;

  /// No description provided for @acceptTask.
  ///
  /// In en, this message translates to:
  /// **'Accept task'**
  String get acceptTask;

  /// No description provided for @deliveryLabel.
  ///
  /// In en, this message translates to:
  /// **'{service} delivery'**
  String deliveryLabel(Object service);

  /// No description provided for @navigateToPickup.
  ///
  /// In en, this message translates to:
  /// **'Navigate to pickup'**
  String get navigateToPickup;

  /// No description provided for @pickupLocationNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Pickup location not recorded'**
  String get pickupLocationNotRecorded;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop-off'**
  String get dropOff;

  /// No description provided for @navigateToDropOff.
  ///
  /// In en, this message translates to:
  /// **'Navigate to drop-off'**
  String get navigateToDropOff;

  /// No description provided for @destinationNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'Destination not recorded'**
  String get destinationNotRecorded;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @pinnedLocation.
  ///
  /// In en, this message translates to:
  /// **'Pinned location'**
  String get pinnedLocation;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @couldNotOpenGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Maps.'**
  String get couldNotOpenGoogleMaps;

  /// No description provided for @couldNotOpenTheDialer.
  ///
  /// In en, this message translates to:
  /// **'Could not open the dialer.'**
  String get couldNotOpenTheDialer;

  /// No description provided for @packageLabel.
  ///
  /// In en, this message translates to:
  /// **'Package ({quantity})'**
  String packageLabel(Object quantity);

  /// No description provided for @atBranchLabel.
  ///
  /// In en, this message translates to:
  /// **'{duration} at branch'**
  String atBranchLabel(Object duration);

  /// No description provided for @thePlayStoreLinkIsUnavailableContactTheAdministrator.
  ///
  /// In en, this message translates to:
  /// **'The Play Store link is unavailable. Contact the administrator.'**
  String get thePlayStoreLinkIsUnavailableContactTheAdministrator;

  /// No description provided for @updateRequired.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequired;

  /// No description provided for @installVersionOrLaterToContinueUsingOds.
  ///
  /// In en, this message translates to:
  /// **'Install version {versionNumber} or later to continue using ODS.'**
  String installVersionOrLaterToContinueUsingOds(Object versionNumber);

  /// No description provided for @updateOnGooglePlay.
  ///
  /// In en, this message translates to:
  /// **'Update on Google Play'**
  String get updateOnGooglePlay;

  /// No description provided for @ownerSignIn.
  ///
  /// In en, this message translates to:
  /// **'Owner sign in'**
  String get ownerSignIn;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully.'**
  String get passwordChangedSuccessfully;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @handoverVerification.
  ///
  /// In en, this message translates to:
  /// **'Handover verification'**
  String get handoverVerification;

  /// No description provided for @codesAreStoredSecurelySoTheyRemainAvailableAfter.
  ///
  /// In en, this message translates to:
  /// **'Codes are stored securely so they remain available after you refresh this delivery. Share the distributor code at pickup and the recipient code before delivery.'**
  String get codesAreStoredSecurelySoTheyRemainAvailableAfter;

  /// No description provided for @previousCodesAreNoLongerRecoverableGenerateANew.
  ///
  /// In en, this message translates to:
  /// **'Previous codes are no longer recoverable. Generate a new pair to make them available here.'**
  String get previousCodesAreNoLongerRecoverableGenerateANew;

  /// No description provided for @retrySavedCodeCheck.
  ///
  /// In en, this message translates to:
  /// **'Retry saved-code check'**
  String get retrySavedCodeCheck;

  /// No description provided for @checkingSavedCodes.
  ///
  /// In en, this message translates to:
  /// **'Checking saved codes'**
  String get checkingSavedCodes;

  /// No description provided for @viewGeneratedCodes.
  ///
  /// In en, this message translates to:
  /// **'View generated codes'**
  String get viewGeneratedCodes;

  /// No description provided for @generateReplacementCodes.
  ///
  /// In en, this message translates to:
  /// **'Generate replacement codes'**
  String get generateReplacementCodes;

  /// No description provided for @generateVerificationCodes.
  ///
  /// In en, this message translates to:
  /// **'Generate verification codes'**
  String get generateVerificationCodes;

  /// No description provided for @managerVerification.
  ///
  /// In en, this message translates to:
  /// **'Manager verification'**
  String get managerVerification;

  /// No description provided for @retryManagerCodeCheck.
  ///
  /// In en, this message translates to:
  /// **'Retry manager-code check'**
  String get retryManagerCodeCheck;

  /// No description provided for @theSavedManagerCodeCannotBeRetrievedAskThe.
  ///
  /// In en, this message translates to:
  /// **'The saved Manager code cannot be retrieved. Ask the distributor for a replacement Manager code.'**
  String get theSavedManagerCodeCannotBeRetrievedAskThe;

  /// No description provided for @noManagerCodeHasBeenGeneratedForThisDelivery.
  ///
  /// In en, this message translates to:
  /// **'No Manager code has been generated for this delivery.'**
  String get noManagerCodeHasBeenGeneratedForThisDelivery;

  /// No description provided for @managerCode.
  ///
  /// In en, this message translates to:
  /// **'Manager code'**
  String get managerCode;

  /// No description provided for @copyManagerCode.
  ///
  /// In en, this message translates to:
  /// **'Copy manager code'**
  String get copyManagerCode;

  /// No description provided for @managerCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Manager code copied.'**
  String get managerCodeCopied;

  /// No description provided for @manualPaymentPendingApproval.
  ///
  /// In en, this message translates to:
  /// **'Manual payment pending approval'**
  String get manualPaymentPendingApproval;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// No description provided for @route.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get route;

  /// No description provided for @pickupCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Pickup coordinates'**
  String get pickupCoordinates;

  /// No description provided for @destinationCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Destination coordinates'**
  String get destinationCoordinates;

  /// No description provided for @branchLabel.
  ///
  /// In en, this message translates to:
  /// **'Branch #{id}'**
  String branchLabel(Object id);

  /// No description provided for @callDistributor.
  ///
  /// In en, this message translates to:
  /// **'Call distributor'**
  String get callDistributor;

  /// No description provided for @callPickupContact.
  ///
  /// In en, this message translates to:
  /// **'Call pickup contact'**
  String get callPickupContact;

  /// No description provided for @callRecipient.
  ///
  /// In en, this message translates to:
  /// **'Call recipient'**
  String get callRecipient;

  /// No description provided for @couldNotOpenThePhoneDialer.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone dialer.'**
  String get couldNotOpenThePhoneDialer;

  /// No description provided for @personalPickup.
  ///
  /// In en, this message translates to:
  /// **'Personal pickup'**
  String get personalPickup;

  /// No description provided for @recordId.
  ///
  /// In en, this message translates to:
  /// **'Record ID'**
  String get recordId;

  /// No description provided for @orderIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderIdLabel;

  /// No description provided for @currentStatus.
  ///
  /// In en, this message translates to:
  /// **'Current status'**
  String get currentStatus;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get lastUpdated;

  /// No description provided for @archived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archived;

  /// No description provided for @paymentReview.
  ///
  /// In en, this message translates to:
  /// **'Payment review'**
  String get paymentReview;

  /// No description provided for @pricingCalculation.
  ///
  /// In en, this message translates to:
  /// **'Pricing calculation'**
  String get pricingCalculation;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @ratePerKilometre.
  ///
  /// In en, this message translates to:
  /// **'Rate per kilometre'**
  String get ratePerKilometre;

  /// No description provided for @calculatedFee.
  ///
  /// In en, this message translates to:
  /// **'Calculated fee'**
  String get calculatedFee;

  /// No description provided for @assignedRider.
  ///
  /// In en, this message translates to:
  /// **'Assigned rider'**
  String get assignedRider;

  /// No description provided for @assignedAt.
  ///
  /// In en, this message translates to:
  /// **'Assigned at'**
  String get assignedAt;

  /// No description provided for @assignmentExpires.
  ///
  /// In en, this message translates to:
  /// **'Assignment expires'**
  String get assignmentExpires;

  /// No description provided for @acceptedAt.
  ///
  /// In en, this message translates to:
  /// **'Accepted at'**
  String get acceptedAt;

  /// No description provided for @pickedUpAt.
  ///
  /// In en, this message translates to:
  /// **'Picked up at'**
  String get pickedUpAt;

  /// No description provided for @deliveredAt.
  ///
  /// In en, this message translates to:
  /// **'Delivered at'**
  String get deliveredAt;

  /// No description provided for @dispatcherId.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher ID'**
  String get dispatcherId;

  /// No description provided for @dispatchedAt.
  ///
  /// In en, this message translates to:
  /// **'Dispatched at'**
  String get dispatchedAt;

  /// No description provided for @batchId.
  ///
  /// In en, this message translates to:
  /// **'Batch ID'**
  String get batchId;

  /// No description provided for @batchWindowStarts.
  ///
  /// In en, this message translates to:
  /// **'Batch window starts'**
  String get batchWindowStarts;

  /// No description provided for @batchWindowEnds.
  ///
  /// In en, this message translates to:
  /// **'Batch window ends'**
  String get batchWindowEnds;

  /// No description provided for @assignmentGroup.
  ///
  /// In en, this message translates to:
  /// **'Assignment group'**
  String get assignmentGroup;

  /// No description provided for @timeAtBranch.
  ///
  /// In en, this message translates to:
  /// **'Time at branch'**
  String get timeAtBranch;

  /// No description provided for @cancelledAt.
  ///
  /// In en, this message translates to:
  /// **'Cancelled at'**
  String get cancelledAt;

  /// No description provided for @cancelledByUserId.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by user ID'**
  String get cancelledByUserId;

  /// No description provided for @cancellationReason.
  ///
  /// In en, this message translates to:
  /// **'Cancellation reason'**
  String get cancellationReason;

  /// No description provided for @assignmentActivity.
  ///
  /// In en, this message translates to:
  /// **'Assignment & activity'**
  String get assignmentActivity;

  /// No description provided for @ticketRecordId.
  ///
  /// In en, this message translates to:
  /// **'Ticket record ID'**
  String get ticketRecordId;

  /// No description provided for @managerLabel.
  ///
  /// In en, this message translates to:
  /// **'Manager #{id}'**
  String managerLabel(Object id);

  /// No description provided for @confirmedByUserId.
  ///
  /// In en, this message translates to:
  /// **'Confirmed by user ID'**
  String get confirmedByUserId;

  /// No description provided for @attachmentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Attachment recorded'**
  String get attachmentRecorded;

  /// No description provided for @ticketRecordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Ticket record updated'**
  String get ticketRecordUpdated;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileUpdated;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @updateYourNameAndPhoneNumberYourEmailCannot.
  ///
  /// In en, this message translates to:
  /// **'Update your name and phone number. Your email cannot be changed here — contact support if you need to update it.'**
  String get updateYourNameAndPhoneNumberYourEmailCannot;

  /// No description provided for @odsIsUnderMaintenance.
  ///
  /// In en, this message translates to:
  /// **'ODS is under maintenance'**
  String get odsIsUnderMaintenance;

  /// No description provided for @checkAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkAgain;

  /// No description provided for @updateYourNameAndPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Update your name and phone number'**
  String get updateYourNameAndPhoneNumber;

  /// No description provided for @updateYourSignInPassword.
  ///
  /// In en, this message translates to:
  /// **'Update your sign-in password'**
  String get updateYourSignInPassword;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @chooseHowOdsLooksOnThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Choose how ODS looks on this device'**
  String get chooseHowOdsLooksOnThisDevice;

  /// No description provided for @chooseAppearance.
  ///
  /// In en, this message translates to:
  /// **'Choose appearance'**
  String get chooseAppearance;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @verificationCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Verification code required'**
  String get verificationCodeRequired;

  /// No description provided for @verifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying…'**
  String get verifying;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @builtInPhase.
  ///
  /// In en, this message translates to:
  /// **'Built in Phase {phase}.'**
  String builtInPhase(Object phase);

  /// No description provided for @enterAtLeast3CharactersToSearch.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 3 characters to search.'**
  String get enterAtLeast3CharactersToSearch;

  /// No description provided for @noPlacesFoundTryAnotherName.
  ///
  /// In en, this message translates to:
  /// **'No places found. Try another name.'**
  String get noPlacesFoundTryAnotherName;

  /// No description provided for @searchIsUnavailableCheckYourConnectionAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Search is unavailable. Check your connection and try again.'**
  String get searchIsUnavailableCheckYourConnectionAndTryAgain;

  /// No description provided for @couldNotReadSearchResultsPleaseTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Could not read search results. Please try again.'**
  String get couldNotReadSearchResultsPleaseTryAgain;

  /// No description provided for @selectALocationOnTheMap.
  ///
  /// In en, this message translates to:
  /// **'Select a location on the map.'**
  String get selectALocationOnTheMap;

  /// No description provided for @selectLocation.
  ///
  /// In en, this message translates to:
  /// **'Select location'**
  String get selectLocation;

  /// No description provided for @searchByPlaceNameOrTapTheMapMap.
  ///
  /// In en, this message translates to:
  /// **'Search by place name or tap the map. Map data © OpenStreetMap contributors.'**
  String get searchByPlaceNameOrTapTheMapMap;

  /// No description provided for @searchPlaceOrAddress.
  ///
  /// In en, this message translates to:
  /// **'Search place or address'**
  String get searchPlaceOrAddress;

  /// No description provided for @eGKariakooMarket.
  ///
  /// In en, this message translates to:
  /// **'e.g. Kariakoo Market'**
  String get eGKariakooMarket;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected: {latitude}, {longitude}'**
  String selected(Object latitude, Object longitude);

  /// No description provided for @toLabel.
  ///
  /// In en, this message translates to:
  /// **'To {destination}'**
  String toLabel(Object destination);

  /// No description provided for @toRecipient.
  ///
  /// In en, this message translates to:
  /// **'To recipient'**
  String get toRecipient;

  /// No description provided for @toYourLocation.
  ///
  /// In en, this message translates to:
  /// **'To your location'**
  String get toYourLocation;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @logOutFromAllDevices.
  ///
  /// In en, this message translates to:
  /// **'Log out from all devices'**
  String get logOutFromAllDevices;

  /// No description provided for @logOutFromAllDevicesLabel.
  ///
  /// In en, this message translates to:
  /// **'Log out from all devices?'**
  String get logOutFromAllDevicesLabel;

  /// No description provided for @logOutLabel.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutLabel;

  /// No description provided for @youWillBeSignedOutOnEveryDeviceWhere.
  ///
  /// In en, this message translates to:
  /// **'You will be signed out on every device where you are currently logged in. You will need to sign in again on each one.'**
  String get youWillBeSignedOutOnEveryDeviceWhere;

  /// No description provided for @youWillNeedToSignInAgainToContinue.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to continue.'**
  String get youWillNeedToSignInAgainToContinue;

  /// No description provided for @feeBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Fee breakdown'**
  String get feeBreakdown;

  /// No description provided for @busCargoFare.
  ///
  /// In en, this message translates to:
  /// **'Bus / cargo fare'**
  String get busCargoFare;

  /// No description provided for @calculatingFee.
  ///
  /// In en, this message translates to:
  /// **'Calculating fee…'**
  String get calculatingFee;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to login'**
  String get backToLogin;

  /// No description provided for @panel.
  ///
  /// In en, this message translates to:
  /// **'{role} panel'**
  String panel(Object role);

  /// No description provided for @rewardProgress.
  ///
  /// In en, this message translates to:
  /// **'Reward progress'**
  String get rewardProgress;

  /// No description provided for @tier1Off.
  ///
  /// In en, this message translates to:
  /// **'Tier 1 · {percent}% off'**
  String tier1Off(Object percent);

  /// No description provided for @thisMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get thisMonthLabel;

  /// No description provided for @tier2FreeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Tier 2 · Free delivery'**
  String get tier2FreeDelivery;

  /// No description provided for @inRollingWindow.
  ///
  /// In en, this message translates to:
  /// **'in rolling window'**
  String get inRollingWindow;

  /// No description provided for @availableLabelText.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE'**
  String get availableLabelText;

  /// No description provided for @expires.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String expires(Object date);

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'{remaining} more {period}'**
  String more(Object remaining, Object period);

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @kiswahili.
  ///
  /// In en, this message translates to:
  /// **'Kiswahili'**
  String get kiswahili;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Zero Distance Services'**
  String get tagline;

  /// No description provided for @verificationInstruction.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit {codeType, select, recipient{recipient} other{distributor}} code to {action, select, deliver{deliver} release{release} other{pick up}} this delivery.'**
  String verificationInstruction(String action, String codeType);

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get daily;

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @biweekly.
  ///
  /// In en, this message translates to:
  /// **'Biweekly'**
  String get biweekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @fuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuel;

  /// No description provided for @salary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get salary;

  /// No description provided for @rent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get rent;

  /// No description provided for @utilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilities;

  /// No description provided for @supplies.
  ///
  /// In en, this message translates to:
  /// **'Supplies'**
  String get supplies;

  /// No description provided for @maintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenance;

  /// No description provided for @transportProvider.
  ///
  /// In en, this message translates to:
  /// **'Transport provider'**
  String get transportProvider;

  /// No description provided for @network.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get network;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @availableRiderCount.
  ///
  /// In en, this message translates to:
  /// **'{trackingId} · {count, plural, one{1 available rider} other{{count} available riders}}'**
  String availableRiderCount(String trackingId, int count);

  /// No description provided for @branchPackageCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 package at branch} other{{count} packages at branch}}'**
  String branchPackageCount(int count);

  /// No description provided for @ledgerEntryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 entry} other{{count} entries}}'**
  String ledgerEntryCount(int count);

  /// No description provided for @createdOn.
  ///
  /// In en, this message translates to:
  /// **'Created {date}'**
  String createdOn(String date);

  /// No description provided for @rider.
  ///
  /// In en, this message translates to:
  /// **'Rider'**
  String get rider;

  /// No description provided for @riderById.
  ///
  /// In en, this message translates to:
  /// **'Rider #{id}'**
  String riderById(Object id);

  /// No description provided for @dispatcherRole.
  ///
  /// In en, this message translates to:
  /// **'Dispatcher'**
  String get dispatcherRole;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @orderIdWithValue.
  ///
  /// In en, this message translates to:
  /// **'Order ID: {id}'**
  String orderIdWithValue(Object id);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours'**
  String durationHours(Object hours);

  /// No description provided for @lastRunTime.
  ///
  /// In en, this message translates to:
  /// **'Last run {time}'**
  String lastRunTime(Object time);

  /// No description provided for @busStopName.
  ///
  /// In en, this message translates to:
  /// **'Bus stop'**
  String get busStopName;

  /// No description provided for @otherOption.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherOption;

  /// No description provided for @userCreated.
  ///
  /// In en, this message translates to:
  /// **'{role} created: {name}'**
  String userCreated(Object role, Object name);

  /// No description provided for @oneDayAtBranch.
  ///
  /// In en, this message translates to:
  /// **'1d at branch'**
  String get oneDayAtBranch;

  /// No description provided for @phoneNumberExample.
  ///
  /// In en, this message translates to:
  /// **'0712 345 678'**
  String get phoneNumberExample;

  /// No description provided for @resetCodeRetryInstructions.
  ///
  /// In en, this message translates to:
  /// **'Wait 5 minutes between requests, up to 5 codes in 12 hours. Five incorrect code entries lock password reset for 12 hours.'**
  String get resetCodeRetryInstructions;

  /// No description provided for @enterDeliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Enter your current location — this is where the rider will bring the products.'**
  String get enterDeliveryLocation;

  /// No description provided for @manualPaymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Your {method} payment of {amount} has been recorded. The branch manager needs to approve it before the delivery can proceed.'**
  String manualPaymentRecorded(Object method, Object amount);

  /// No description provided for @recordManualPaymentPrompt.
  ///
  /// In en, this message translates to:
  /// **'Record a manual payment of {amount} for this delivery. The branch manager will approve it once they confirm receipt.'**
  String recordManualPaymentPrompt(Object amount);

  /// No description provided for @regionalPricingExplanation.
  ///
  /// In en, this message translates to:
  /// **'The ODS fee defaults to TZS 2,000. The minimum and rounding settings below affect the final amount. Bus/cargo transport is paid separately to the provider outside the app.'**
  String get regionalPricingExplanation;

  /// No description provided for @confirmArrivalInstructions.
  ///
  /// In en, this message translates to:
  /// **'Only confirm after the recipient or the bus/cargo provider has acknowledged that {trackingId} reached {destination}.'**
  String confirmArrivalInstructions(Object trackingId, Object destination);

  /// No description provided for @riderAssignmentConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Assigned to {riderName}. The rider can accept it from Tasks.'**
  String riderAssignmentConfirmation(Object riderName);

  /// No description provided for @riderReassignmentExplanation.
  ///
  /// In en, this message translates to:
  /// **'Currently with {riderName}. You can change the assignment because the rider has not accepted it yet.'**
  String riderReassignmentExplanation(Object riderName);

  /// No description provided for @resetCodeSentExplanation.
  ///
  /// In en, this message translates to:
  /// **'If an account matches {email}, a code will be sent to its registered phone. Delivery may take a few minutes. If you requested a code in the last 5 minutes, use that code.'**
  String resetCodeSentExplanation(Object email);

  /// No description provided for @maintenanceExplanation.
  ///
  /// In en, this message translates to:
  /// **'We are working to restore service. Please check back soon. Only the owner can sign in while maintenance is active.'**
  String get maintenanceExplanation;

  /// No description provided for @january.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get january;

  /// No description provided for @february.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get february;

  /// No description provided for @march.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get march;

  /// No description provided for @april.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get april;

  /// No description provided for @may.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get may;

  /// No description provided for @june.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get june;

  /// No description provided for @july.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get july;

  /// No description provided for @august.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get august;

  /// No description provided for @september.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get september;

  /// No description provided for @october.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get october;

  /// No description provided for @november.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get november;

  /// No description provided for @december.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get december;

  /// No description provided for @confirmUserAction.
  ///
  /// In en, this message translates to:
  /// **'{action} {name}?'**
  String confirmUserAction(Object action, Object name);

  /// No description provided for @januaryShort.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get januaryShort;

  /// No description provided for @februaryShort.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get februaryShort;

  /// No description provided for @marchShort.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get marchShort;

  /// No description provided for @aprilShort.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get aprilShort;

  /// No description provided for @mayShort.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get mayShort;

  /// No description provided for @juneShort.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get juneShort;

  /// No description provided for @julyShort.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get julyShort;

  /// No description provided for @augustShort.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get augustShort;

  /// No description provided for @septemberShort.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get septemberShort;

  /// No description provided for @octoberShort.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get octoberShort;

  /// No description provided for @novemberShort.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get novemberShort;

  /// No description provided for @decemberShort.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get decemberShort;

  /// No description provided for @selectDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectDeliveries;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get deselectAll;

  /// No description provided for @selectedDeliveries.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedDeliveries(Object count);

  /// No description provided for @selectAtLeastOneDelivery.
  ///
  /// In en, this message translates to:
  /// **'Select at least one delivery to export.'**
  String get selectAtLeastOneDelivery;

  /// No description provided for @exportSharePdf.
  ///
  /// In en, this message translates to:
  /// **'Export & share PDF'**
  String get exportSharePdf;

  /// No description provided for @preparingPdf.
  ///
  /// In en, this message translates to:
  /// **'Preparing PDF…'**
  String get preparingPdf;

  /// No description provided for @couldNotExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Could not create the PDF. Please try again.'**
  String get couldNotExportPdf;

  /// No description provided for @dispatchManifest.
  ///
  /// In en, this message translates to:
  /// **'Regional dispatch manifest'**
  String get dispatchManifest;

  /// No description provided for @generatedOn.
  ///
  /// In en, this message translates to:
  /// **'Generated {date}'**
  String generatedOn(Object date);

  /// No description provided for @deliveriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} deliveries'**
  String deliveriesCount(Object count);

  /// No description provided for @manifestSummary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get manifestSummary;

  /// No description provided for @itemsColumn.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get itemsColumn;

  /// No description provided for @onlinePayment.
  ///
  /// In en, this message translates to:
  /// **'Online payment'**
  String get onlinePayment;

  /// No description provided for @customPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Custom payment methods'**
  String get customPaymentMethods;

  /// No description provided for @chooseWhichPaymentMethodsAreAvailableWhenRecording.
  ///
  /// In en, this message translates to:
  /// **'Choose which payment methods are available when recording payments.'**
  String get chooseWhichPaymentMethodsAreAvailableWhenRecording;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @addPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Add payment method'**
  String get addPaymentMethod;

  /// No description provided for @editPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Edit payment method'**
  String get editPaymentMethod;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deletePaymentMethodTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete payment method?'**
  String get deletePaymentMethodTitle;

  /// No description provided for @thisPaymentMethodWillBePermanentlyRemoved.
  ///
  /// In en, this message translates to:
  /// **'This payment method will be permanently removed.'**
  String get thisPaymentMethodWillBePermanentlyRemoved;

  /// No description provided for @paymentMethodNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Bank transfer, Lipa namba'**
  String get paymentMethodNameHint;

  /// No description provided for @paymentNumber.
  ///
  /// In en, this message translates to:
  /// **'Payment number'**
  String get paymentNumber;

  /// No description provided for @paymentNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 0754 123 456, Lipa namba, bank account'**
  String get paymentNumberHint;

  /// No description provided for @paymentName.
  ///
  /// In en, this message translates to:
  /// **'Registered name'**
  String get paymentName;

  /// No description provided for @paymentNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ODS Logistics Ltd, John Doe'**
  String get paymentNameHint;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// No description provided for @paymentMethodNameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Payment method name is required.'**
  String get paymentMethodNameIsRequired;

  /// No description provided for @paymentMethodAdded.
  ///
  /// In en, this message translates to:
  /// **'Payment method added.'**
  String get paymentMethodAdded;

  /// No description provided for @paymentMethodUpdated.
  ///
  /// In en, this message translates to:
  /// **'Payment method updated.'**
  String get paymentMethodUpdated;

  /// No description provided for @paymentMethodDeleted.
  ///
  /// In en, this message translates to:
  /// **'Payment method deleted.'**
  String get paymentMethodDeleted;

  /// No description provided for @couldNotLoadPaymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Could not load payment methods.'**
  String get couldNotLoadPaymentMethods;

  /// No description provided for @noCustomPaymentMethodsYet.
  ///
  /// In en, this message translates to:
  /// **'No custom payment methods yet.'**
  String get noCustomPaymentMethodsYet;

  /// No description provided for @waysToPayForDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Ways you can pay for your deliveries.'**
  String get waysToPayForDeliveries;

  /// No description provided for @payTo.
  ///
  /// In en, this message translates to:
  /// **'Pay to'**
  String get payTo;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @noPaymentMethodsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No payment methods available yet.'**
  String get noPaymentMethodsAvailable;

  /// No description provided for @partialPayment.
  ///
  /// In en, this message translates to:
  /// **'Partial Payment'**
  String get partialPayment;

  /// No description provided for @paymentRejectedBadge.
  ///
  /// In en, this message translates to:
  /// **'Payment Rejected'**
  String get paymentRejectedBadge;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Order total'**
  String get orderTotal;

  /// No description provided for @totalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid'**
  String get totalPaid;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistory;

  /// No description provided for @alreadyPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get alreadyPaid;

  /// No description provided for @remainingDue.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remainingDue;

  /// No description provided for @approvePartialPayment.
  ///
  /// In en, this message translates to:
  /// **'Approve Partial Payment'**
  String get approvePartialPayment;

  /// No description provided for @confirmPartialPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm Partial Payment'**
  String get confirmPartialPayment;

  /// No description provided for @partialApprovalNotice.
  ///
  /// In en, this message translates to:
  /// **'This approval records a partial payment. The order will remain awaiting payment.'**
  String get partialApprovalNotice;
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
      <String>['en', 'sw'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'sw':
      return AppLocalizationsSw();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
