// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get networkRequestFailed => 'Network request failed';

  @override
  String get serverError => 'Server error';

  @override
  String get authenticationRequired => 'Authentication required';

  @override
  String get resourceNotFound => 'Resource not found';

  @override
  String get failedToParseResponse => 'Failed to parse response';

  @override
  String get storageOperationFailed => 'Storage operation failed';

  @override
  String get requestWasCancelled => 'Request was cancelled';

  @override
  String get anUnexpectedErrorOccurred => 'An unexpected error occurred';

  @override
  String get unableToReachTheServerPleaseCheckYourInternet =>
      'Unable to reach the server. Please check your internet connection and try again.';

  @override
  String get somethingWentWrongOnOurSidePleaseTryAgain =>
      'Something went wrong on our side. Please try again.';

  @override
  String get theRequestCouldNotBeCompleted =>
      'The request could not be completed.';

  @override
  String get yourSessionHasExpiredPleaseSignInAgain =>
      'Your session has expired. Please sign in again.';

  @override
  String get pleaseCheckYourInputAndTryAgain =>
      'Please check your input and try again.';

  @override
  String get theRequestedItemCouldNotBeFound =>
      'The requested item could not be found.';

  @override
  String get theRequestWasCancelled => 'The request was cancelled.';

  @override
  String get somethingUnexpectedHappenedPleaseTryAgain =>
      'Something unexpected happened. Please try again.';

  @override
  String get accept => 'Accept';

  @override
  String get theRequestTimedOutPleaseTryAgain =>
      'The request timed out. Please try again.';

  @override
  String get theServerCertificateCouldNotBeVerified =>
      'The server certificate could not be verified.';

  @override
  String get couldNotReachTheServer => 'Could not reach the server.';

  @override
  String get noResponseFromServer => 'No response from server.';

  @override
  String unexpectedResponseStatus(Object statusCode) {
    return 'Unexpected response (status $statusCode).';
  }

  @override
  String get authenticationRequiredLabel => 'Authentication required.';

  @override
  String get youDoNotHaveAccessToThisResource =>
      'You do not have access to this resource.';

  @override
  String get somethingWentWrongOnOurSide => 'Something went wrong on our side.';

  @override
  String get pageNotFound => 'Page not found';

  @override
  String noRouteFor(Object route) {
    return 'No route for \"$route\".';
  }

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String get closed => 'Closed';

  @override
  String get officeScheduleIsUnavailable => 'Office schedule is unavailable.';

  @override
  String get noScheduleIsSetRequestsAreCurrentlyUnrestricted =>
      'No schedule is set. Requests are currently unrestricted.';

  @override
  String requestsAreAvailableNowUntil(Object time) {
    return 'Requests are available now until $time.';
  }

  @override
  String requestsOpenTodayAt(Object time) {
    return 'Requests open today at $time.';
  }

  @override
  String requestsNextOpenAt(Object day, Object time) {
    return 'Requests next open $day at $time.';
  }

  @override
  String get thisOfficeIsClosedAllWeekRequestsAreUnavailable =>
      'This office is closed all week. Requests are unavailable.';

  @override
  String get thisField => 'This field';

  @override
  String isRequired(Object field) {
    return '$field is required.';
  }

  @override
  String mustBeAtLeastCharacters(Object field, Object minimum) {
    return '$field must be at least $minimum characters.';
  }

  @override
  String mustBeAtMostCharacters(Object field, Object maximum) {
    return '$field must be at most $maximum characters.';
  }

  @override
  String get emailIsRequired => 'Email is required.';

  @override
  String get enterAValidEmailAddress => 'Enter a valid email address.';

  @override
  String get phoneNumberIsRequired => 'Phone number is required.';

  @override
  String get enterAValidTanzaniaPhoneNumberEG0712 =>
      'Enter a valid Tanzania phone number (e.g. 0712 345 678).';

  @override
  String get nidaNumberIsRequired => 'NIDA number is required.';

  @override
  String get nidaNumberMustBeExactly20Digits =>
      'NIDA number must be exactly 20 digits.';

  @override
  String get plateNumberIsRequired => 'Plate number is required.';

  @override
  String get enterAValidPlateNumberEGAbc123Or =>
      'Enter a valid plate number (e.g. ABC123 or T123ABC).';

  @override
  String get passwordIsRequired => 'Password is required.';

  @override
  String passwordMustBeAtLeastCharacters(Object minimum) {
    return 'Password must be at least $minimum characters.';
  }

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get pending => 'Pending';

  @override
  String get sent => 'Sent';

  @override
  String get failed => 'Failed';

  @override
  String get unknown => 'Unknown';

  @override
  String get low => 'Low';

  @override
  String get normal => 'Normal';

  @override
  String get high => 'High';

  @override
  String get urgent => 'Urgent';

  @override
  String get receive => 'Receive';

  @override
  String get send => 'Send';

  @override
  String get regional => 'Regional';

  @override
  String get awaitingPayment => 'Awaiting payment';

  @override
  String get readyForPickup => 'Ready for pickup';

  @override
  String get batching => 'Batching';

  @override
  String get riderAssigned => 'Rider assigned';

  @override
  String get riderOnTheWay => 'Rider on the way';

  @override
  String get pickedUp => 'Picked up';

  @override
  String get dispatched => 'Dispatched';

  @override
  String get delivered => 'Delivered';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get expired => 'Expired';

  @override
  String transport(Object currency, Object amount, Object fare) {
    return '$currency $amount + $fare transport';
  }

  @override
  String item(Object id) {
    return 'Item #$id';
  }

  @override
  String get bus => 'Bus';

  @override
  String get cargo => 'Cargo';

  @override
  String get riderBaseline => 'Rider baseline';

  @override
  String get riderBonus => 'Rider bonus';

  @override
  String get dispatcherPerPackage => 'Dispatcher (per package)';

  @override
  String get dispatcherShift => 'Dispatcher (shift)';

  @override
  String get dispatcher => 'Dispatcher (%)';

  @override
  String get adjustment => 'Adjustment';

  @override
  String get approved => 'Approved';

  @override
  String get paid => 'Paid';

  @override
  String get cash => 'Cash';

  @override
  String get manual => 'Manual';

  @override
  String get fullPayment => 'Full payment';

  @override
  String get odsFee => 'ODS fee';

  @override
  String get transportFare => 'Transport fare';

  @override
  String get odsDeliveryFee => 'ODS delivery fee';

  @override
  String get clickpesa => 'ClickPesa';

  @override
  String get processing => 'Processing';

  @override
  String get completed => 'Completed';

  @override
  String get refunded => 'Refunded';

  @override
  String get mobileMoney => 'Mobile money';

  @override
  String get bankTransfer => 'Bank transfer';

  @override
  String get noExpirySet => 'No expiry set';

  @override
  String get expiresSoon => 'Expires soon';

  @override
  String expiresInH(Object hours) {
    return 'Expires in ${hours}h';
  }

  @override
  String expiresInD(Object days) {
    return 'Expires in ${days}d';
  }

  @override
  String get forgotPassword => 'Forgot password';

  @override
  String get backToSignIn => 'Back to sign in';

  @override
  String get resetYourPassword => 'Reset your password';

  @override
  String get enterTheEmailAddressOnYourOdsAccountIf =>
      'Enter the email address on your ODS account. If it matches, we will send a verification code to the phone registered to that account.';

  @override
  String get email => 'Email';

  @override
  String get nameExampleCom => 'name@example.com';

  @override
  String get sendVerificationCode => 'Send verification code';

  @override
  String get wait5MinutesBetweenRequestsUpTo5Codes =>
      'Wait 5 minutes between requests (up to 5 codes in 12 hours). A code expires after 15 minutes.';

  @override
  String get odsLogo => 'ODS logo';

  @override
  String get welcomeToOds => 'Welcome to ODS';

  @override
  String get youExampleCom => 'you@example.com';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get forgotPasswordLabel => 'Forgot password?';

  @override
  String get donTHaveAnAccount => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign up';

  @override
  String get accountCreated => 'Account created';

  @override
  String get yourDistributorAccountHasBeenCreatedAndIsPending =>
      'Your distributor account has been created and is pending approval. You will be able to sign in once an administrator approves your account.';

  @override
  String get createAccount => 'Create account';

  @override
  String get back => 'Back';

  @override
  String get distributorRegistration => 'Distributor registration';

  @override
  String get createYourOdsAccountAnAdministratorWillReviewAnd =>
      'Create your ODS account. An administrator will review and approve it before you can sign in.';

  @override
  String get fullName => 'Full name';

  @override
  String get asItAppearsOnYourNeolifeAccount =>
      'As it appears on your NeoLife account';

  @override
  String get yourFullName => 'Your full name';

  @override
  String get yourName => 'Your name';

  @override
  String get distributorId => 'Distributor ID';

  @override
  String get yourNeolifeDistributorId => 'Your NeoLife distributor ID';

  @override
  String get phone => 'Phone';

  @override
  String get atLeast8Characters => 'At least 8 characters';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get alreadyHaveAnAccount => 'Already have an account?';

  @override
  String get ifYouRequestedACodeInTheLast5 =>
      'If you requested a code in the last 5 minutes, use that code. Otherwise, a new code will be sent to the registered phone if this email matches an account.';

  @override
  String get verifyAndReset => 'Verify and reset';

  @override
  String get enterYourVerificationCode => 'Enter your verification code';

  @override
  String get enterThe6DigitCodeFromYourSmsIt =>
      'Enter the 6-digit code from your SMS. It expires 15 minutes after it was issued.';

  @override
  String get label6DigitCode => '6-digit code';

  @override
  String get label123456 => '123456';

  @override
  String get enterThe6DigitCodeFromYourSms =>
      'Enter the 6-digit code from your SMS.';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get changePassword => 'Change password';

  @override
  String get resendCode => 'Resend code';

  @override
  String get requestReceived => 'Request received';

  @override
  String get passwordUpdated => 'Password updated';

  @override
  String get yourPasswordHasBeenChangedSignInUsingYour =>
      'Your password has been changed. Sign in using your new password.';

  @override
  String get returnToSignIn => 'Return to sign in';

  @override
  String get sendingUssdPrompt => 'Sending USSD prompt…';

  @override
  String get recordingManualPayment => 'Recording manual payment…';

  @override
  String get takingLongerThanExpectedCheckYourPhoneOrTap =>
      'Taking longer than expected. Check your phone, or tap Refresh status.';

  @override
  String get distributor => 'Distributor';

  @override
  String get home => 'Home';

  @override
  String deliveryCreatedCompletePaymentToConfirm(Object trackingId) {
    return 'Delivery $trackingId created. Complete payment to confirm.';
  }

  @override
  String get newDelivery => 'New delivery';

  @override
  String get hours => 'Hours';

  @override
  String get history => 'History';

  @override
  String get profile => 'Profile';

  @override
  String get search => 'Search';

  @override
  String get trackingId => 'Tracking ID';

  @override
  String get loadingDeliveries => 'Loading deliveries…';

  @override
  String get couldNotLoadYourDeliveries => 'Could not load your deliveries.';

  @override
  String get noDeliveries => 'No deliveries';

  @override
  String get tryClearingTheFilters => 'Try clearing the filters.';

  @override
  String get yourDeliveryHistoryWillAppearHere =>
      'Your delivery history will appear here.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get all => 'All';

  @override
  String get active => 'Active';

  @override
  String get allServices => 'All services';

  @override
  String get loadingYourDashboard => 'Loading your dashboard…';

  @override
  String get couldNotLoadYourDashboard => 'Could not load your dashboard.';

  @override
  String get yourDeliveries => 'Your deliveries';

  @override
  String get deliveredThisMonth => 'Delivered this month';

  @override
  String get totalThisMonth => 'Total this month';

  @override
  String get spentThisMonth => 'Spent this month';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get youHaveARewardAvailableUseItOnYour =>
      'You have a reward available! Use it on your next delivery.';

  @override
  String tzsM(Object amount) {
    return 'TZS ${amount}M';
  }

  @override
  String tzsK(Object amount) {
    return 'TZS ${amount}k';
  }

  @override
  String tzs(Object amount) {
    return 'TZS $amount';
  }

  @override
  String get loadingOfficeHours => 'Loading office hours…';

  @override
  String get couldNotLoadOfficeHours => 'Could not load office hours.';

  @override
  String get noActiveOffices => 'No active offices';

  @override
  String get thereAreNoActivePickupBranchesToShow =>
      'There are no active pickup branches to show.';

  @override
  String get officeHours => 'Office hours';

  @override
  String get checkEachActiveBranchBeforeStartingADeliveryTimes =>
      'Check each active branch before starting a delivery. Times are shown in Tanzania local time.';

  @override
  String get notSignedIn => 'Not signed in.';

  @override
  String get user => 'User';

  @override
  String get pendingApproval => 'Pending approval';

  @override
  String get suspended => 'Suspended';

  @override
  String get deactivated => 'Deactivated';

  @override
  String get contact => 'Contact';

  @override
  String get account => 'Account';

  @override
  String get notAssignedYet => 'Not assigned yet';

  @override
  String get memberSince => 'Member since';

  @override
  String get branch => 'Branch';

  @override
  String get noBranchAssigned => 'No branch assigned';

  @override
  String version(Object versionNumber) {
    return 'Version $versionNumber';
  }

  @override
  String get hoursNotSet => 'Hours not set';

  @override
  String get openNow => 'Open now';

  @override
  String get closedNow => 'Closed now';

  @override
  String get unableToCheckPaymentStatusPleaseTryAgain =>
      'Unable to check payment status. Please try again.';

  @override
  String get paymentApprovedYourDeliveryIsReadyForProcessing =>
      'Payment approved. Your delivery is ready for processing.';

  @override
  String paymentStatusUpdated(Object status) {
    return 'Payment status updated: $status.';
  }

  @override
  String get paymentIsStillAwaitingManagerApproval =>
      'Payment is still awaiting manager approval.';

  @override
  String get noManualPaymentIsAwaitingApprovalYouMayRetry =>
      'No manual payment is awaiting approval. You may retry payment.';

  @override
  String get manualPaymentPending => 'Manual payment pending';

  @override
  String get paymentRequired => 'Payment required';

  @override
  String get yourManualPaymentRequestIsWaitingForApprovalCheck =>
      'Your manual payment request is waiting for approval. Check its status instead of submitting another payment.';

  @override
  String get completePaymentToUnlockThisDeliveryForProcessing =>
      'Complete payment to unlock this delivery for processing.';

  @override
  String get checkingStatus => 'Checking status…';

  @override
  String get checkPaymentStatus => 'Check payment status';

  @override
  String pay(Object amount) {
    return 'Pay $amount';
  }

  @override
  String get checkingPaymentStatus => 'Checking payment status...';

  @override
  String get payForDelivery => 'Pay for delivery';

  @override
  String get totalDue => 'Total due';

  @override
  String get ussdPromptWillBeSentTo => 'USSD prompt will be sent to:';

  @override
  String get label0712345678Or255712345678 => '0712 345 678 or 255712345678';

  @override
  String get sendUssdPrompt => 'Send USSD prompt';

  @override
  String get or => '— or —';

  @override
  String get payAtBranchCash => 'Pay at branch (cash)';

  @override
  String get cancel => 'Cancel';

  @override
  String get stillAwaitingManagerApproval => 'Still awaiting manager approval.';

  @override
  String get checkYourPhone => 'Check your phone';

  @override
  String get enterYourPinOnTheUssdPromptToConfirm =>
      'Enter your PIN on the USSD prompt to confirm payment.';

  @override
  String get waitingForConfirmation => 'Waiting for confirmation…';

  @override
  String get refreshStatus => 'Refresh status';

  @override
  String reference(Object referenceNumber) {
    return 'Reference: $referenceNumber';
  }

  @override
  String get closePaymentWillStillComplete =>
      'Close (payment will still complete)';

  @override
  String get awaitingApproval => 'Awaiting approval';

  @override
  String get checkStatus => 'Check status';

  @override
  String get close => 'Close';

  @override
  String get paymentReceived => 'Payment received';

  @override
  String get paymentFailed => 'Payment failed';

  @override
  String get tryAgain => 'Try again';

  @override
  String get payAtBranch => 'Pay at branch?';

  @override
  String get method => 'Method';

  @override
  String get manualOther => 'Manual / other';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get eGPaidAtBranchReception => 'e.g. paid at branch reception';

  @override
  String get record => 'Record';

  @override
  String get payAtBranchTitle => 'Pay at branch';

  @override
  String get selectPaymentMethod => 'How did you pay?';

  @override
  String get amountPaid => 'Amount paid';

  @override
  String get payerName => 'Payer name';

  @override
  String get payerNameHint => 'Name shown on the payment or receipt';

  @override
  String get phoneOrPaymentReferenceOptional =>
      'Phone number or payment reference (optional)';

  @override
  String get eGTransactionIdOrSenderPhone =>
      'e.g. transaction ID or sender phone';

  @override
  String get recordPayment => 'Record payment';

  @override
  String get payer => 'Payer';

  @override
  String get paymentReference => 'Payment reference';

  @override
  String get verificationCodes => 'Verification codes';

  @override
  String get doneIHaveSavedTheCodes => 'Done — I have saved the codes';

  @override
  String get distributorCode => 'Distributor code';

  @override
  String get giveToTheRiderOrReceiverAtPickup =>
      'Give to the Rider or Receiver at pickup.';

  @override
  String get recipientCode => 'Recipient code';

  @override
  String get giveToTheRecipientAtDeliveryHandover =>
      'Give to the recipient at delivery handover.';

  @override
  String get codesAreEncryptedOnTheServerAndRemainAvailable =>
      'Codes are encrypted on the server and remain available until they expire. Copy them before sharing.';

  @override
  String get copy => 'Copy';

  @override
  String copied(Object label) {
    return '$label copied.';
  }

  @override
  String get order => 'Order';

  @override
  String get location => 'Location';

  @override
  String get review => 'Review';

  @override
  String newDeliveryLabel(Object step) {
    return 'New delivery · $step';
  }

  @override
  String stepOf(Object step, Object total) {
    return 'Step $step of $total';
  }

  @override
  String get recipient => 'Recipient';

  @override
  String get busFare => 'Bus fare';

  @override
  String newRegional(Object step) {
    return 'New Regional · $step';
  }

  @override
  String get pickupSource => 'Pickup source';

  @override
  String get pickup => 'Pickup';

  @override
  String newSend(Object step) {
    return 'New Send · $step';
  }

  @override
  String get whereAreYouDispatchingFrom => 'Where are you dispatching from?';

  @override
  String get enterYourCurrentLocationThisIsWhereTheRider =>
      'Enter your current location — this is where the rider will collect the products.';

  @override
  String get whereIsThePackage => 'Where is the package?';

  @override
  String get chooseThePickupPointARiderWillCollectThe =>
      'Choose the pickup point. A rider will collect the package from there.';

  @override
  String get myLocation => 'My location';

  @override
  String get odsBranch => 'ODS branch';

  @override
  String get addAtLeastOneValidItem => 'Add at least one valid item.';

  @override
  String get howDidYouPlaceThisOrder => 'How did you place this order?';

  @override
  String get mCommerce => 'M-Commerce';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get pickupContactPhone => 'Pickup contact phone';

  @override
  String get usedByTheBranchAndRiderToReachYou =>
      'Used by the branch and rider to reach you at pickup.';

  @override
  String get next => 'Next';

  @override
  String get exgoOrderIds => 'EXGO Order IDs';

  @override
  String get addAnother => 'Add another';

  @override
  String get enterOneOrderIdPerRowAddMultipleIf =>
      'Enter one order ID per row. Add multiple if this delivery includes more than one order.';

  @override
  String orderId(Object index) {
    return 'Order ID $index';
  }

  @override
  String get exgo12345 => 'EXGO-12345';

  @override
  String get enterAnOrderId => 'Enter an order ID.';

  @override
  String get remove => 'Remove';

  @override
  String get products => 'Products';

  @override
  String get addProduct => 'Add product';

  @override
  String get enterEachProductWithItsCodeAndQuantity =>
      'Enter each product with its code and quantity.';

  @override
  String product(Object index) {
    return 'Product $index';
  }

  @override
  String get productName => 'Product name';

  @override
  String get salmonOil => 'Salmon Oil';

  @override
  String get productNameIsRequired => 'Product name is required.';

  @override
  String get productCode => 'Product code';

  @override
  String get slm001 => 'SLM-001';

  @override
  String get productCodeIsRequired => 'Product code is required.';

  @override
  String get qty => 'Qty';

  @override
  String get qtyLabel => 'Qty?';

  @override
  String get loadingBranches => 'Loading branches…';

  @override
  String get noPickupBranchesAvailable => 'No pickup branches available';

  @override
  String get contactThePlatformOwnerNoActiveBranchesAreCurrently =>
      'Contact the platform owner — no active branches are currently accepting pickups.';

  @override
  String get whereShouldWeDeliver => 'Where should we deliver?';

  @override
  String get address => 'Address';

  @override
  String get streetAreaCity => 'Street, area, city';

  @override
  String get addressIsRequired => 'Address is required.';

  @override
  String get addressIsTooShort => 'Address is too short.';

  @override
  String get thisBranchIsCurrentlyClosedForDeliveryRequests =>
      'This branch is currently closed for delivery requests.';

  @override
  String get computingDeliveryFee => 'Computing delivery fee…';

  @override
  String get submitPay => 'Submit & pay';

  @override
  String get deliverTo => 'Deliver to';

  @override
  String items(Object count) {
    return 'Items ($count)';
  }

  @override
  String get price => 'Price';

  @override
  String get discount => 'Discount';

  @override
  String get total => 'Total';

  @override
  String get youWillBeRedirectedToPaymentAfterSubmitting =>
      'You will be redirected to payment after submitting.';

  @override
  String get transportChargesVaryByBusOrCargoProviderAgree =>
      'Transport charges vary by bus or cargo provider. Agree the fare directly with them and pay outside the app.';

  @override
  String couldNotLoadTheOdsFee(Object errorMessage) {
    return 'Could not load the ODS fee: $errorMessage';
  }

  @override
  String get retry => 'Retry';

  @override
  String get odsDeliveryFeeTzs => 'ODS delivery fee (TZS)';

  @override
  String get setByTheManagerThisIsTheAmountPaid =>
      'Set by the manager. This is the amount paid in the app.';

  @override
  String get twoSeparateCharges => 'Two separate charges';

  @override
  String get regionalDeliveryHasTwoChargesOdsDeliveryFeeSet =>
      'Regional delivery has two charges:\n• ODS delivery fee — set by the manager and paid in this app\n• Bus/cargo fare varies by provider. Agree the amount and pay the transport provider directly outside the app.';

  @override
  String get whoIsReceivingTheProducts => 'Who is receiving the products?';

  @override
  String get theRecipientWillCollectThePackageFromTheBus =>
      'The recipient will collect the package from the bus or cargo station in their region.';

  @override
  String get recipientName => 'Recipient name';

  @override
  String get recipientNameIsRequired => 'Recipient name is required.';

  @override
  String get nameIsTooShort => 'Name is too short.';

  @override
  String get recipientPhone => 'Recipient phone';

  @override
  String get destination => 'Destination';

  @override
  String get region => 'Region';

  @override
  String get eGArusha => 'e.g. Arusha';

  @override
  String get regionIsRequired => 'Region is required.';

  @override
  String get district => 'District';

  @override
  String get eGArushaCity => 'e.g. Arusha City';

  @override
  String get districtIsRequired => 'District is required.';

  @override
  String get busStopCollectionPoint => 'Bus stop / collection point';

  @override
  String get eGNairobiRoadStation => 'e.g. Nairobi Road Station';

  @override
  String get whereTheRecipientWillCollectThePackage =>
      'Where the recipient will collect the package.';

  @override
  String get busStopCollectionPointIsRequired =>
      'Bus stop / collection point is required.';

  @override
  String get computingCharges => 'Computing charges…';

  @override
  String get pickupBranch => 'Pickup branch';

  @override
  String busStop(Object stop) {
    return 'Bus stop: $stop';
  }

  @override
  String get charges => 'Charges';

  @override
  String get busCargoFareVariesByProviderAgreeTheAmount =>
      'Bus/cargo fare varies by provider. Agree the amount and pay the transport provider directly outside the app.';

  @override
  String get theRiderWillContactThisPersonAndDeliverTo =>
      'The rider will contact this person and deliver to this address.';

  @override
  String get deliveryAddress => 'Delivery address';

  @override
  String get theNearestOfficeIsClosedForDeliveryRequests =>
      'The nearest office is closed for delivery requests.';

  @override
  String get couldNotCheckOfficeHoursRetryToContinue =>
      'Could not check office hours. Retry to continue.';

  @override
  String get noActiveOfficeFoundNearThisPickupLocation =>
      'No active office found near this pickup location.';

  @override
  String get pickupYourLocation => 'Pickup (your location)';

  @override
  String get pickupOdsBranch => 'Pickup (ODS branch)';

  @override
  String get chooseTheServiceYouNeed => 'Choose the service you need.';

  @override
  String get receiveParcelsOrProductsSentToYouAtA =>
      'Receive parcels or products sent to you at a branch.';

  @override
  String get sendAPackageToARecipientAnywhereInTanzania =>
      'Send a package to a recipient anywhere in Tanzania.';

  @override
  String get sendGoodsToAnotherRegionViaBusOrCargo =>
      'Send goods to another region via bus or cargo carrier.';

  @override
  String get branchUpdated => 'Branch updated.';

  @override
  String get editBranch => 'Edit branch';

  @override
  String get code => 'Code';

  @override
  String get status => 'Status';

  @override
  String get inactive => 'Inactive';

  @override
  String get branchName => 'Branch name';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get locked => 'Locked';

  @override
  String get latitudeIsRequired => 'Latitude is required.';

  @override
  String get mustBeBetween90And90 => 'Must be between -90 and 90.';

  @override
  String get longitudeIsRequired => 'Longitude is required.';

  @override
  String get mustBeBetween180And180 => 'Must be between -180 and 180.';

  @override
  String get manager => 'Manager';

  @override
  String get deliveries => 'Deliveries';

  @override
  String get packages => 'Packages';

  @override
  String get settings => 'Settings';

  @override
  String get couldNotLoadDeliveries => 'Could not load deliveries.';

  @override
  String get deliveriesWillAppearHereAsTheyComeIn =>
      'Deliveries will appear here as they come in.';

  @override
  String get waitingPickup => 'Waiting pickup';

  @override
  String get inTransit => 'In transit';

  @override
  String get loadingBranchData => 'Loading branch data…';

  @override
  String get couldNotLoadYourBranchDashboard =>
      'Could not load your branch dashboard.';

  @override
  String get askTheOwnerToAssignYouToABranch =>
      'Ask the Owner to assign you to a branch.';

  @override
  String get waitingForPickup => 'Waiting for pickup';

  @override
  String get deliveriesToday => 'Deliveries today';

  @override
  String get deliveredToday => 'Delivered today';

  @override
  String get revenueToday => 'Revenue today';

  @override
  String get team => 'Team';

  @override
  String get receivers => 'Receivers';

  @override
  String get riders => 'Riders';

  @override
  String get totalActive => 'Total active';

  @override
  String get pendingManualPayments => 'Pending manual payments';

  @override
  String pendingCashPaymentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cash payments are waiting for your approval.',
      one: 'One cash payment is waiting for your approval.',
    );
    return '$_temp0';
  }

  @override
  String reviewPaymentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review $count payments',
      one: 'Review 1 payment',
    );
    return '$_temp0';
  }

  @override
  String get yourBranchIsCurrentlyInactiveContactTheOwnerTo =>
      'Your branch is currently inactive. Contact the Owner to reactivate.';

  @override
  String get loadingPackages => 'Loading packages…';

  @override
  String get couldNotLoadPackagesAtBranch =>
      'Could not load packages at branch.';

  @override
  String get noPackagesAtBranch => 'No packages at branch';

  @override
  String get paidDeliveriesWaitingForARiderWillAppearHere =>
      'Paid deliveries waiting for a rider will appear here.';

  @override
  String get noPackagesMatchThisFilter => 'No packages match this filter.';

  @override
  String get awaitingRiderAcceptance => 'Awaiting rider acceptance';

  @override
  String get readyForARider => 'Ready for a rider';

  @override
  String assignedToWaitingInTheRiderTasksTab(Object riderName) {
    return 'Assigned to $riderName · waiting in the rider Tasks tab';
  }

  @override
  String get noRiderAssignedYet => 'No rider assigned yet';

  @override
  String get changeRider => 'Change rider';

  @override
  String get assignRider => 'Assign rider';

  @override
  String get noActiveRidersAreAvailableAtThisBranch =>
      'No active riders are available at this branch.';

  @override
  String get changeAssignedRider => 'Change assigned rider';

  @override
  String get assignARider => 'Assign a rider';

  @override
  String get changeAssignment => 'Change assignment';

  @override
  String get assignPackage => 'Assign package';

  @override
  String get fresh => 'Fresh';

  @override
  String get aging => 'Aging';

  @override
  String get stale => 'Stale';

  @override
  String hAtBranch(Object hours) {
    return '${hours}h at branch';
  }

  @override
  String dAtBranch(Object days) {
    return '${days}d at branch';
  }

  @override
  String get loadingYourBranch => 'Loading your branch…';

  @override
  String get couldNotLoadYourBranch => 'Could not load your branch.';

  @override
  String get thisBranchIsCurrentlyInactiveContactTheOwnerTo =>
      'This branch is currently inactive. Contact the Owner to reactivate.';

  @override
  String get branchDetails => 'Branch details';

  @override
  String get gps => 'GPS';

  @override
  String get notAssigned => 'Not assigned';

  @override
  String get notSet => 'Not set';

  @override
  String configuredDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days configured',
      one: '1 day configured',
    );
    return '$_temp0';
  }

  @override
  String get yourProfile => 'Your profile';

  @override
  String get name => 'Name';

  @override
  String get assigned => 'Assigned';

  @override
  String get editBranchDetails => 'Edit branch details';

  @override
  String get loadingManagerSettings => 'Loading manager settings…';

  @override
  String get couldNotLoadManagerSettings => 'Could not load manager settings.';

  @override
  String get batchingWindow => 'Batching window';

  @override
  String get minutes => 'minutes';

  @override
  String get earlyClosure => 'Early closure';

  @override
  String get maximumBatchSize => 'Maximum batch size';

  @override
  String get pickupRadius => 'Pickup radius';

  @override
  String get km => 'km';

  @override
  String get locationFreshness => 'Location freshness';

  @override
  String get assignmentTimeout => 'Assignment timeout';

  @override
  String closingTimeMustBeLaterThanOpeningTime(Object weekday) {
    return '$weekday closing time must be later than opening time.';
  }

  @override
  String get officeHoursSaved => 'Office hours saved.';

  @override
  String mustBeBetweenAnd(Object field, Object minimum, Object maximum) {
    return '$field must be between $minimum and $maximum.';
  }

  @override
  String get batchingAndLocationSettingsSaved =>
      'Batching and location settings saved.';

  @override
  String get localRateMustBeBetween0And100000 =>
      'Local rate must be between 0 and 100,000 TZS.';

  @override
  String get localMinimumFeeMustBeBetween0And1 =>
      'Local minimum fee must be between 0 and 1,000,000 TZS.';

  @override
  String get localRoundingIncrementMustBeBetween1And10 =>
      'Local rounding increment must be between 1 and 10,000.';

  @override
  String get odsBaseFeeMustBeBetween0And1 =>
      'ODS base fee must be between 0 and 1,000,000 TZS.';

  @override
  String get regionalMinimumFeeMustBeBetween0And1 =>
      'Regional minimum fee must be between 0 and 1,000,000 TZS.';

  @override
  String get regionalRoundingIncrementMustBeBetween1And10 =>
      'Regional rounding increment must be between 1 and 10,000.';

  @override
  String get localAndRegionalDeliveryPricingSaved =>
      'Local and regional delivery pricing saved.';

  @override
  String get staff => 'Staff';

  @override
  String get addStaff => 'Add staff';

  @override
  String get branchProfile => 'Branch profile';

  @override
  String get manageBranchHoursDeliveryOperationsAndPricing =>
      'Manage branch hours, delivery operations, and pricing.';

  @override
  String get officeActiveDaysAndHours => 'Office active days and hours';

  @override
  String get timesUseTanzaniaLocalTimeDistributorRequestsAreAccepted =>
      'Times use Tanzania local time. Distributor requests are accepted only during these hours.';

  @override
  String get timesUseTanzaniaLocalTimeRequestsRemainUnrestrictedUntil =>
      'Times use Tanzania local time. Requests remain unrestricted until you save an office schedule.';

  @override
  String get saveOfficeHours => 'Save office hours';

  @override
  String opens(Object time) {
    return 'Opens $time';
  }

  @override
  String get to => 'to';

  @override
  String closes(Object time) {
    return 'Closes $time';
  }

  @override
  String get sharedBatchingConfigurationForAllBranches =>
      'Shared batching configuration for all branches.';

  @override
  String get batchingEnabled => 'Batching enabled';

  @override
  String get saveBatching => 'Save batching';

  @override
  String get sharedRiderMatchingAndLocationFreshnessSettings =>
      'Shared rider-matching and location-freshness settings.';

  @override
  String get saveLocation => 'Save location';

  @override
  String get deliveryPricing => 'Delivery pricing';

  @override
  String get sharedRatesForAllNewLocalAndRegionalDeliveries =>
      'Shared rates for all new local and regional deliveries.';

  @override
  String get localDelivery => 'Local delivery';

  @override
  String get ratePerKm => 'Rate per km';

  @override
  String get minimumFee => 'Minimum fee';

  @override
  String get roundingIncrement => 'Rounding increment';

  @override
  String get regionalDelivery => 'Regional delivery';

  @override
  String get odsFeeBase => 'ODS fee base';

  @override
  String get saveDeliveryPricing => 'Save delivery pricing';

  @override
  String get nameEmailOrPhone => 'Name, email, or phone';

  @override
  String get loadingStaff => 'Loading staff…';

  @override
  String get couldNotLoadStaff => 'Could not load staff.';

  @override
  String get noStaffFound => 'No staff found';

  @override
  String get addYourFirstRiderToGetStarted =>
      'Add your first Rider to get started.';

  @override
  String get addFirstStaff => 'Add first staff';

  @override
  String get receiver => 'Receiver';

  @override
  String get manualPaymentApprovals => 'Manual Payment Approvals';

  @override
  String get approvals => 'Approvals';

  @override
  String get loadingPendingPayments => 'Loading pending payments…';

  @override
  String get couldNotLoadPendingPayments => 'Could not load pending payments.';

  @override
  String get noPendingApprovals => 'No pending approvals';

  @override
  String get manualPaymentsWaitingForApprovalWillAppearHere =>
      'Manual payments waiting for approval will appear here.';

  @override
  String get reject => 'Reject';

  @override
  String get approve => 'Approve';

  @override
  String get couldNotLoadOrderDetails => 'Could not load order details.';

  @override
  String get approvePayment => 'Approve payment?';

  @override
  String get thisDelivery => 'this delivery';

  @override
  String confirmThatYouHaveReceivedInFor(
      Object amount, Object method, Object delivery) {
    return 'Confirm that you have received $amount in $method for $delivery.';
  }

  @override
  String get paymentApproved => 'Payment approved.';

  @override
  String get paymentRejected => 'Payment rejected.';

  @override
  String get rejectPayment => 'Reject payment';

  @override
  String get reason => 'Reason';

  @override
  String get eGCashNotReceivedAtBranch => 'e.g. cash not received at branch';

  @override
  String get atLeast5CharactersRequired => 'At least 5 characters required.';

  @override
  String get staffMember => 'Staff member';

  @override
  String get edit => 'Edit';

  @override
  String get couldNotLoadStaffMember => 'Could not load staff member.';

  @override
  String get role => 'Role';

  @override
  String get enabled => 'Enabled';

  @override
  String get notEnabled => 'Not enabled';

  @override
  String get riderDetails => 'Rider details';

  @override
  String get nida => 'NIDA';

  @override
  String get sex => 'Sex';

  @override
  String get dateOfBirth => 'Date of birth';

  @override
  String get vehicle => 'Vehicle';

  @override
  String get color => 'Color';

  @override
  String get ownership => 'Ownership';

  @override
  String get plate => 'Plate';

  @override
  String get suspendAccount => 'Suspend account';

  @override
  String get reactivateAccount => 'Reactivate account';

  @override
  String get resetPassword => 'Reset password';

  @override
  String get suspend => 'Suspend';

  @override
  String get reactivate => 'Reactivate';

  @override
  String get theirActiveSessionsWillBeRevokedImmediatelyTheyWill =>
      'Their active sessions will be revoked immediately. They will need to be reactivated to sign in.';

  @override
  String get theyWillBeAbleToSignInAgain =>
      'They will be able to sign in again.';

  @override
  String get passwordResetShareItSecurely =>
      'Password reset. Share it securely.';

  @override
  String get passwordMustBeAtLeast8Characters =>
      'Password must be at least 8 characters.';

  @override
  String get reset => 'Reset';

  @override
  String get editStaff => 'Edit staff';

  @override
  String addingTo(Object branch, Object code) {
    return 'Adding to: $branch ($code)';
  }

  @override
  String get riderAccount => 'Rider account';

  @override
  String get managersCanCreateRiderAccountsOnly =>
      'Managers can create Rider accounts only.';

  @override
  String get emailCannotBeChanged => 'Email cannot be changed';

  @override
  String get dispatcherEnabled => 'Dispatcher enabled';

  @override
  String get allowsThisReceiverToDispatchRegionalDeliveries =>
      'Allows this receiver to dispatch regional deliveries.';

  @override
  String get nidaNumber => 'NIDA number';

  @override
  String get label20Digits => '20 digits';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';

  @override
  String get yyyyMmDd => 'YYYY-MM-DD';

  @override
  String get vehicleType => 'Vehicle type';

  @override
  String get motorcycleCarBicycle => 'Motorcycle, Car, Bicycle…';

  @override
  String get vehicleColor => 'Vehicle color';

  @override
  String get red => 'Red';

  @override
  String get vehicleOwnership => 'Vehicle ownership';

  @override
  String get owned => 'Owned';

  @override
  String get rented => 'Rented';

  @override
  String get company => 'Company';

  @override
  String get plateNumber => 'Plate number';

  @override
  String get t123abc => 'T123ABC';

  @override
  String get createStaffMember => 'Create staff member';

  @override
  String get dateOfBirthIsRequired => 'Date of birth is required.';

  @override
  String get useTheFormatYyyyMmDd => 'Use the format YYYY-MM-DD.';

  @override
  String get enterAValidDate => 'Enter a valid date.';

  @override
  String get mustBeInThePast => 'Must be in the past.';

  @override
  String get couldNotLoadBranch => 'Could not load branch.';

  @override
  String get labelSet => 'Set';

  @override
  String get branchManager => 'Branch manager';

  @override
  String get noManagerAssigned => 'No manager assigned';

  @override
  String get assign => 'Assign';

  @override
  String get change => 'Change';

  @override
  String get assignmentHistory => 'Assignment history';

  @override
  String get present => 'Present';

  @override
  String get deactivateBranch => 'Deactivate branch';

  @override
  String get reactivateBranch => 'Reactivate branch';

  @override
  String get deactivateBranchLabel => 'Deactivate branch?';

  @override
  String get reactivateBranchLabel => 'Reactivate branch?';

  @override
  String get deactivatedBranchesStopAppearingInPickupSelectionExistingDeliveries =>
      'Deactivated branches stop appearing in pickup selection. Existing deliveries are unaffected. You can reactivate at any time.';

  @override
  String get reactivatedBranchesAppearInPickupSelectionAgain =>
      'Reactivated branches appear in pickup selection again.';

  @override
  String get deactivate => 'Deactivate';

  @override
  String get newBranch => 'New branch';

  @override
  String get eGDarEsSalaamCentral => 'e.g. Dar es Salaam Central';

  @override
  String get eGDsm01 => 'e.g. DSM-01';

  @override
  String get createBranch => 'Create branch';

  @override
  String get codeIsRequired => 'Code is required.';

  @override
  String get codeMustBeAtLeast2Characters =>
      'Code must be at least 2 characters.';

  @override
  String get codeMayOnlyContainLettersNumbersAndHyphens =>
      'Code may only contain letters, numbers, and hyphens.';

  @override
  String get couldNotLoadBranchesPleaseTryAgain =>
      'Could not load branches. Please try again.';

  @override
  String get noBranchesYet => 'No branches yet';

  @override
  String get addYourFirstBranchToStartReceivingDeliveries =>
      'Add your first branch to start receiving deliveries.';

  @override
  String get addFirstBranch => 'Add first branch';

  @override
  String get owner => 'Owner';

  @override
  String get branches => 'Branches';

  @override
  String get users => 'Users';

  @override
  String get finance => 'Finance';

  @override
  String get addUser => 'Add user';

  @override
  String get earnings => 'Earnings';

  @override
  String get loadingEarnings => 'Loading earnings…';

  @override
  String get couldNotLoadEarnings => 'Could not load earnings.';

  @override
  String get noEarnings => 'No earnings';

  @override
  String get compensationAwardsWillAppearHere =>
      'Compensation awards will appear here.';

  @override
  String get allTypes => 'All types';

  @override
  String get baseline => 'Baseline';

  @override
  String get bonus => 'Bonus';

  @override
  String get dispFlat => 'Disp. flat';

  @override
  String get disp => 'Disp. %';

  @override
  String get adjust => 'Adjust.';

  @override
  String get loadingFinanceSummary => 'Loading finance summary…';

  @override
  String get couldNotLoadFinanceSummary => 'Could not load finance summary.';

  @override
  String get revenue => 'Revenue';

  @override
  String get today => 'Today';

  @override
  String get thisWeek => 'This week';

  @override
  String get thisMonth => 'This month';

  @override
  String get allTime => 'All time';

  @override
  String get outstandingPayables => 'Outstanding payables';

  @override
  String get totalOwed => 'Total owed';

  @override
  String get riderEarnings => 'Rider earnings';

  @override
  String get dispatcherEarnings => 'Dispatcher earnings';

  @override
  String get transportFareOwed => 'Transport fare owed';

  @override
  String get payouts => 'Payouts';

  @override
  String get costs => 'Costs';

  @override
  String get transportPaid => 'Transport paid';

  @override
  String get expensesMonth => 'Expenses (month)';

  @override
  String get expensesTotal => 'Expenses (total)';

  @override
  String get reconciliation => 'Reconciliation';

  @override
  String get payoutsLabel => '− Payouts';

  @override
  String get transportPaidLabel => '− Transport paid';

  @override
  String get expenses => '− Expenses';

  @override
  String get operatingSurplus => 'Operating surplus';

  @override
  String get recentPayouts => 'Recent payouts';

  @override
  String get noPayoutsRecordedYet => 'No payouts recorded yet.';

  @override
  String get loadingDashboard => 'Loading dashboard…';

  @override
  String get couldNotLoadDashboardPleaseTryAgain =>
      'Could not load dashboard. Please try again.';

  @override
  String welcome(Object name) {
    return 'Welcome$name';
  }

  @override
  String get pendingApprovals => 'Pending approvals';

  @override
  String get activeBranches => 'Active branches';

  @override
  String get financialSnapshot => 'Financial snapshot';

  @override
  String get deliveryOperations => 'Delivery operations';

  @override
  String get revenueThisWeek => 'Revenue this week';

  @override
  String get revenueThisMonth => 'Revenue this month';

  @override
  String get pendingPayables => 'Pending payables';

  @override
  String get managers => 'Managers';

  @override
  String get deliveryAgents => 'Delivery agents';

  @override
  String get distributors => 'Distributors';

  @override
  String get totalActiveUsers => 'Total active users';

  @override
  String get activeDeliveries => 'Active deliveries';

  @override
  String openDisputes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open disputes need attention',
      one: '1 open dispute needs attention',
    );
    return '$_temp0';
  }

  @override
  String get loadingPayments => 'Loading payments…';

  @override
  String get couldNotLoadPayments => 'Could not load payments.';

  @override
  String get noPayments => 'No payments';

  @override
  String get paymentRecordsWillAppearHere =>
      'Payment records will appear here.';

  @override
  String get paymentDetail => 'Payment Detail';

  @override
  String get loading => 'Loading…';

  @override
  String get couldNotLoadPayment => 'Could not load payment.';

  @override
  String get amount => 'Amount';

  @override
  String get stage => 'Stage';

  @override
  String get providerRef => 'Provider ref';

  @override
  String get failure => 'Failure';

  @override
  String get initiatedBy => 'Initiated by';

  @override
  String get created => 'Created';

  @override
  String get paidAt => 'Paid at';

  @override
  String get failedAt => 'Failed at';

  @override
  String get delivery => 'Delivery';

  @override
  String get tracking => 'Tracking';

  @override
  String get service => 'Service';

  @override
  String transactions(Object count) {
    return 'Transactions ($count)';
  }

  @override
  String webhooks(Object count) {
    return 'Webhooks ($count)';
  }

  @override
  String clickpesaApiCalls(Object count) {
    return 'ClickPesa API Calls ($count)';
  }

  @override
  String get loadingPayouts => 'Loading payouts…';

  @override
  String get couldNotLoadPayouts => 'Could not load payouts.';

  @override
  String get noPayouts => 'No payouts';

  @override
  String get payoutBatchesWillAppearHere => 'Payout batches will appear here.';

  @override
  String payout(Object id) {
    return 'Payout #$id';
  }

  @override
  String get myProfile => 'My profile';

  @override
  String get yourProfileInformationIsUnavailable =>
      'Your profile information is unavailable.';

  @override
  String get emailStatus => 'Email status';

  @override
  String get notVerified => 'Not verified';

  @override
  String get verified => 'Verified';

  @override
  String get accountId => 'Account ID';

  @override
  String get notAvailable => 'Not available';

  @override
  String get lastRun => 'Last run';

  @override
  String get couldNotLoadLastRun => 'Could not load last run.';

  @override
  String get noReconciliationHasRunYet => 'No reconciliation has run yet.';

  @override
  String ran(Object time) {
    return 'Ran $time';
  }

  @override
  String get runReconciliation => 'Run reconciliation';

  @override
  String get lookBack => 'Look back';

  @override
  String get last24Hours => 'Last 24 hours';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String get dryRun => 'Dry run';

  @override
  String get reportOnlyDoNotApplyChanges =>
      'Report only — do not apply changes.';

  @override
  String get runDryRun => 'Run (dry run)';

  @override
  String get dryRunResult => 'Dry run result';

  @override
  String get result => 'Result';

  @override
  String get localScanned => 'Local scanned';

  @override
  String get providerFetched => 'Provider fetched';

  @override
  String get reconciled => 'Reconciled';

  @override
  String get driftNeedsAttention => 'Drift (needs attention)';

  @override
  String get orphans => 'Orphans';

  @override
  String get unchanged => 'Unchanged';

  @override
  String get settingsSaved => 'Settings saved.';

  @override
  String get loadingSettings => 'Loading settings…';

  @override
  String get couldNotLoadSettings => 'Could not load settings.';

  @override
  String unsavedChanges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unsaved changes',
      one: '1 unsaved change',
    );
    return '$_temp0';
  }

  @override
  String get discard => 'Discard';

  @override
  String get save => 'Save';

  @override
  String get viewYourAccountEditDetailsOrChangePassword =>
      'View your account, edit details or change password';

  @override
  String get pricingConfiguration => 'Pricing configuration';

  @override
  String get tapToEdit => 'Tap to edit';

  @override
  String tzsKmRider(Object rate, Object baseline, Object bonus) {
    return 'TZS $rate/km · Rider $baseline%+$bonus%';
  }

  @override
  String get loadingUsers => 'Loading users…';

  @override
  String get couldNotLoadUsers => 'Could not load users.';

  @override
  String get noUsersFound => 'No users found';

  @override
  String get addYourFirstTeamMemberToGetStarted =>
      'Add your first team member to get started.';

  @override
  String get addFirstUser => 'Add first user';

  @override
  String get pricingConfigurationSaved => 'Pricing configuration saved.';

  @override
  String get couldNotLoadPricingConfig => 'Could not load pricing config.';

  @override
  String get sameDayDeliveriesWithinTheBranchSServiceArea =>
      'Same-day deliveries within the branch\'s service area.';

  @override
  String get roundUpToTheNextIncrement => 'Round up to the next increment';

  @override
  String get setTheOdsRegionalFeeBusCargoFareIs =>
      'Set the ODS regional fee. Bus/cargo fare is paid separately to the transport provider outside the app.';

  @override
  String get compensation => 'Compensation';

  @override
  String get riderEarningPercentagesAndDispatcherPayModel =>
      'Rider earning percentages and dispatcher pay model.';

  @override
  String get additionalOrderBonusOnTopOfBaseline =>
      'Additional-order bonus on top of baseline';

  @override
  String get dispatcherFeePerPackage => 'Dispatcher fee per package';

  @override
  String get shiftAllowance => 'Shift allowance';

  @override
  String get dispatcherPercent => 'Dispatcher percent';

  @override
  String get enterAValidNumber => 'Enter a valid number.';

  @override
  String get mustBeNonNegative => 'Must be non-negative.';

  @override
  String mustBeAtMost(Object maximum) {
    return 'Must be at most $maximum.';
  }

  @override
  String get dispatcherCompensationModel => 'Dispatcher compensation model';

  @override
  String get fixedAmountPerPackage => 'Fixed amount per package';

  @override
  String get percentageOfFee => 'Percentage of fee';

  @override
  String get couldNotLoadUser => 'Could not load user.';

  @override
  String get approveAccount => 'Approve account';

  @override
  String get accountApproved => 'Account approved.';

  @override
  String get changeStatusTo => 'Change status to';

  @override
  String get pleaseSelectABranch => 'Please select a branch.';

  @override
  String get couldNotLoadBranches => 'Could not load branches.';

  @override
  String get branchIsRequired => 'Branch is required.';

  @override
  String get createUser => 'Create user';

  @override
  String get maximumDistanceToConsiderARiderForPickup =>
      'Maximum distance to consider a rider for pickup';

  @override
  String get howOldARiderLocationCanBeBeforeIt =>
      'How old a rider location can be before it counts as stale';

  @override
  String get howLongARiderHasToAcceptAnAssignment =>
      'How long a rider has to accept an assignment';

  @override
  String get allowTheSystemToGroupEligibleDeliveriesIntoBatches =>
      'Allow the system to group eligible deliveries into batches';

  @override
  String get windowForGroupingRegionalDeliveries =>
      'Window for grouping regional deliveries';

  @override
  String get closeABatchEarlyIfNoNewOrdersArrive =>
      'Close a batch early if no new orders arrive';

  @override
  String get maxBatchSize => 'Max batch size';

  @override
  String get maximumNumberOfDeliveriesPerBatch =>
      'Maximum number of deliveries per batch';

  @override
  String get payoutSchedule => 'Payout schedule';

  @override
  String get payoutDay => 'Payout day';

  @override
  String get expenseCategories => 'Expense categories';

  @override
  String get paymentMethods => 'Payment methods';

  @override
  String get refundWindow => 'Refund window';

  @override
  String get hoursLabel => 'hours';

  @override
  String get timeDuringWhichAPaymentCanBeRefunded =>
      'Time during which a payment can be refunded';

  @override
  String get maxManualRefund => 'Max manual refund';

  @override
  String get largestManualRefundAManagerCanApprove =>
      'Largest manual refund a Manager can approve';

  @override
  String get requireCodeAtPickup => 'Require code at pickup';

  @override
  String get distributorCodeMustBeEnteredAtPickup =>
      'DISTRIBUTOR_CODE must be entered at pickup';

  @override
  String get requireCodeAtDelivery => 'Require code at delivery';

  @override
  String get recipientCodeMustBeEnteredAtDelivery =>
      'RECIPIENT_CODE must be entered at delivery';

  @override
  String get maxCodeAttempts => 'Max code attempts';

  @override
  String get wrongCodeAttemptsBeforeCodeExpires =>
      'Wrong-code attempts before code expires';

  @override
  String get codeValidity => 'Code validity';

  @override
  String get howLongAVerificationCodeRemainsValid =>
      'How long a verification code remains valid';

  @override
  String get smsNotifications => 'SMS notifications';

  @override
  String get sendSmsViaBeemAfrica => 'Send SMS via Beem Africa';

  @override
  String get pushNotifications => 'Push notifications';

  @override
  String get sendPushViaFcm => 'Send push via FCM';

  @override
  String get emailNotifications => 'Email notifications';

  @override
  String get sendEmailNotifications => 'Send email notifications';

  @override
  String get minimumAppVersion => 'Minimum app version';

  @override
  String get clientsOlderThanThisMustUpgradeEG0 =>
      'Clients older than this must upgrade (e.g. 0.1.0)';

  @override
  String get playStoreUpdateLink => 'Play Store update link';

  @override
  String get googlePlayUrlOpenedByTheRequiredUpdateScreen =>
      'Google Play URL opened by the required-update screen';

  @override
  String get maintenanceMode => 'Maintenance mode';

  @override
  String get onlyTheOwnerCanSignInWhileMaintenanceIs =>
      'Only the owner can sign in while maintenance is enabled';

  @override
  String get appName => 'App name';

  @override
  String get displayedThroughoutTheApp => 'Displayed throughout the app';

  @override
  String get security => 'Security';

  @override
  String get notifications => 'Notifications';

  @override
  String get app => 'App';

  @override
  String get assignBranchManager => 'Assign branch manager';

  @override
  String get onlyActiveManagersNotCurrentlyAssignedAreShown =>
      'Only active Managers not currently assigned are shown.';

  @override
  String get couldNotLoadManagers => 'Could not load managers.';

  @override
  String get noAvailableManagers => 'No available managers';

  @override
  String get createAManagerFromTheUsersTabToAssign =>
      'Create a Manager from the Users tab to assign.';

  @override
  String get ledger => 'Ledger';

  @override
  String get allPaymentAttempts => 'All payment attempts';

  @override
  String get riderDispatcherCompensation => 'Rider & dispatcher compensation';

  @override
  String get payoutBatches => 'Payout batches';

  @override
  String get paymentsOutToRiders => 'Payments out to riders';

  @override
  String get manualApprovals => 'Manual approvals';

  @override
  String get cashOffAppPayments => 'Cash / off-app payments';

  @override
  String get paymentReconciliation => 'Payment reconciliation';

  @override
  String get reconcileLocalVsClickpesa => 'Reconcile local vs ClickPesa';

  @override
  String get neverRun => 'Never run';

  @override
  String get justNow => 'just now';

  @override
  String mAgo(Object minutes) {
    return '${minutes}m ago';
  }

  @override
  String hAgo(Object hours) {
    return '${hours}h ago';
  }

  @override
  String dAgo(Object days) {
    return '${days}d ago';
  }

  @override
  String get loadingHistory => 'Loading history…';

  @override
  String get couldNotLoadHistory => 'Could not load history.';

  @override
  String get released => 'Released';

  @override
  String get updated => 'Updated';

  @override
  String get noHandoversYet => 'No handovers yet';

  @override
  String get packagesYouReleaseAndRegionalDeliveriesYouDispatchWill =>
      'Packages you release and regional deliveries you dispatch will appear here.';

  @override
  String get noHandoversMatchYourFilter => 'No handovers match your filter';

  @override
  String get clearFilter => 'Clear filter';

  @override
  String get couldNotLoadPackages => 'Could not load packages.';

  @override
  String get packageCannotBeReleased => 'Package cannot be released.';

  @override
  String get theAssignedRider => 'the assigned rider';

  @override
  String get packageReleased => 'Package released.';

  @override
  String get releasePackage => 'Release package?';

  @override
  String releaseThisPackageTo(Object riderName) {
    return 'Release this package to $riderName?';
  }

  @override
  String get release => 'Release';

  @override
  String get cannotRelease => 'Cannot release';

  @override
  String get ok => 'OK';

  @override
  String get batched => 'Batched';

  @override
  String get accepted => 'Accepted';

  @override
  String get awaitingRiderAssignment => 'Awaiting rider assignment.';

  @override
  String get batchedAwaitingRiderAssignment =>
      'Batched — awaiting rider assignment.';

  @override
  String get riderNotifiedAwaitingAcceptance =>
      'Rider notified, awaiting acceptance.';

  @override
  String get pleaseWait => 'Please wait…';

  @override
  String get releaseToRider => 'Release to rider';

  @override
  String get noPackagesAtYourBranch => 'No packages at your branch';

  @override
  String get packagesWillAppearHereWhenTheyArriveAtYour =>
      'Packages will appear here when they arrive at your branch.';

  @override
  String get noPackagesMatchYourFilter => 'No packages match your filter';

  @override
  String get loadingRegionalDeliveries => 'Loading regional deliveries…';

  @override
  String get couldNotLoadRegionalDeliveries =>
      'Could not load regional deliveries.';

  @override
  String get dispatcherAssignedReadyToDispatch =>
      'Dispatcher assigned. Ready to dispatch.';

  @override
  String dispatchedVia(Object provider) {
    return 'Dispatched via $provider.';
  }

  @override
  String dispatchedViaTicket(Object provider, Object ticket) {
    return 'Dispatched via $provider. Ticket $ticket.';
  }

  @override
  String get theDestination => 'the destination';

  @override
  String get confirmArrivalLabel => 'Confirm arrival?';

  @override
  String get confirm => 'Confirm';

  @override
  String get arrivalConfirmedDeliveryComplete =>
      'Arrival confirmed. Delivery complete.';

  @override
  String get dispatchViaProvider => 'Dispatch via provider';

  @override
  String get assignToMe => 'Assign to me';

  @override
  String get confirmArrival => 'Confirm arrival';

  @override
  String estTransportFare(Object currency, Object amount) {
    return 'Est. transport fare: $currency $amount';
  }

  @override
  String get viewFullDetails => 'View full details';

  @override
  String get regionalDestination => 'Regional destination';

  @override
  String transportFareLabel(Object fare) {
    return 'Transport fare: $fare';
  }

  @override
  String dispatchLabel(Object trackingId) {
    return 'Dispatch $trackingId';
  }

  @override
  String get providerName => 'Provider name';

  @override
  String get eGKilimanjaroExpress => 'e.g. Kilimanjaro Express';

  @override
  String get labelRequired => 'Required';

  @override
  String get providerType => 'Provider type';

  @override
  String get ticketNumberOptional => 'Ticket number (optional)';

  @override
  String get eGTkt1234 => 'e.g. TKT-1234';

  @override
  String get routeFrom => 'Route from';

  @override
  String get routeTo => 'Route to';

  @override
  String get transportFareOptional => 'Transport fare (optional)';

  @override
  String get leaveBlankToUseEstimate => 'Leave blank to use estimate';

  @override
  String get enterAValidNumberLabel => 'Enter a valid number';

  @override
  String get dispatch => 'Dispatch';

  @override
  String get dispatcherAccessRequired => 'Dispatcher access required';

  @override
  String get askYourBranchManagerToEnableRegionalDispatcherPrivileges =>
      'Ask your branch manager to enable Regional Dispatcher privileges on your account to manage regional dispatch.';

  @override
  String get noRegionalDeliveries => 'No regional deliveries';

  @override
  String get regionalDeliveriesReadyForDispatchWillAppearHere =>
      'Regional deliveries ready for dispatch will appear here.';

  @override
  String get noDeliveriesMatchYourFilter => 'No deliveries match your filter';

  @override
  String get regionalDeliveryDetails => 'Regional delivery details';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get recipientDestination => 'Recipient & destination';

  @override
  String get additionalAddress => 'Additional address';

  @override
  String get orderRequest => 'Order & request';

  @override
  String get odsOrderId => 'ODS order ID';

  @override
  String get deliveryRecord => 'Delivery record';

  @override
  String get branchAddress => 'Branch address';

  @override
  String get requestCreated => 'Request created';

  @override
  String get estimatedBusCargoFare => 'Estimated bus/cargo fare';

  @override
  String get totalRecorded => 'Total recorded';

  @override
  String get distributorNotes => 'Distributor notes';

  @override
  String get orderIdentifiersItems => 'Order identifiers & items';

  @override
  String get noOrderIdentifiersOrItemsRecorded =>
      'No order identifiers or items recorded.';

  @override
  String itemLabel(Object index) {
    return 'Item $index';
  }

  @override
  String itemCode(Object index) {
    return 'Item $index code';
  }

  @override
  String itemNotes(Object index) {
    return 'Item $index notes';
  }

  @override
  String get providerDispatch => 'Provider dispatch';

  @override
  String get providerAndTicketDetailsWillAppearHereAfterDispatch =>
      'Provider and ticket details will appear here after dispatch.';

  @override
  String get provider => 'Provider';

  @override
  String get ticketNumber => 'Ticket number';

  @override
  String get notEntered => 'Not entered';

  @override
  String get recordedBy => 'Recorded by';

  @override
  String get dispatchTime => 'Dispatch time';

  @override
  String get providerConfirmation => 'Provider confirmation';

  @override
  String get notConfirmed => 'Not confirmed';

  @override
  String get ticketImage => 'Ticket image';

  @override
  String get attached => 'Attached';

  @override
  String get notAttached => 'Not attached';

  @override
  String get dispatchNotes => 'Dispatch notes';

  @override
  String get notRecorded => 'Not recorded';

  @override
  String at(Object date, Object time) {
    return '$date at $time';
  }

  @override
  String get noInformationRecorded => 'No information recorded.';

  @override
  String couldNotLoadRiderDeliveriesForHome(Object errorMessage) {
    return 'Could not load rider deliveries for home: $errorMessage';
  }

  @override
  String get loadingActiveDeliveries => 'Loading active deliveries…';

  @override
  String get couldNotLoadActiveDeliveries =>
      'Could not load active deliveries.';

  @override
  String get pickupPackageLabel => 'Pickup package?';

  @override
  String confirmYouHaveCollectedFromTheBranchOnlyTap(Object trackingId) {
    return 'Confirm you have collected $trackingId from the branch. Only tap Pickup once the package is physically in your hands.';
  }

  @override
  String get packagePickedUpConfirmDeliveryWhenYouHandIt =>
      'Package picked up. Confirm delivery when you hand it over.';

  @override
  String get confirmDeliveryLabel => 'Confirm delivery?';

  @override
  String confirmThatHasBeenHandedOverToTheRecipient(Object trackingId) {
    return 'Confirm that $trackingId has been handed over to the recipient. This completes the delivery.';
  }

  @override
  String get deliveryCompletedNiceWork => 'Delivery completed. Nice work!';

  @override
  String get dropAt => 'Drop at';

  @override
  String get pickupPackage => 'Pickup package';

  @override
  String get confirmDelivery => 'Confirm delivery';

  @override
  String get noActiveDeliveries => 'No active deliveries';

  @override
  String get acceptATaskFromTheTasksTabToSee =>
      'Accept a task from the Tasks tab to see it here.';

  @override
  String get deliveryAgent => 'Delivery Agent';

  @override
  String get tasks => 'Tasks';

  @override
  String get yourTasks => 'Your tasks';

  @override
  String get totalDelivered => 'Total delivered';

  @override
  String get viewActiveDelivery => 'View active delivery';

  @override
  String get noTasksYet => 'No tasks yet';

  @override
  String get newTasksWillAppearHereWhenADeliveryIs =>
      'New tasks will appear here when a delivery is assigned to you.';

  @override
  String get personalDetails => 'Personal details';

  @override
  String get type => 'Type';

  @override
  String get loadingYourTasks => 'Loading your tasks…';

  @override
  String get couldNotLoadYourTasks => 'Could not load your tasks.';

  @override
  String get serviceLabel => 'Service:';

  @override
  String get noTasksMatchYourFilter => 'No tasks match your filter';

  @override
  String get tryADifferentStatusOrServiceType =>
      'Try a different status or service type.';

  @override
  String get acceptThisTask => 'Accept this task?';

  @override
  String youAreAcceptingToDeliverBeReadyToPick(Object trackingId) {
    return 'You are accepting to deliver $trackingId. Be ready to pick it up from the branch.';
  }

  @override
  String get taskAcceptedOpenTheActiveTabToPickIt =>
      'Task accepted. Open the Active tab to pick it up.';

  @override
  String get accepting => 'Accepting…';

  @override
  String get acceptTask => 'Accept task';

  @override
  String deliveryLabel(Object service) {
    return '$service delivery';
  }

  @override
  String get navigateToPickup => 'Navigate to pickup';

  @override
  String get pickupLocationNotRecorded => 'Pickup location not recorded';

  @override
  String get dropOff => 'Drop-off';

  @override
  String get navigateToDropOff => 'Navigate to drop-off';

  @override
  String get destinationNotRecorded => 'Destination not recorded';

  @override
  String get notes => 'Notes';

  @override
  String get pinnedLocation => 'Pinned location';

  @override
  String get call => 'Call';

  @override
  String get couldNotOpenGoogleMaps => 'Could not open Google Maps.';

  @override
  String get couldNotOpenTheDialer => 'Could not open the dialer.';

  @override
  String packageLabel(Object quantity) {
    return 'Package ($quantity)';
  }

  @override
  String atBranchLabel(Object duration) {
    return '$duration at branch';
  }

  @override
  String get thePlayStoreLinkIsUnavailableContactTheAdministrator =>
      'The Play Store link is unavailable. Contact the administrator.';

  @override
  String get updateRequired => 'Update required';

  @override
  String installVersionOrLaterToContinueUsingOds(Object versionNumber) {
    return 'Install version $versionNumber or later to continue using ODS.';
  }

  @override
  String get updateOnGooglePlay => 'Update on Google Play';

  @override
  String get ownerSignIn => 'Owner sign in';

  @override
  String get passwordChangedSuccessfully => 'Password changed successfully.';

  @override
  String get currentPassword => 'Current password';

  @override
  String get handoverVerification => 'Handover verification';

  @override
  String get codesAreStoredSecurelySoTheyRemainAvailableAfter =>
      'Codes are stored securely so they remain available after you refresh this delivery. Share the distributor code at pickup and the recipient code before delivery.';

  @override
  String get previousCodesAreNoLongerRecoverableGenerateANew =>
      'Previous codes are no longer recoverable. Generate a new pair to make them available here.';

  @override
  String get retrySavedCodeCheck => 'Retry saved-code check';

  @override
  String get checkingSavedCodes => 'Checking saved codes';

  @override
  String get viewGeneratedCodes => 'View generated codes';

  @override
  String get generateReplacementCodes => 'Generate replacement codes';

  @override
  String get generateVerificationCodes => 'Generate verification codes';

  @override
  String get managerVerification => 'Manager verification';

  @override
  String get retryManagerCodeCheck => 'Retry manager-code check';

  @override
  String get theSavedManagerCodeCannotBeRetrievedAskThe =>
      'The saved Manager code cannot be retrieved. Ask the distributor for a replacement Manager code.';

  @override
  String get noManagerCodeHasBeenGeneratedForThisDelivery =>
      'No Manager code has been generated for this delivery.';

  @override
  String get managerCode => 'Manager code';

  @override
  String get copyManagerCode => 'Copy manager code';

  @override
  String get managerCodeCopied => 'Manager code copied.';

  @override
  String get manualPaymentPendingApproval => 'Manual payment pending approval';

  @override
  String get progress => 'Progress';

  @override
  String get route => 'Route';

  @override
  String get pickupCoordinates => 'Pickup coordinates';

  @override
  String get destinationCoordinates => 'Destination coordinates';

  @override
  String branchLabel(Object id) {
    return 'Branch #$id';
  }

  @override
  String get callDistributor => 'Call distributor';

  @override
  String get callPickupContact => 'Call pickup contact';

  @override
  String get callRecipient => 'Call recipient';

  @override
  String get couldNotOpenThePhoneDialer => 'Could not open the phone dialer.';

  @override
  String get personalPickup => 'Personal pickup';

  @override
  String get recordId => 'Record ID';

  @override
  String get orderIdLabel => 'Order ID';

  @override
  String get currentStatus => 'Current status';

  @override
  String get lastUpdated => 'Last updated';

  @override
  String get archived => 'Archived';

  @override
  String get paymentReview => 'Payment review';

  @override
  String get pricingCalculation => 'Pricing calculation';

  @override
  String get distance => 'Distance';

  @override
  String get ratePerKilometre => 'Rate per kilometre';

  @override
  String get calculatedFee => 'Calculated fee';

  @override
  String get assignedRider => 'Assigned rider';

  @override
  String get assignedAt => 'Assigned at';

  @override
  String get assignmentExpires => 'Assignment expires';

  @override
  String get acceptedAt => 'Accepted at';

  @override
  String get pickedUpAt => 'Picked up at';

  @override
  String get deliveredAt => 'Delivered at';

  @override
  String get dispatcherId => 'Dispatcher ID';

  @override
  String get dispatchedAt => 'Dispatched at';

  @override
  String get batchId => 'Batch ID';

  @override
  String get batchWindowStarts => 'Batch window starts';

  @override
  String get batchWindowEnds => 'Batch window ends';

  @override
  String get assignmentGroup => 'Assignment group';

  @override
  String get timeAtBranch => 'Time at branch';

  @override
  String get cancelledAt => 'Cancelled at';

  @override
  String get cancelledByUserId => 'Cancelled by user ID';

  @override
  String get cancellationReason => 'Cancellation reason';

  @override
  String get assignmentActivity => 'Assignment & activity';

  @override
  String get ticketRecordId => 'Ticket record ID';

  @override
  String managerLabel(Object id) {
    return 'Manager #$id';
  }

  @override
  String get confirmedByUserId => 'Confirmed by user ID';

  @override
  String get attachmentRecorded => 'Attachment recorded';

  @override
  String get ticketRecordUpdated => 'Ticket record updated';

  @override
  String get profileUpdated => 'Profile updated.';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get updateYourNameAndPhoneNumberYourEmailCannot =>
      'Update your name and phone number. Your email cannot be changed here — contact support if you need to update it.';

  @override
  String get odsIsUnderMaintenance => 'ODS is under maintenance';

  @override
  String get checkAgain => 'Check again';

  @override
  String get updateYourNameAndPhoneNumber =>
      'Update your name and phone number';

  @override
  String get updateYourSignInPassword => 'Update your sign-in password';

  @override
  String get appearance => 'Appearance';

  @override
  String get chooseHowOdsLooksOnThisDevice =>
      'Choose how ODS looks on this device';

  @override
  String get chooseAppearance => 'Choose appearance';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get systemDefault => 'System Default';

  @override
  String get verificationCodeRequired => 'Verification code required';

  @override
  String get verifying => 'Verifying…';

  @override
  String get verify => 'Verify';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String builtInPhase(Object phase) {
    return 'Built in Phase $phase.';
  }

  @override
  String get enterAtLeast3CharactersToSearch =>
      'Enter at least 3 characters to search.';

  @override
  String get noPlacesFoundTryAnotherName =>
      'No places found. Try another name.';

  @override
  String get searchIsUnavailableCheckYourConnectionAndTryAgain =>
      'Search is unavailable. Check your connection and try again.';

  @override
  String get couldNotReadSearchResultsPleaseTryAgain =>
      'Could not read search results. Please try again.';

  @override
  String get selectALocationOnTheMap => 'Select a location on the map.';

  @override
  String get selectLocation => 'Select location';

  @override
  String get searchByPlaceNameOrTapTheMapMap =>
      'Search by place name or tap the map. Map data © OpenStreetMap contributors.';

  @override
  String get searchPlaceOrAddress => 'Search place or address';

  @override
  String get eGKariakooMarket => 'e.g. Kariakoo Market';

  @override
  String selected(Object latitude, Object longitude) {
    return 'Selected: $latitude, $longitude';
  }

  @override
  String toLabel(Object destination) {
    return 'To $destination';
  }

  @override
  String get toRecipient => 'To recipient';

  @override
  String get toYourLocation => 'To your location';

  @override
  String get logOut => 'Log out';

  @override
  String get logOutFromAllDevices => 'Log out from all devices';

  @override
  String get logOutFromAllDevicesLabel => 'Log out from all devices?';

  @override
  String get logOutLabel => 'Log out?';

  @override
  String get youWillBeSignedOutOnEveryDeviceWhere =>
      'You will be signed out on every device where you are currently logged in. You will need to sign in again on each one.';

  @override
  String get youWillNeedToSignInAgainToContinue =>
      'You will need to sign in again to continue.';

  @override
  String get feeBreakdown => 'Fee breakdown';

  @override
  String get busCargoFare => 'Bus / cargo fare';

  @override
  String get calculatingFee => 'Calculating fee…';

  @override
  String get backToLogin => 'Back to login';

  @override
  String panel(Object role) {
    return '$role panel';
  }

  @override
  String get rewardProgress => 'Reward progress';

  @override
  String tier1Off(Object percent) {
    return 'Tier 1 · $percent% off';
  }

  @override
  String get thisMonthLabel => 'this month';

  @override
  String get tier2FreeDelivery => 'Tier 2 · Free delivery';

  @override
  String get inRollingWindow => 'in rolling window';

  @override
  String get availableLabelText => 'AVAILABLE';

  @override
  String expires(Object date) {
    return 'Expires $date';
  }

  @override
  String more(Object remaining, Object period) {
    return '$remaining more $period';
  }

  @override
  String get language => 'Language';

  @override
  String get kiswahili => 'Kiswahili';

  @override
  String get english => 'English';

  @override
  String get tagline => 'Zero Distance Services';

  @override
  String verificationInstruction(String action, String codeType) {
    String _temp0 = intl.Intl.selectLogic(
      codeType,
      {
        'recipient': 'recipient',
        'other': 'distributor',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      action,
      {
        'deliver': 'deliver',
        'release': 'release',
        'other': 'pick up',
      },
    );
    return 'Enter the 6-digit $_temp0 code to $_temp1 this delivery.';
  }

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get biweekly => 'Biweekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get fuel => 'Fuel';

  @override
  String get salary => 'Salary';

  @override
  String get rent => 'Rent';

  @override
  String get utilities => 'Utilities';

  @override
  String get supplies => 'Supplies';

  @override
  String get maintenance => 'Maintenance';

  @override
  String get transportProvider => 'Transport provider';

  @override
  String get network => 'Network';

  @override
  String get success => 'Success';

  @override
  String get error => 'Error';

  @override
  String availableRiderCount(String trackingId, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count available riders',
      one: '1 available rider',
    );
    return '$trackingId · $_temp0';
  }

  @override
  String branchPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packages at branch',
      one: '1 package at branch',
    );
    return '$_temp0';
  }

  @override
  String ledgerEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String createdOn(String date) {
    return 'Created $date';
  }

  @override
  String get rider => 'Rider';

  @override
  String riderById(Object id) {
    return 'Rider #$id';
  }

  @override
  String get dispatcherRole => 'Dispatcher';

  @override
  String get available => 'Available';

  @override
  String get payments => 'Payments';

  @override
  String orderIdWithValue(Object id) {
    return 'Order ID: $id';
  }

  @override
  String durationHours(Object hours) {
    return '$hours hours';
  }

  @override
  String lastRunTime(Object time) {
    return 'Last run $time';
  }

  @override
  String get busStopName => 'Bus stop';

  @override
  String get otherOption => 'Other';

  @override
  String userCreated(Object role, Object name) {
    return '$role created: $name';
  }

  @override
  String get oneDayAtBranch => '1d at branch';

  @override
  String get phoneNumberExample => '0712 345 678';

  @override
  String get resetCodeRetryInstructions =>
      'Wait 5 minutes between requests, up to 5 codes in 12 hours. Five incorrect code entries lock password reset for 12 hours.';

  @override
  String get enterDeliveryLocation =>
      'Enter your current location — this is where the rider will bring the products.';

  @override
  String manualPaymentRecorded(Object method, Object amount) {
    return 'Your $method payment of $amount has been recorded. The branch manager needs to approve it before the delivery can proceed.';
  }

  @override
  String recordManualPaymentPrompt(Object amount) {
    return 'Record a manual payment of $amount for this delivery. The branch manager will approve it once they confirm receipt.';
  }

  @override
  String get regionalPricingExplanation =>
      'The ODS fee defaults to TZS 2,000. The minimum and rounding settings below affect the final amount. Bus/cargo transport is paid separately to the provider outside the app.';

  @override
  String confirmArrivalInstructions(Object trackingId, Object destination) {
    return 'Only confirm after the recipient or the bus/cargo provider has acknowledged that $trackingId reached $destination.';
  }

  @override
  String riderAssignmentConfirmation(Object riderName) {
    return 'Assigned to $riderName. The rider can accept it from Tasks.';
  }

  @override
  String riderReassignmentExplanation(Object riderName) {
    return 'Currently with $riderName. You can change the assignment because the rider has not accepted it yet.';
  }

  @override
  String resetCodeSentExplanation(Object email) {
    return 'If an account matches $email, a code will be sent to its registered phone. Delivery may take a few minutes. If you requested a code in the last 5 minutes, use that code.';
  }

  @override
  String get maintenanceExplanation =>
      'We are working to restore service. Please check back soon. Only the owner can sign in while maintenance is active.';

  @override
  String get january => 'January';

  @override
  String get february => 'February';

  @override
  String get march => 'March';

  @override
  String get april => 'April';

  @override
  String get may => 'May';

  @override
  String get june => 'June';

  @override
  String get july => 'July';

  @override
  String get august => 'August';

  @override
  String get september => 'September';

  @override
  String get october => 'October';

  @override
  String get november => 'November';

  @override
  String get december => 'December';

  @override
  String confirmUserAction(Object action, Object name) {
    return '$action $name?';
  }

  @override
  String get januaryShort => 'Jan';

  @override
  String get februaryShort => 'Feb';

  @override
  String get marchShort => 'Mar';

  @override
  String get aprilShort => 'Apr';

  @override
  String get mayShort => 'May';

  @override
  String get juneShort => 'Jun';

  @override
  String get julyShort => 'Jul';

  @override
  String get augustShort => 'Aug';

  @override
  String get septemberShort => 'Sep';

  @override
  String get octoberShort => 'Oct';

  @override
  String get novemberShort => 'Nov';

  @override
  String get decemberShort => 'Dec';

  @override
  String get selectDeliveries => 'Select';

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String selectedDeliveries(Object count) {
    return '$count selected';
  }

  @override
  String get selectAtLeastOneDelivery =>
      'Select at least one delivery to export.';

  @override
  String get exportSharePdf => 'Export & share PDF';

  @override
  String get preparingPdf => 'Preparing PDF…';

  @override
  String get couldNotExportPdf => 'Could not create the PDF. Please try again.';

  @override
  String get dispatchManifest => 'Regional dispatch manifest';

  @override
  String generatedOn(Object date) {
    return 'Generated $date';
  }

  @override
  String deliveriesCount(Object count) {
    return '$count deliveries';
  }

  @override
  String get manifestSummary => 'Summary';

  @override
  String get itemsColumn => 'Items';

  @override
  String get onlinePayment => 'Online payment';

  @override
  String get customPaymentMethods => 'Custom payment methods';

  @override
  String get chooseWhichPaymentMethodsAreAvailableWhenRecording =>
      'Choose which payment methods are available when recording payments.';

  @override
  String get system => 'System';

  @override
  String get addPaymentMethod => 'Add payment method';

  @override
  String get editPaymentMethod => 'Edit payment method';

  @override
  String get delete => 'Delete';

  @override
  String get deletePaymentMethodTitle => 'Delete payment method?';

  @override
  String get thisPaymentMethodWillBePermanentlyRemoved =>
      'This payment method will be permanently removed.';

  @override
  String get paymentMethodNameHint => 'e.g. Bank transfer, Lipa namba';

  @override
  String get paymentNumber => 'Payment number';

  @override
  String get paymentNumberHint => 'e.g. 0754 123 456, Lipa namba, bank account';

  @override
  String get paymentName => 'Registered name';

  @override
  String get paymentNameHint => 'e.g. ODS Logistics Ltd, John Doe';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get paymentMethodNameIsRequired => 'Payment method name is required.';

  @override
  String get paymentMethodAdded => 'Payment method added.';

  @override
  String get paymentMethodUpdated => 'Payment method updated.';

  @override
  String get paymentMethodDeleted => 'Payment method deleted.';

  @override
  String get couldNotLoadPaymentMethods => 'Could not load payment methods.';

  @override
  String get noCustomPaymentMethodsYet => 'No custom payment methods yet.';

  @override
  String get waysToPayForDeliveries => 'Ways you can pay for your deliveries.';

  @override
  String get payTo => 'Pay to';

  @override
  String get online => 'Online';

  @override
  String get noPaymentMethodsAvailable => 'No payment methods available yet.';

  @override
  String get partialPayment => 'Partial Payment';

  @override
  String get paymentRejectedBadge => 'Payment Rejected';

  @override
  String get orderTotal => 'Order total';

  @override
  String get totalPaid => 'Total Paid';

  @override
  String get paymentHistory => 'Payment History';

  @override
  String get alreadyPaid => 'Paid';

  @override
  String get remainingDue => 'Remaining';

  @override
  String get approvePartialPayment => 'Approve Partial Payment';

  @override
  String get confirmPartialPayment => 'Confirm Partial Payment';

  @override
  String get partialApprovalNotice =>
      'This approval records a partial payment. The order will remain awaiting payment.';
}
