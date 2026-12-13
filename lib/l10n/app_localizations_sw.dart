// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get networkRequestFailed => 'Ombi la mtandao limeshindwa';

  @override
  String get serverError => 'Hitilafu ya seva';

  @override
  String get authenticationRequired => 'Unahitaji kuingia';

  @override
  String get resourceNotFound => 'Taarifa hazijapatikana';

  @override
  String get failedToParseResponse => 'Imeshindikana kusoma jibu';

  @override
  String get storageOperationFailed => 'Imeshindikana kuhifadhi taarifa';

  @override
  String get requestWasCancelled => 'Ombi limeghairiwa';

  @override
  String get anUnexpectedErrorOccurred => 'Hitilafu isiyotarajiwa imetokea';

  @override
  String get unableToReachTheServerPleaseCheckYourInternet =>
      'Imeshindikana kuunganishwa na seva. Angalia muunganisho wako wa intaneti kisha ujaribu tena.';

  @override
  String get somethingWentWrongOnOurSidePleaseTryAgain =>
      'Hitilafu imetokea upande wetu. Tafadhali jaribu tena.';

  @override
  String get theRequestCouldNotBeCompleted => 'Ombi halijakamilika.';

  @override
  String get yourSessionHasExpiredPleaseSignInAgain =>
      'Muda wa kipindi chako umeisha. Tafadhali ingia tena.';

  @override
  String get pleaseCheckYourInputAndTryAgain =>
      'Tafadhali hakiki taarifa ulizoingiza kisha ujaribu tena.';

  @override
  String get theRequestedItemCouldNotBeFound => 'Kilichoombwa hakikupatikana.';

  @override
  String get theRequestWasCancelled => 'Ombi limeghairiwa.';

  @override
  String get somethingUnexpectedHappenedPleaseTryAgain =>
      'Hitilafu isiyotarajiwa imetokea. Tafadhali jaribu tena.';

  @override
  String get accept => 'Kubali';

  @override
  String get theRequestTimedOutPleaseTryAgain =>
      'Muda wa ombi umeisha. Tafadhali jaribu tena.';

  @override
  String get theServerCertificateCouldNotBeVerified =>
      'Cheti cha seva hakikuweza kuthibitishwa.';

  @override
  String get couldNotReachTheServer => 'Imeshindikana kuunganishwa na seva.';

  @override
  String get noResponseFromServer => 'Hakuna jibu kutoka kwa seva.';

  @override
  String unexpectedResponseStatus(Object statusCode) {
    return 'Jibu lisilotarajiwa (hali $statusCode).';
  }

  @override
  String get authenticationRequiredLabel => 'Unahitaji kuingia.';

  @override
  String get youDoNotHaveAccessToThisResource =>
      'Huna ruhusa ya kufikia taarifa hizi.';

  @override
  String get somethingWentWrongOnOurSide => 'Hitilafu imetokea upande wetu.';

  @override
  String get pageNotFound => 'Ukurasa haukupatikana';

  @override
  String noRouteFor(Object route) {
    return 'Hakuna ukurasa wa “$route”.';
  }

  @override
  String get monday => 'Jumatatu';

  @override
  String get tuesday => 'Jumanne';

  @override
  String get wednesday => 'Jumatano';

  @override
  String get thursday => 'Alhamisi';

  @override
  String get friday => 'Ijumaa';

  @override
  String get saturday => 'Jumamosi';

  @override
  String get sunday => 'Jumapili';

  @override
  String get closed => 'Kumefungwa';

  @override
  String get officeScheduleIsUnavailable => 'Ratiba ya ofisi haipatikani.';

  @override
  String get noScheduleIsSetRequestsAreCurrentlyUnrestricted =>
      'Hakuna ratiba iliyowekwa. Kwa sasa maombi yanakubaliwa wakati wote.';

  @override
  String requestsAreAvailableNowUntil(Object time) {
    return 'Unaweza kutuma maombi sasa hadi $time.';
  }

  @override
  String requestsOpenTodayAt(Object time) {
    return 'Maombi yataanza kupokelewa leo saa $time.';
  }

  @override
  String requestsNextOpenAt(Object day, Object time) {
    return 'Maombi yatapokelewa tena $day saa $time.';
  }

  @override
  String get thisOfficeIsClosedAllWeekRequestsAreUnavailable =>
      'Ofisi hii imefungwa wiki nzima. Maombi hayapokelewi.';

  @override
  String get thisField => 'Sehemu hii';

  @override
  String isRequired(Object field) {
    return 'Taarifa inahitajika: $field.';
  }

  @override
  String mustBeAtLeastCharacters(Object field, Object minimum) {
    return '$field: tumia angalau vibambo $minimum.';
  }

  @override
  String mustBeAtMostCharacters(Object field, Object maximum) {
    return '$field: usizidishe vibambo $maximum.';
  }

  @override
  String get emailIsRequired => 'Anwani ya barua pepe inahitajika.';

  @override
  String get enterAValidEmailAddress => 'Weka anwani sahihi ya barua pepe.';

  @override
  String get phoneNumberIsRequired => 'Namba ya simu inahitajika.';

  @override
  String get enterAValidTanzaniaPhoneNumberEG0712 =>
      'Weka namba sahihi ya simu ya Tanzania (mfano 0712 345 678).';

  @override
  String get nidaNumberIsRequired => 'Namba ya NIDA inahitajika.';

  @override
  String get nidaNumberMustBeExactly20Digits =>
      'Namba ya NIDA lazima iwe na tarakimu 20.';

  @override
  String get plateNumberIsRequired => 'Namba ya usajili wa gari inahitajika.';

  @override
  String get enterAValidPlateNumberEGAbc123Or =>
      'Weka namba sahihi ya usajili (mfano ABC123 au T123ABC).';

  @override
  String get passwordIsRequired => 'Nenosiri linahitajika.';

  @override
  String passwordMustBeAtLeastCharacters(Object minimum) {
    return 'Nenosiri lazima liwe na angalau vibambo $minimum.';
  }

  @override
  String get passwordsDoNotMatch => 'Manenosiri hayalingani.';

  @override
  String get pending => 'Inasubiri';

  @override
  String get sent => 'Imetumwa';

  @override
  String get failed => 'Imeshindikana';

  @override
  String get unknown => 'Haijulikani';

  @override
  String get low => 'Chini';

  @override
  String get normal => 'Kawaida';

  @override
  String get high => 'Juu';

  @override
  String get urgent => 'Dharura';

  @override
  String get receive => 'Pokea';

  @override
  String get send => 'Tuma';

  @override
  String get regional => 'Mikoani';

  @override
  String get awaitingPayment => 'Inasubiri malipo';

  @override
  String get readyForPickup => 'Tayari kuchukuliwa';

  @override
  String get batching => 'Kupanga mafungu';

  @override
  String get riderAssigned => 'Msafirishaji amepangiwa';

  @override
  String get riderOnTheWay => 'Msafirishaji yuko njiani';

  @override
  String get pickedUp => 'Imechukuliwa';

  @override
  String get dispatched => 'Imesafirishwa';

  @override
  String get delivered => 'Imefikishwa';

  @override
  String get cancelled => 'Imeghairiwa';

  @override
  String get expired => 'Muda umeisha';

  @override
  String transport(Object currency, Object amount, Object fare) {
    return '$currency $amount + $fare ya usafiri';
  }

  @override
  String item(Object id) {
    return 'Bidhaa #$id';
  }

  @override
  String get bus => 'Basi';

  @override
  String get cargo => 'Mizigo';

  @override
  String get riderBaseline => 'Malipo ya msingi ya msafirishaji';

  @override
  String get riderBonus => 'Bonasi ya msafirishaji';

  @override
  String get dispatcherPerPackage => 'Mtumaji (kwa kila kifurushi)';

  @override
  String get dispatcherShift => 'Mtumaji (kwa zamu)';

  @override
  String get dispatcher => 'Mtumaji (%)';

  @override
  String get adjustment => 'Marekebisho';

  @override
  String get approved => 'Imeidhinishwa';

  @override
  String get paid => 'Imelipwa';

  @override
  String get cash => 'Taslimu';

  @override
  String get manual => 'Kwa mkono';

  @override
  String get fullPayment => 'Malipo kamili';

  @override
  String get odsFee => 'Ada ya ODS';

  @override
  String get transportFare => 'Nauli ya usafiri';

  @override
  String get odsDeliveryFee => 'Ada ya usafirishaji ya ODS';

  @override
  String get clickpesa => 'ClickPesa';

  @override
  String get processing => 'Inachakatwa';

  @override
  String get completed => 'Imekamilika';

  @override
  String get refunded => 'Imerejeshewa fedha';

  @override
  String get mobileMoney => 'Pesa kwa simu';

  @override
  String get bankTransfer => 'Uhamisho wa benki';

  @override
  String get noExpirySet => 'Hakuna muda wa mwisho';

  @override
  String get expiresSoon => 'Muda unakaribia kuisha';

  @override
  String expiresInH(Object hours) {
    return 'Muda utaisha baada ya saa $hours';
  }

  @override
  String expiresInD(Object days) {
    return 'Muda utaisha baada ya siku $days';
  }

  @override
  String get forgotPassword => 'Umesahau nenosiri';

  @override
  String get backToSignIn => 'Rudi kuingia';

  @override
  String get resetYourPassword => 'Weka nenosiri jipya';

  @override
  String get enterTheEmailAddressOnYourOdsAccountIf =>
      'Weka barua pepe ya akaunti yako ya ODS. Ikiwa inalingana, tutatuma msimbo wa uthibitisho kwenye simu iliyosajiliwa.';

  @override
  String get email => 'Barua pepe';

  @override
  String get nameExampleCom => 'jina@example.com';

  @override
  String get sendVerificationCode => 'Tuma msimbo wa uthibitisho';

  @override
  String get wait5MinutesBetweenRequestsUpTo5Codes =>
      'Subiri dakika 5 kati ya maombi (hadi misimbo 5 kwa saa 12). Msimbo huisha baada ya dakika 15.';

  @override
  String get odsLogo => 'Nembo ya ODS';

  @override
  String get welcomeToOds => 'Karibu ODS';

  @override
  String get youExampleCom => 'wewe@example.com';

  @override
  String get password => 'Nenosiri';

  @override
  String get signIn => 'Ingia';

  @override
  String get forgotPasswordLabel => 'Umesahau nenosiri?';

  @override
  String get donTHaveAnAccount => 'Huna akaunti?';

  @override
  String get signUp => 'Jisajili';

  @override
  String get accountCreated => 'Akaunti imefunguliwa';

  @override
  String get yourDistributorAccountHasBeenCreatedAndIsPending =>
      'Akaunti yako ya msambazaji imefunguliwa na inasubiri idhini. Utaweza kuingia baada ya msimamizi kuidhinisha akaunti yako.';

  @override
  String get createAccount => 'Fungua akaunti';

  @override
  String get back => 'Rudi';

  @override
  String get distributorRegistration => 'Usajili wa msambazaji';

  @override
  String get createYourOdsAccountAnAdministratorWillReviewAnd =>
      'Fungua akaunti yako ya ODS. Msimamizi ataikagua na kuiidhinisha kabla hujaweza kuingia.';

  @override
  String get fullName => 'Jina kamili';

  @override
  String get asItAppearsOnYourNeolifeAccount =>
      'Kama lilivyo kwenye akaunti yako ya NeoLife';

  @override
  String get yourFullName => 'Jina lako kamili';

  @override
  String get yourName => 'Jina lako';

  @override
  String get distributorId => 'Kitambulisho cha msambazaji';

  @override
  String get yourNeolifeDistributorId =>
      'Kitambulisho chako cha msambazaji wa NeoLife';

  @override
  String get phone => 'Simu';

  @override
  String get atLeast8Characters => 'Angalau vibambo 8';

  @override
  String get confirmPassword => 'Thibitisha nenosiri';

  @override
  String get alreadyHaveAnAccount => 'Tayari una akaunti?';

  @override
  String get ifYouRequestedACodeInTheLast5 =>
      'Ikiwa uliomba msimbo ndani ya dakika 5 zilizopita, tumia msimbo huo. Vinginevyo, tutatuma msimbo mpya kwa simu iliyosajiliwa ikiwa barua pepe hii inalingana na akaunti.';

  @override
  String get verifyAndReset => 'Thibitisha na uweke upya';

  @override
  String get enterYourVerificationCode => 'Weka msimbo wako wa uthibitisho';

  @override
  String get enterThe6DigitCodeFromYourSmsIt =>
      'Weka msimbo wa tarakimu 6 uliotumiwa kwa SMS. Muda wake huisha baada ya dakika 15.';

  @override
  String get label6DigitCode => 'Msimbo wa tarakimu 6';

  @override
  String get label123456 => '123456';

  @override
  String get enterThe6DigitCodeFromYourSms =>
      'Weka msimbo wa tarakimu 6 uliotumiwa kwa SMS.';

  @override
  String get newPassword => 'Nenosiri jipya';

  @override
  String get confirmNewPassword => 'Thibitisha nenosiri jipya';

  @override
  String get changePassword => 'Badili nenosiri';

  @override
  String get resendCode => 'Tuma msimbo tena';

  @override
  String get requestReceived => 'Ombi limepokelewa';

  @override
  String get passwordUpdated => 'Nenosiri limebadilishwa';

  @override
  String get yourPasswordHasBeenChangedSignInUsingYour =>
      'Nenosiri lako limebadilishwa. Ingia kwa kutumia nenosiri jipya.';

  @override
  String get returnToSignIn => 'Rudi kuingia';

  @override
  String get sendingUssdPrompt => 'Inatuma ombi la USSD…';

  @override
  String get recordingManualPayment => 'Inarekodi malipo ya mkono…';

  @override
  String get takingLongerThanExpectedCheckYourPhoneOrTap =>
      'Inachukua muda kuliko ilivyotarajiwa. Angalia simu yako au uguse Onyesha hali upya.';

  @override
  String get distributor => 'Msambazaji';

  @override
  String get home => 'Mwanzo';

  @override
  String deliveryCreatedCompletePaymentToConfirm(Object trackingId) {
    return 'Ombi la usafirishaji $trackingId limeundwa. Kamilisha malipo ili kuthibitisha.';
  }

  @override
  String get newDelivery => 'Ombi jipya';

  @override
  String get hours => 'Saa za kazi';

  @override
  String get history => 'Historia';

  @override
  String get profile => 'Wasifu';

  @override
  String get search => 'Tafuta';

  @override
  String get trackingId => 'Namba ya ufuatiliaji';

  @override
  String get loadingDeliveries => 'Inapakia usafirishaji…';

  @override
  String get couldNotLoadYourDeliveries =>
      'Imeshindikana kupakia usafirishaji wako.';

  @override
  String get noDeliveries => 'Hakuna usafirishaji';

  @override
  String get tryClearingTheFilters => 'Jaribu kuondoa vichujio.';

  @override
  String get yourDeliveryHistoryWillAppearHere =>
      'Historia ya usafirishaji wako itaonekana hapa.';

  @override
  String get clearFilters => 'Ondoa vichujio';

  @override
  String get all => 'Zote';

  @override
  String get active => 'Amilifu';

  @override
  String get allServices => 'Huduma zote';

  @override
  String get loadingYourDashboard => 'Inapakia dashibodi yako…';

  @override
  String get couldNotLoadYourDashboard =>
      'Imeshindikana kupakia dashibodi yako.';

  @override
  String get yourDeliveries => 'Usafirishaji wako';

  @override
  String get deliveredThisMonth => 'Vilivyofikishwa mwezi huu';

  @override
  String get totalThisMonth => 'Jumla mwezi huu';

  @override
  String get spentThisMonth => 'Matumizi mwezi huu';

  @override
  String get recentActivity => 'Shughuli za karibuni';

  @override
  String get youHaveARewardAvailableUseItOnYour =>
      'Una zawadi! Itumie kwenye usafirishaji wako unaofuata.';

  @override
  String tzsM(Object amount) {
    return 'TZS milioni $amount';
  }

  @override
  String tzsK(Object amount) {
    return 'TZS elfu $amount';
  }

  @override
  String tzs(Object amount) {
    return 'TZS $amount';
  }

  @override
  String get loadingOfficeHours => 'Inapakia saa za ofisi…';

  @override
  String get couldNotLoadOfficeHours => 'Imeshindikana kupakia saa za ofisi.';

  @override
  String get noActiveOffices => 'Hakuna ofisi amilifu';

  @override
  String get thereAreNoActivePickupBranchesToShow =>
      'Hakuna matawi amilifu ya kuchukulia vifurushi.';

  @override
  String get officeHours => 'Saa za ofisi';

  @override
  String get checkEachActiveBranchBeforeStartingADeliveryTimes =>
      'Angalia kila tawi kabla ya kuanza usafirishaji. Saa ni za Tanzania.';

  @override
  String get notSignedIn => 'Hujaingia.';

  @override
  String get user => 'Mtumiaji';

  @override
  String get pendingApproval => 'Inasubiri idhini';

  @override
  String get suspended => 'Imesimamishwa';

  @override
  String get deactivated => 'Imezimwa';

  @override
  String get contact => 'Mawasiliano';

  @override
  String get account => 'Akaunti';

  @override
  String get notAssignedYet => 'Bado haijapangiwa';

  @override
  String get memberSince => 'Mwanachama tangu';

  @override
  String get branch => 'Tawi';

  @override
  String get noBranchAssigned => 'Hakuna tawi lililopangiwa';

  @override
  String version(Object versionNumber) {
    return 'Toleo $versionNumber';
  }

  @override
  String get hoursNotSet => 'Saa hazijawekwa';

  @override
  String get openNow => 'Wazi sasa';

  @override
  String get closedNow => 'Imefungwa sasa';

  @override
  String get unableToCheckPaymentStatusPleaseTryAgain =>
      'Imeshindikana kuangalia hali ya malipo. Tafadhali jaribu tena.';

  @override
  String get paymentApprovedYourDeliveryIsReadyForProcessing =>
      'Malipo yameidhinishwa. Usafirishaji wako uko tayari kushughulikiwa.';

  @override
  String paymentStatusUpdated(Object status) {
    return 'Hali ya malipo imesasishwa: $status.';
  }

  @override
  String get paymentIsStillAwaitingManagerApproval =>
      'Malipo bado yanasubiri idhini ya meneja.';

  @override
  String get noManualPaymentIsAwaitingApprovalYouMayRetry =>
      'Hakuna malipo ya mkono yanayosubiri idhini. Unaweza kujaribu kulipa tena.';

  @override
  String get manualPaymentPending => 'Malipo ya mkono yanasubiri';

  @override
  String get paymentRequired => 'Malipo yanahitajika';

  @override
  String get yourManualPaymentRequestIsWaitingForApprovalCheck =>
      'Ombi lako la malipo linasubiri idhini. Angalia hali yake badala ya kutuma malipo mengine.';

  @override
  String get completePaymentToUnlockThisDeliveryForProcessing =>
      'Kamilisha malipo ili usafirishaji huu ushughulikiwe.';

  @override
  String get checkingStatus => 'Inaangalia hali…';

  @override
  String get checkPaymentStatus => 'Angalia hali ya malipo';

  @override
  String pay(Object amount) {
    return 'Lipa $amount';
  }

  @override
  String get checkingPaymentStatus => 'Inaangalia hali ya malipo…';

  @override
  String get payForDelivery => 'Lipia usafirishaji';

  @override
  String get totalDue => 'Jumla ya kulipa';

  @override
  String get ussdPromptWillBeSentTo => 'Ombi la USSD litatumwa kwa:';

  @override
  String get label0712345678Or255712345678 => '0712 345 678 au 255712345678';

  @override
  String get sendUssdPrompt => 'Tuma ombi la USSD';

  @override
  String get or => '— au —';

  @override
  String get payAtBranchCash => 'Lipa tawini (taslimu)';

  @override
  String get cancel => 'Ghairi';

  @override
  String get stillAwaitingManagerApproval => 'Bado inasubiri idhini ya meneja.';

  @override
  String get checkYourPhone => 'Angalia simu yako';

  @override
  String get enterYourPinOnTheUssdPromptToConfirm =>
      'Weka PIN yako kwenye ombi la USSD ili kuthibitisha malipo.';

  @override
  String get waitingForConfirmation => 'Inasubiri uthibitisho…';

  @override
  String get refreshStatus => 'Onyesha hali upya';

  @override
  String reference(Object referenceNumber) {
    return 'Kumbukumbu: $referenceNumber';
  }

  @override
  String get closePaymentWillStillComplete => 'Funga (malipo yataendelea)';

  @override
  String get awaitingApproval => 'Inasubiri idhini';

  @override
  String get checkStatus => 'Angalia hali';

  @override
  String get close => 'Funga';

  @override
  String get paymentReceived => 'Malipo yamepokelewa';

  @override
  String get paymentFailed => 'Malipo yameshindwa';

  @override
  String get tryAgain => 'Jaribu tena';

  @override
  String get payAtBranch => 'Ungependa kulipa tawini?';

  @override
  String get method => 'Njia';

  @override
  String get manualOther => 'Kwa mkono / nyingine';

  @override
  String get notesOptional => 'Maelezo (si lazima)';

  @override
  String get eGPaidAtBranchReception => 'mfano: nimelipa mapokezi ya tawi';

  @override
  String get record => 'Rekodi';

  @override
  String get payAtBranchTitle => 'Lipa tawini';

  @override
  String get selectPaymentMethod => 'Umelipia kwa njia gani?';

  @override
  String get amountPaid => 'Kiasi kilicholipwa';

  @override
  String get payerName => 'Jina la mlipaji';

  @override
  String get payerNameHint => 'Jina linaloonekana kwenye malipo au risiti';

  @override
  String get phoneOrPaymentReferenceOptional =>
      'Namba ya simu au kumbukumbu ya malipo (si lazima)';

  @override
  String get eGTransactionIdOrSenderPhone =>
      'mfano: namba ya muamala au simu ya mtumaji';

  @override
  String get recordPayment => 'Rekodi malipo';

  @override
  String get payer => 'Mlipaji';

  @override
  String get paymentReference => 'Kumbukumbu ya malipo';

  @override
  String get verificationCodes => 'Misimbo ya uthibitisho';

  @override
  String get doneIHaveSavedTheCodes => 'Nimemaliza — nimehifadhi misimbo';

  @override
  String get distributorCode => 'Msimbo wa msambazaji';

  @override
  String get giveToTheRiderOrReceiverAtPickup =>
      'Mpe msafirishaji au mpokeaji wakati wa kuchukua kifurushi.';

  @override
  String get recipientCode => 'Msimbo wa mpokeaji';

  @override
  String get giveToTheRecipientAtDeliveryHandover =>
      'Mpe mpokeaji wakati wa kukabidhi kifurushi.';

  @override
  String get codesAreEncryptedOnTheServerAndRemainAvailable =>
      'Misimbo husimbwa kwa usalama kwenye seva na hupatikana hadi muda wake uishe. Nakili kabla ya kushiriki.';

  @override
  String get copy => 'Nakili';

  @override
  String copied(Object label) {
    return 'Imenakiliwa: $label.';
  }

  @override
  String get order => 'Agizo';

  @override
  String get location => 'Mahali';

  @override
  String get review => 'Hakiki';

  @override
  String newDeliveryLabel(Object step) {
    return 'Usafirishaji mpya · $step';
  }

  @override
  String stepOf(Object step, Object total) {
    return 'Hatua ya $step kati ya $total';
  }

  @override
  String get recipient => 'Mpokeaji';

  @override
  String get busFare => 'Nauli ya basi';

  @override
  String newRegional(Object step) {
    return 'Usafirishaji mpya wa mikoani · $step';
  }

  @override
  String get pickupSource => 'Sehemu ya kuchukulia';

  @override
  String get pickup => 'Kuchukua';

  @override
  String newSend(Object step) {
    return 'Kutuma kifurushi · $step';
  }

  @override
  String get whereAreYouDispatchingFrom => 'Unatuma kutoka wapi?';

  @override
  String get enterYourCurrentLocationThisIsWhereTheRider =>
      'Weka mahali ulipo sasa — hapo ndipo msafirishaji atakapochukua bidhaa.';

  @override
  String get whereIsThePackage => 'Kifurushi kiko wapi?';

  @override
  String get chooseThePickupPointARiderWillCollectThe =>
      'Chagua sehemu ya kuchukulia. Msafirishaji atachukua kifurushi hapo.';

  @override
  String get myLocation => 'Mahali nilipo';

  @override
  String get odsBranch => 'Tawi la ODS';

  @override
  String get addAtLeastOneValidItem => 'Ongeza angalau bidhaa moja sahihi.';

  @override
  String get howDidYouPlaceThisOrder => 'Uliagizaje bidhaa hizi?';

  @override
  String get mCommerce => 'M-Commerce';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String get pickupContactPhone => 'Simu ya mawasiliano ya kuchukulia';

  @override
  String get usedByTheBranchAndRiderToReachYou =>
      'Tawi na msafirishaji watatumia namba hii kuwasiliana nawe wakati wa kuchukua kifurushi.';

  @override
  String get next => 'Endelea';

  @override
  String get exgoOrderIds => 'Namba za maagizo ya EXGO';

  @override
  String get addAnother => 'Ongeza nyingine';

  @override
  String get enterOneOrderIdPerRowAddMultipleIf =>
      'Weka namba moja ya agizo kwa kila mstari. Ongeza zaidi ya moja ikiwa usafirishaji huu una maagizo kadhaa.';

  @override
  String orderId(Object index) {
    return 'Namba ya agizo $index';
  }

  @override
  String get exgo12345 => 'EXGO-12345';

  @override
  String get enterAnOrderId => 'Weka namba ya agizo.';

  @override
  String get remove => 'Ondoa';

  @override
  String get products => 'Bidhaa';

  @override
  String get addProduct => 'Ongeza bidhaa';

  @override
  String get enterEachProductWithItsCodeAndQuantity =>
      'Weka kila bidhaa pamoja na msimbo na idadi yake.';

  @override
  String product(Object index) {
    return 'Bidhaa ya $index';
  }

  @override
  String get productName => 'Jina la bidhaa';

  @override
  String get salmonOil => 'Mafuta ya samaki aina ya salmoni';

  @override
  String get productNameIsRequired => 'Jina la bidhaa linahitajika.';

  @override
  String get productCode => 'Msimbo wa bidhaa';

  @override
  String get slm001 => 'SLM-001';

  @override
  String get productCodeIsRequired => 'Msimbo wa bidhaa unahitajika.';

  @override
  String get qty => 'Idadi';

  @override
  String get qtyLabel => 'Idadi?';

  @override
  String get loadingBranches => 'Inapakia matawi…';

  @override
  String get noPickupBranchesAvailable => 'Hakuna matawi ya kuchukulia';

  @override
  String get contactThePlatformOwnerNoActiveBranchesAreCurrently =>
      'Wasiliana na mmiliki wa mfumo — kwa sasa hakuna matawi yanayopokea maombi ya kuchukua vifurushi.';

  @override
  String get whereShouldWeDeliver => 'Tufikishe wapi?';

  @override
  String get address => 'Anwani';

  @override
  String get streetAreaCity => 'Mtaa, eneo, jiji';

  @override
  String get addressIsRequired => 'Anwani inahitajika.';

  @override
  String get addressIsTooShort => 'Anwani ni fupi mno.';

  @override
  String get thisBranchIsCurrentlyClosedForDeliveryRequests =>
      'Kwa sasa tawi hili halipokei maombi ya usafirishaji.';

  @override
  String get computingDeliveryFee => 'Inakokotoa ada ya usafirishaji…';

  @override
  String get submitPay => 'Wasilisha na ulipe';

  @override
  String get deliverTo => 'Fikisha kwa';

  @override
  String items(Object count) {
    return 'Bidhaa ($count)';
  }

  @override
  String get price => 'Bei';

  @override
  String get discount => 'Punguzo';

  @override
  String get total => 'Jumla';

  @override
  String get youWillBeRedirectedToPaymentAfterSubmitting =>
      'Utaelekezwa kulipa baada ya kuwasilisha.';

  @override
  String get transportChargesVaryByBusOrCargoProviderAgree =>
      'Gharama za usafiri hutegemea kampuni ya basi au mizigo. Kubaliana nao kuhusu nauli na ulipe nje ya programu.';

  @override
  String couldNotLoadTheOdsFee(Object errorMessage) {
    return 'Imeshindikana kupakia ada ya ODS: $errorMessage';
  }

  @override
  String get retry => 'Jaribu tena';

  @override
  String get odsDeliveryFeeTzs => 'Ada ya usafirishaji ya ODS (TZS)';

  @override
  String get setByTheManagerThisIsTheAmountPaid =>
      'Huwekwa na meneja. Hiki ndicho kiasi kinacholipwa kwenye programu.';

  @override
  String get twoSeparateCharges => 'Malipo mawili tofauti';

  @override
  String get regionalDeliveryHasTwoChargesOdsDeliveryFeeSet =>
      'Usafirishaji wa mikoani una malipo mawili:\n• Ada ya ODS — huwekwa na meneja na hulipwa kwenye programu hii\n• Nauli ya basi/mizigo hutegemea kampuni. Kubaliana nayo kuhusu nauli na ulipe moja kwa moja nje ya programu.';

  @override
  String get whoIsReceivingTheProducts => 'Nani atapokea bidhaa?';

  @override
  String get theRecipientWillCollectThePackageFromTheBus =>
      'Mpokeaji atachukua kifurushi katika kituo cha basi au mizigo mkoani kwake.';

  @override
  String get recipientName => 'Jina la mpokeaji';

  @override
  String get recipientNameIsRequired => 'Jina la mpokeaji linahitajika.';

  @override
  String get nameIsTooShort => 'Jina ni fupi mno.';

  @override
  String get recipientPhone => 'Simu ya mpokeaji';

  @override
  String get destination => 'Unakopeleka';

  @override
  String get region => 'Mkoa';

  @override
  String get eGArusha => 'mfano: Arusha';

  @override
  String get regionIsRequired => 'Mkoa unahitajika.';

  @override
  String get district => 'Wilaya';

  @override
  String get eGArushaCity => 'mfano: Jiji la Arusha';

  @override
  String get districtIsRequired => 'Wilaya inahitajika.';

  @override
  String get busStopCollectionPoint => 'Kituo cha basi / kuchukulia';

  @override
  String get eGNairobiRoadStation => 'mfano: Kituo cha Barabara ya Nairobi';

  @override
  String get whereTheRecipientWillCollectThePackage =>
      'Mahali ambapo mpokeaji atachukua kifurushi.';

  @override
  String get busStopCollectionPointIsRequired =>
      'Kituo cha basi au cha kuchukulia kinahitajika.';

  @override
  String get computingCharges => 'Inakokotoa gharama…';

  @override
  String get pickupBranch => 'Tawi la kuchukulia';

  @override
  String busStop(Object stop) {
    return 'Kituo cha basi: $stop';
  }

  @override
  String get charges => 'Gharama';

  @override
  String get busCargoFareVariesByProviderAgreeTheAmount =>
      'Nauli ya basi/mizigo hutegemea kampuni. Kubaliana nayo kuhusu nauli na ulipe moja kwa moja nje ya programu.';

  @override
  String get theRiderWillContactThisPersonAndDeliverTo =>
      'Msafirishaji atawasiliana na mtu huyu na kufikisha kifurushi kwenye anwani hii.';

  @override
  String get deliveryAddress => 'Anwani ya kufikishia';

  @override
  String get theNearestOfficeIsClosedForDeliveryRequests =>
      'Ofisi iliyo karibu haipokei maombi ya usafirishaji kwa sasa.';

  @override
  String get couldNotCheckOfficeHoursRetryToContinue =>
      'Imeshindikana kuangalia saa za ofisi. Jaribu tena ili uendelee.';

  @override
  String get noActiveOfficeFoundNearThisPickupLocation =>
      'Hakuna ofisi amilifu karibu na eneo hili la kuchukulia.';

  @override
  String get pickupYourLocation => 'Kuchukua (mahali ulipo)';

  @override
  String get pickupOdsBranch => 'Kuchukua (tawi la ODS)';

  @override
  String get chooseTheServiceYouNeed => 'Chagua huduma unayohitaji.';

  @override
  String get receiveParcelsOrProductsSentToYouAtA =>
      'Pokea vifurushi au bidhaa ulizotumiwa tawini.';

  @override
  String get sendAPackageToARecipientAnywhereInTanzania =>
      'Tuma kifurushi kwa mpokeaji popote Tanzania.';

  @override
  String get sendGoodsToAnotherRegionViaBusOrCargo =>
      'Tuma bidhaa mkoa mwingine kupitia basi au kampuni ya mizigo.';

  @override
  String get branchUpdated => 'Tawi limesasishwa.';

  @override
  String get editBranch => 'Hariri tawi';

  @override
  String get code => 'Msimbo';

  @override
  String get status => 'Hali';

  @override
  String get inactive => 'Si amilifu';

  @override
  String get branchName => 'Jina la tawi';

  @override
  String get saveChanges => 'Hifadhi mabadiliko';

  @override
  String get locked => 'Imefungwa';

  @override
  String get latitudeIsRequired => 'Latitudo inahitajika.';

  @override
  String get mustBeBetween90And90 => 'Lazima iwe kati ya -90 na 90.';

  @override
  String get longitudeIsRequired => 'Longitudo inahitajika.';

  @override
  String get mustBeBetween180And180 => 'Lazima iwe kati ya -180 na 180.';

  @override
  String get manager => 'Meneja';

  @override
  String get deliveries => 'Usafirishaji';

  @override
  String get packages => 'Vifurushi';

  @override
  String get settings => 'Mipangilio';

  @override
  String get couldNotLoadDeliveries => 'Imeshindikana kupakia usafirishaji.';

  @override
  String get deliveriesWillAppearHereAsTheyComeIn =>
      'Maombi ya usafirishaji yataonekana hapa yatakapowasili.';

  @override
  String get waitingPickup => 'Inasubiri kuchukuliwa';

  @override
  String get inTransit => 'Njiani';

  @override
  String get loadingBranchData => 'Inapakia taarifa za tawi…';

  @override
  String get couldNotLoadYourBranchDashboard =>
      'Imeshindikana kupakia dashibodi ya tawi lako.';

  @override
  String get askTheOwnerToAssignYouToABranch =>
      'Mwombe mmiliki akupangie tawi.';

  @override
  String get waitingForPickup => 'Inasubiri kuchukuliwa';

  @override
  String get deliveriesToday => 'Usafirishaji leo';

  @override
  String get deliveredToday => 'Vilivyofikishwa leo';

  @override
  String get revenueToday => 'Mapato leo';

  @override
  String get team => 'Timu';

  @override
  String get receivers => 'Wapokeaji';

  @override
  String get riders => 'Wasafirishaji';

  @override
  String get totalActive => 'Jumla walio amilifu';

  @override
  String get pendingManualPayments => 'Malipo ya mkono yanayosubiri';

  @override
  String pendingCashPaymentCount(int count) {
    return 'Malipo ya taslimu yanayosubiri idhini yako: $count.';
  }

  @override
  String reviewPaymentCount(int count) {
    return 'Kagua malipo ($count)';
  }

  @override
  String get yourBranchIsCurrentlyInactiveContactTheOwnerTo =>
      'Kwa sasa tawi lako halifanyi kazi. Wasiliana na mmiliki ili alifungue tena.';

  @override
  String get loadingPackages => 'Inapakia vifurushi…';

  @override
  String get couldNotLoadPackagesAtBranch =>
      'Imeshindikana kupakia vifurushi vya tawini.';

  @override
  String get noPackagesAtBranch => 'Hakuna vifurushi tawini';

  @override
  String get paidDeliveriesWaitingForARiderWillAppearHere =>
      'Vifurushi vilivyolipiwa vinavyosubiri msafirishaji vitaonekana hapa.';

  @override
  String get noPackagesMatchThisFilter =>
      'Hakuna vifurushi vinavyolingana na kichujio hiki.';

  @override
  String get awaitingRiderAcceptance => 'Inasubiri msafirishaji akubali';

  @override
  String get readyForARider => 'Tayari kwa msafirishaji';

  @override
  String assignedToWaitingInTheRiderTasksTab(Object riderName) {
    return 'Amepangiwa $riderName · inasubiri kwenye kichupo cha Kazi cha msafirishaji';
  }

  @override
  String get noRiderAssignedYet => 'Bado hakuna msafirishaji aliyepangiwa';

  @override
  String get changeRider => 'Badili msafirishaji';

  @override
  String get assignRider => 'Panga msafirishaji';

  @override
  String get noActiveRidersAreAvailableAtThisBranch =>
      'Hakuna wasafirishaji amilifu wanaopatikana kwenye tawi hili.';

  @override
  String get changeAssignedRider => 'Badili msafirishaji aliyepangiwa';

  @override
  String get assignARider => 'Panga msafirishaji';

  @override
  String get changeAssignment => 'Badili mgawo';

  @override
  String get assignPackage => 'Panga kifurushi';

  @override
  String get fresh => 'Vipya';

  @override
  String get aging => 'Vilivyokaa';

  @override
  String get stale => 'Vilivyochelewa';

  @override
  String hAtBranch(Object hours) {
    return 'Saa $hours tawini';
  }

  @override
  String dAtBranch(Object days) {
    return 'Siku $days tawini';
  }

  @override
  String get loadingYourBranch => 'Inapakia tawi lako…';

  @override
  String get couldNotLoadYourBranch => 'Imeshindikana kupakia tawi lako.';

  @override
  String get thisBranchIsCurrentlyInactiveContactTheOwnerTo =>
      'Tawi hili halifanyi kazi kwa sasa. Wasiliana na mmiliki ili alifungue tena.';

  @override
  String get branchDetails => 'Taarifa za tawi';

  @override
  String get gps => 'GPS';

  @override
  String get notAssigned => 'Haijapangiwa';

  @override
  String get notSet => 'Haijawekwa';

  @override
  String configuredDays(int count) {
    return 'Siku zilizowekwa: $count';
  }

  @override
  String get yourProfile => 'Wasifu wako';

  @override
  String get name => 'Jina';

  @override
  String get assigned => 'Imepangiwa';

  @override
  String get editBranchDetails => 'Hariri taarifa za tawi';

  @override
  String get loadingManagerSettings => 'Inapakia mipangilio ya meneja…';

  @override
  String get couldNotLoadManagerSettings =>
      'Imeshindikana kupakia mipangilio ya meneja.';

  @override
  String get batchingWindow => 'Muda wa kukusanya mafungu';

  @override
  String get minutes => 'dakika';

  @override
  String get earlyClosure => 'Kufunga mapema';

  @override
  String get maximumBatchSize => 'Ukubwa wa juu wa fungu';

  @override
  String get pickupRadius => 'Umbali wa kuchukulia';

  @override
  String get km => 'km';

  @override
  String get locationFreshness => 'Uhalali wa eneo';

  @override
  String get assignmentTimeout => 'Muda wa kukubali kazi';

  @override
  String closingTimeMustBeLaterThanOpeningTime(Object weekday) {
    return '$weekday: muda wa kufunga lazima uwe baada ya muda wa kufungua.';
  }

  @override
  String get officeHoursSaved => 'Saa za ofisi zimehifadhiwa.';

  @override
  String mustBeBetweenAnd(Object field, Object minimum, Object maximum) {
    return '$field: thamani lazima iwe kati ya $minimum na $maximum.';
  }

  @override
  String get batchingAndLocationSettingsSaved =>
      'Mipangilio ya mafungu na maeneo imehifadhiwa.';

  @override
  String get localRateMustBeBetween0And100000 =>
      'Kiwango cha usafirishaji wa karibu lazima kiwe kati ya TZS 0 na 100,000.';

  @override
  String get localMinimumFeeMustBeBetween0And1 =>
      'Ada ya chini ya usafirishaji wa karibu lazima iwe kati ya TZS 0 na 1,000,000.';

  @override
  String get localRoundingIncrementMustBeBetween1And10 =>
      'Hatua ya kuzungushia ya eneo la karibu lazima iwe kati ya 1 na 10,000.';

  @override
  String get odsBaseFeeMustBeBetween0And1 =>
      'Ada ya msingi ya ODS lazima iwe kati ya TZS 0 na 1,000,000.';

  @override
  String get regionalMinimumFeeMustBeBetween0And1 =>
      'Ada ya chini ya mikoani lazima iwe kati ya TZS 0 na 1,000,000.';

  @override
  String get regionalRoundingIncrementMustBeBetween1And10 =>
      'Hatua ya kuzungushia ya mikoani lazima iwe kati ya 1 na 10,000.';

  @override
  String get localAndRegionalDeliveryPricingSaved =>
      'Bei za usafirishaji wa karibu na mikoani zimehifadhiwa.';

  @override
  String get staff => 'Wafanyakazi';

  @override
  String get addStaff => 'Ongeza mfanyakazi';

  @override
  String get branchProfile => 'Wasifu wa tawi';

  @override
  String get manageBranchHoursDeliveryOperationsAndPricing =>
      'Dhibiti saa za tawi, shughuli za usafirishaji na bei.';

  @override
  String get officeActiveDaysAndHours => 'Siku na saa za kazi za ofisi';

  @override
  String get timesUseTanzaniaLocalTimeDistributorRequestsAreAccepted =>
      'Saa ni za Tanzania. Maombi ya wasambazaji hukubaliwa ndani ya saa hizi tu.';

  @override
  String get timesUseTanzaniaLocalTimeRequestsRemainUnrestrictedUntil =>
      'Saa ni za Tanzania. Maombi yataendelea kukubaliwa wakati wote hadi uhifadhi ratiba ya ofisi.';

  @override
  String get saveOfficeHours => 'Hifadhi saa za ofisi';

  @override
  String opens(Object time) {
    return 'Inafungua $time';
  }

  @override
  String get to => 'hadi';

  @override
  String closes(Object time) {
    return 'Inafunga $time';
  }

  @override
  String get sharedBatchingConfigurationForAllBranches =>
      'Mipangilio ya mafungu kwa matawi yote.';

  @override
  String get batchingEnabled => 'Kupanga mafungu kumewashwa';

  @override
  String get saveBatching => 'Hifadhi mafungu';

  @override
  String get sharedRiderMatchingAndLocationFreshnessSettings =>
      'Mipangilio ya kutafuta msafirishaji na uhalali wa taarifa za eneo kwa matawi yote.';

  @override
  String get saveLocation => 'Hifadhi mipangilio ya eneo';

  @override
  String get deliveryPricing => 'Bei za usafirishaji';

  @override
  String get sharedRatesForAllNewLocalAndRegionalDeliveries =>
      'Viwango vya usafirishaji mpya wa karibu na mikoani kwa matawi yote.';

  @override
  String get localDelivery => 'Usafirishaji wa karibu';

  @override
  String get ratePerKm => 'Kiwango kwa km';

  @override
  String get minimumFee => 'Ada ya chini';

  @override
  String get roundingIncrement => 'Hatua ya kuzungushia';

  @override
  String get regionalDelivery => 'Usafirishaji wa mikoani';

  @override
  String get odsFeeBase => 'Ada ya msingi ya ODS';

  @override
  String get saveDeliveryPricing => 'Hifadhi bei za usafirishaji';

  @override
  String get nameEmailOrPhone => 'Jina, barua pepe au simu';

  @override
  String get loadingStaff => 'Inapakia wafanyakazi…';

  @override
  String get couldNotLoadStaff => 'Imeshindikana kupakia wafanyakazi.';

  @override
  String get noStaffFound => 'Hakuna wafanyakazi waliopatikana';

  @override
  String get addYourFirstRiderToGetStarted =>
      'Ongeza msafirishaji wako wa kwanza ili kuanza.';

  @override
  String get addFirstStaff => 'Ongeza mfanyakazi wa kwanza';

  @override
  String get receiver => 'Mpokeaji';

  @override
  String get manualPaymentApprovals => 'Idhini za malipo ya mkono';

  @override
  String get approvals => 'Idhini';

  @override
  String get loadingPendingPayments => 'Inapakia malipo yanayosubiri…';

  @override
  String get couldNotLoadPendingPayments =>
      'Imeshindikana kupakia malipo yanayosubiri.';

  @override
  String get noPendingApprovals => 'Hakuna malipo yanayosubiri idhini';

  @override
  String get manualPaymentsWaitingForApprovalWillAppearHere =>
      'Malipo ya mkono yanayosubiri idhini yataonekana hapa.';

  @override
  String get reject => 'Kataa';

  @override
  String get approve => 'Idhinisha';

  @override
  String get couldNotLoadOrderDetails =>
      'Imeshindikana kupakia taarifa za agizo.';

  @override
  String get approvePayment => 'Idhinisha malipo?';

  @override
  String get thisDelivery => 'usafirishaji huu';

  @override
  String confirmThatYouHaveReceivedInFor(
      Object amount, Object method, Object delivery) {
    return 'Thibitisha kuwa umepokea $amount kupitia $method kwa $delivery.';
  }

  @override
  String get paymentApproved => 'Malipo yameidhinishwa.';

  @override
  String get paymentRejected => 'Malipo yamekataliwa.';

  @override
  String get rejectPayment => 'Kataa malipo';

  @override
  String get reason => 'Sababu';

  @override
  String get eGCashNotReceivedAtBranch => 'mfano: fedha hazikupokelewa tawini';

  @override
  String get atLeast5CharactersRequired => 'Angalau vibambo 5 vinahitajika.';

  @override
  String get staffMember => 'Mfanyakazi';

  @override
  String get edit => 'Hariri';

  @override
  String get couldNotLoadStaffMember =>
      'Imeshindikana kupakia taarifa za mfanyakazi.';

  @override
  String get role => 'Wajibu';

  @override
  String get enabled => 'Imewashwa';

  @override
  String get notEnabled => 'Haijawashwa';

  @override
  String get riderDetails => 'Taarifa za msafirishaji';

  @override
  String get nida => 'NIDA';

  @override
  String get sex => 'Jinsia';

  @override
  String get dateOfBirth => 'Tarehe ya kuzaliwa';

  @override
  String get vehicle => 'Chombo cha usafiri';

  @override
  String get color => 'Rangi';

  @override
  String get ownership => 'Umiliki';

  @override
  String get plate => 'Namba ya usajili';

  @override
  String get suspendAccount => 'Simamisha akaunti';

  @override
  String get reactivateAccount => 'Amilisha akaunti tena';

  @override
  String get resetPassword => 'Weka nenosiri upya';

  @override
  String get suspend => 'Simamisha';

  @override
  String get reactivate => 'Amilisha tena';

  @override
  String get theirActiveSessionsWillBeRevokedImmediatelyTheyWill =>
      'Vipindi vyake vya matumizi vitasitishwa mara moja. Akaunti itahitaji kuamilishwa tena ili aweze kuingia.';

  @override
  String get theyWillBeAbleToSignInAgain => 'Ataweza kuingia tena.';

  @override
  String get passwordResetShareItSecurely =>
      'Nenosiri limewekwa upya. Lishiriki kwa usalama.';

  @override
  String get passwordMustBeAtLeast8Characters =>
      'Nenosiri lazima liwe na angalau vibambo 8.';

  @override
  String get reset => 'Weka upya';

  @override
  String get editStaff => 'Hariri mfanyakazi';

  @override
  String addingTo(Object branch, Object code) {
    return 'Inaongezwa kwa: $branch ($code)';
  }

  @override
  String get riderAccount => 'Akaunti ya msafirishaji';

  @override
  String get managersCanCreateRiderAccountsOnly =>
      'Mameneja wanaweza kufungua akaunti za wasafirishaji pekee.';

  @override
  String get emailCannotBeChanged => 'Barua pepe haiwezi kubadilishwa';

  @override
  String get dispatcherEnabled => 'Ruhusa ya kutuma imewashwa';

  @override
  String get allowsThisReceiverToDispatchRegionalDeliveries =>
      'Humruhusu mpokeaji huyu kutuma vifurushi mikoani.';

  @override
  String get nidaNumber => 'Namba ya NIDA';

  @override
  String get label20Digits => 'Tarakimu 20';

  @override
  String get male => 'Mwanaume';

  @override
  String get female => 'Mwanamke';

  @override
  String get yyyyMmDd => 'YYYY-MM-DD';

  @override
  String get vehicleType => 'Aina ya chombo cha usafiri';

  @override
  String get motorcycleCarBicycle => 'Pikipiki, gari, baiskeli…';

  @override
  String get vehicleColor => 'Rangi ya chombo cha usafiri';

  @override
  String get red => 'Nyekundu';

  @override
  String get vehicleOwnership => 'Umiliki wa chombo cha usafiri';

  @override
  String get owned => 'Binafsi';

  @override
  String get rented => 'Cha kukodi';

  @override
  String get company => 'Cha kampuni';

  @override
  String get plateNumber => 'Namba ya usajili';

  @override
  String get t123abc => 'T123ABC';

  @override
  String get createStaffMember => 'Sajili mfanyakazi';

  @override
  String get dateOfBirthIsRequired => 'Tarehe ya kuzaliwa inahitajika.';

  @override
  String get useTheFormatYyyyMmDd => 'Tumia muundo wa YYYY-MM-DD.';

  @override
  String get enterAValidDate => 'Weka tarehe sahihi.';

  @override
  String get mustBeInThePast => 'Lazima iwe tarehe iliyopita.';

  @override
  String get couldNotLoadBranch => 'Imeshindikana kupakia tawi.';

  @override
  String get labelSet => 'Imewekwa';

  @override
  String get branchManager => 'Meneja wa tawi';

  @override
  String get noManagerAssigned => 'Hakuna meneja aliyepangiwa';

  @override
  String get assign => 'Panga';

  @override
  String get change => 'Badili';

  @override
  String get assignmentHistory => 'Historia ya migawo';

  @override
  String get present => 'Sasa';

  @override
  String get deactivateBranch => 'Zima tawi';

  @override
  String get reactivateBranch => 'Amilisha tawi tena';

  @override
  String get deactivateBranchLabel => 'Zima tawi?';

  @override
  String get reactivateBranchLabel => 'Amilisha tawi tena?';

  @override
  String get deactivatedBranchesStopAppearingInPickupSelectionExistingDeliveries =>
      'Matawi yaliyofungwa hayataonekana unapochagua pa kuchukulia. Usafirishaji uliopo hautaathirika. Unaweza kuyafungua tena wakati wowote.';

  @override
  String get reactivatedBranchesAppearInPickupSelectionAgain =>
      'Matawi yaliyoamilishwa tena yataonekana unapochagua mahali pa kuchukulia.';

  @override
  String get deactivate => 'Zima';

  @override
  String get newBranch => 'Tawi jipya';

  @override
  String get eGDarEsSalaamCentral => 'mfano: Dar es Salaam Kati';

  @override
  String get eGDsm01 => 'mfano: DSM-01';

  @override
  String get createBranch => 'Fungua tawi';

  @override
  String get codeIsRequired => 'Msimbo unahitajika.';

  @override
  String get codeMustBeAtLeast2Characters =>
      'Msimbo lazima uwe na angalau vibambo 2.';

  @override
  String get codeMayOnlyContainLettersNumbersAndHyphens =>
      'Msimbo unaweza kuwa na herufi, tarakimu na vistari pekee.';

  @override
  String get couldNotLoadBranchesPleaseTryAgain =>
      'Imeshindikana kupakia matawi. Tafadhali jaribu tena.';

  @override
  String get noBranchesYet => 'Bado hakuna matawi';

  @override
  String get addYourFirstBranchToStartReceivingDeliveries =>
      'Ongeza tawi lako la kwanza ili kuanza kupokea vifurushi.';

  @override
  String get addFirstBranch => 'Ongeza tawi la kwanza';

  @override
  String get owner => 'Mmiliki';

  @override
  String get branches => 'Matawi';

  @override
  String get users => 'Watumiaji';

  @override
  String get finance => 'Fedha';

  @override
  String get addUser => 'Ongeza mtumiaji';

  @override
  String get earnings => 'Mapato ya kazi';

  @override
  String get loadingEarnings => 'Inapakia mapato…';

  @override
  String get couldNotLoadEarnings => 'Imeshindikana kupakia mapato.';

  @override
  String get noEarnings => 'Hakuna mapato';

  @override
  String get compensationAwardsWillAppearHere =>
      'Malipo ya kazi yataonekana hapa.';

  @override
  String get allTypes => 'Aina zote';

  @override
  String get baseline => 'Msingi';

  @override
  String get bonus => 'Bonasi';

  @override
  String get dispFlat => 'Mtumaji: kiasi maalumu';

  @override
  String get disp => 'Mtumaji: asilimia';

  @override
  String get adjust => 'Marekebisho';

  @override
  String get loadingFinanceSummary => 'Inapakia muhtasari wa fedha…';

  @override
  String get couldNotLoadFinanceSummary =>
      'Imeshindikana kupakia muhtasari wa fedha.';

  @override
  String get revenue => 'Mapato';

  @override
  String get today => 'Leo';

  @override
  String get thisWeek => 'Wiki hii';

  @override
  String get thisMonth => 'Mwezi huu';

  @override
  String get allTime => 'Muda wote';

  @override
  String get outstandingPayables => 'Malipo yanayodaiwa';

  @override
  String get totalOwed => 'Jumla inayodaiwa';

  @override
  String get riderEarnings => 'Mapato ya wasafirishaji';

  @override
  String get dispatcherEarnings => 'Mapato ya watumaji';

  @override
  String get transportFareOwed => 'Nauli inayodaiwa';

  @override
  String get payouts => 'Malipo yaliyotolewa';

  @override
  String get costs => 'Gharama';

  @override
  String get transportPaid => 'Nauli iliyolipwa';

  @override
  String get expensesMonth => 'Matumizi (mwezi)';

  @override
  String get expensesTotal => 'Matumizi (jumla)';

  @override
  String get reconciliation => 'Ulinganishaji wa malipo';

  @override
  String get payoutsLabel => '− Malipo yaliyotolewa';

  @override
  String get transportPaidLabel => '− Nauli iliyolipwa';

  @override
  String get expenses => '− Matumizi';

  @override
  String get operatingSurplus => 'Ziada ya uendeshaji';

  @override
  String get recentPayouts => 'Malipo ya karibuni';

  @override
  String get noPayoutsRecordedYet => 'Bado hakuna malipo yaliyorekodiwa.';

  @override
  String get loadingDashboard => 'Inapakia dashibodi…';

  @override
  String get couldNotLoadDashboardPleaseTryAgain =>
      'Imeshindikana kupakia dashibodi. Tafadhali jaribu tena.';

  @override
  String welcome(Object name) {
    return 'Karibu$name';
  }

  @override
  String get pendingApprovals => 'Yanayosubiri idhini';

  @override
  String get activeBranches => 'Matawi amilifu';

  @override
  String get financialSnapshot => 'Muhtasari wa fedha';

  @override
  String get deliveryOperations => 'Shughuli za usafirishaji';

  @override
  String get revenueThisWeek => 'Mapato wiki hii';

  @override
  String get revenueThisMonth => 'Mapato mwezi huu';

  @override
  String get pendingPayables => 'Malipo yanayosubiri';

  @override
  String get managers => 'Mameneja';

  @override
  String get deliveryAgents => 'Mawakala wa usafirishaji';

  @override
  String get distributors => 'Wasambazaji';

  @override
  String get totalActiveUsers => 'Jumla ya watumiaji amilifu';

  @override
  String get activeDeliveries => 'Usafirishaji unaoendelea';

  @override
  String openDisputes(int count) {
    return 'Migogoro inayohitaji kushughulikiwa: $count';
  }

  @override
  String get loadingPayments => 'Inapakia malipo…';

  @override
  String get couldNotLoadPayments => 'Imeshindikana kupakia malipo.';

  @override
  String get noPayments => 'Hakuna malipo';

  @override
  String get paymentRecordsWillAppearHere =>
      'Rekodi za malipo zitaonekana hapa.';

  @override
  String get paymentDetail => 'Taarifa za malipo';

  @override
  String get loading => 'Inapakia…';

  @override
  String get couldNotLoadPayment => 'Imeshindikana kupakia malipo haya.';

  @override
  String get amount => 'Kiasi';

  @override
  String get stage => 'Hatua';

  @override
  String get providerRef => 'Kumbukumbu ya mtoa huduma';

  @override
  String get failure => 'Hitilafu';

  @override
  String get initiatedBy => 'Aliyeanzisha';

  @override
  String get created => 'Imeundwa';

  @override
  String get paidAt => 'Muda wa malipo';

  @override
  String get failedAt => 'Muda wa hitilafu';

  @override
  String get delivery => 'Usafirishaji';

  @override
  String get tracking => 'Ufuatiliaji';

  @override
  String get service => 'Huduma';

  @override
  String transactions(Object count) {
    return 'Miamala ($count)';
  }

  @override
  String webhooks(Object count) {
    return 'Arifa za wavuti ($count)';
  }

  @override
  String clickpesaApiCalls(Object count) {
    return 'Maombi ya API ya ClickPesa ($count)';
  }

  @override
  String get loadingPayouts => 'Inapakia malipo yaliyotolewa…';

  @override
  String get couldNotLoadPayouts =>
      'Imeshindikana kupakia malipo yaliyotolewa.';

  @override
  String get noPayouts => 'Hakuna malipo yaliyotolewa';

  @override
  String get payoutBatchesWillAppearHere =>
      'Mafungu ya malipo yataonekana hapa.';

  @override
  String payout(Object id) {
    return 'Malipo #$id';
  }

  @override
  String get myProfile => 'Wasifu wangu';

  @override
  String get yourProfileInformationIsUnavailable =>
      'Taarifa zako za wasifu hazipatikani.';

  @override
  String get emailStatus => 'Hali ya barua pepe';

  @override
  String get notVerified => 'Haijathibitishwa';

  @override
  String get verified => 'Imethibitishwa';

  @override
  String get accountId => 'Kitambulisho cha akaunti';

  @override
  String get notAvailable => 'Haipatikani';

  @override
  String get lastRun => 'Ulinganishaji wa mwisho';

  @override
  String get couldNotLoadLastRun =>
      'Imeshindikana kupakia ulinganishaji wa mwisho.';

  @override
  String get noReconciliationHasRunYet =>
      'Bado hakuna ulinganishaji uliofanywa.';

  @override
  String ran(Object time) {
    return 'Ilifanyika $time';
  }

  @override
  String get runReconciliation => 'Linganisha malipo';

  @override
  String get lookBack => 'Kipindi cha ukaguzi';

  @override
  String get last24Hours => 'Saa 24 zilizopita';

  @override
  String get last7Days => 'Siku 7 zilizopita';

  @override
  String get last30Days => 'Siku 30 zilizopita';

  @override
  String get dryRun => 'Jaribio';

  @override
  String get reportOnlyDoNotApplyChanges =>
      'Ripoti pekee — usifanye mabadiliko.';

  @override
  String get runDryRun => 'Anza jaribio';

  @override
  String get dryRunResult => 'Matokeo ya jaribio';

  @override
  String get result => 'Matokeo';

  @override
  String get localScanned => 'Rekodi za ndani zilizokaguliwa';

  @override
  String get providerFetched => 'Rekodi za mtoa huduma zilizopatikana';

  @override
  String get reconciled => 'Zilizolinganishwa';

  @override
  String get driftNeedsAttention => 'Tofauti (zinahitaji ukaguzi)';

  @override
  String get orphans => 'Rekodi zisizo na jozi';

  @override
  String get unchanged => 'Zisizobadilika';

  @override
  String get settingsSaved => 'Mipangilio imehifadhiwa.';

  @override
  String get loadingSettings => 'Inapakia mipangilio…';

  @override
  String get couldNotLoadSettings => 'Imeshindikana kupakia mipangilio.';

  @override
  String unsavedChanges(int count) {
    return 'Mabadiliko yasiyohifadhiwa: $count';
  }

  @override
  String get discard => 'Tupa';

  @override
  String get save => 'Hifadhi';

  @override
  String get viewYourAccountEditDetailsOrChangePassword =>
      'Angalia akaunti yako, hariri taarifa au badili nenosiri';

  @override
  String get pricingConfiguration => 'Mipangilio ya bei';

  @override
  String get tapToEdit => 'Gusa ili kuhariri';

  @override
  String tzsKmRider(Object rate, Object baseline, Object bonus) {
    return 'TZS $rate/km · Msafirishaji $baseline%+$bonus%';
  }

  @override
  String get loadingUsers => 'Inapakia watumiaji…';

  @override
  String get couldNotLoadUsers => 'Imeshindikana kupakia watumiaji.';

  @override
  String get noUsersFound => 'Hakuna watumiaji waliopatikana';

  @override
  String get addYourFirstTeamMemberToGetStarted =>
      'Ongeza mwanatimu wa kwanza ili kuanza.';

  @override
  String get addFirstUser => 'Ongeza mtumiaji wa kwanza';

  @override
  String get pricingConfigurationSaved => 'Mipangilio ya bei imehifadhiwa.';

  @override
  String get couldNotLoadPricingConfig =>
      'Imeshindikana kupakia mipangilio ya bei.';

  @override
  String get sameDayDeliveriesWithinTheBranchSServiceArea =>
      'Usafirishaji wa siku hiyo hiyo ndani ya eneo la huduma la tawi.';

  @override
  String get roundUpToTheNextIncrement => 'Zungushia juu hadi hatua inayofuata';

  @override
  String get setTheOdsRegionalFeeBusCargoFareIs =>
      'Weka ada ya ODS ya mikoani. Nauli ya basi/mizigo hulipwa kando kwa mtoa huduma nje ya programu.';

  @override
  String get compensation => 'Malipo ya kazi';

  @override
  String get riderEarningPercentagesAndDispatcherPayModel =>
      'Asilimia ya mapato ya msafirishaji na mfumo wa malipo ya mtumaji.';

  @override
  String get additionalOrderBonusOnTopOfBaseline =>
      'Bonasi ya agizo la ziada juu ya malipo ya msingi';

  @override
  String get dispatcherFeePerPackage => 'Ada ya mtumaji kwa kifurushi';

  @override
  String get shiftAllowance => 'Posho ya zamu';

  @override
  String get dispatcherPercent => 'Asilimia ya mtumaji';

  @override
  String get enterAValidNumber => 'Weka namba sahihi.';

  @override
  String get mustBeNonNegative => 'Haiwezi kuwa chini ya sifuri.';

  @override
  String mustBeAtMost(Object maximum) {
    return 'Isizidi $maximum.';
  }

  @override
  String get dispatcherCompensationModel => 'Mfumo wa malipo ya mtumaji';

  @override
  String get fixedAmountPerPackage => 'Kiasi maalumu kwa kifurushi';

  @override
  String get percentageOfFee => 'Asilimia ya ada';

  @override
  String get couldNotLoadUser => 'Imeshindikana kupakia mtumiaji.';

  @override
  String get approveAccount => 'Idhinisha akaunti';

  @override
  String get accountApproved => 'Akaunti imeidhinishwa.';

  @override
  String get changeStatusTo => 'Badili hali kuwa';

  @override
  String get pleaseSelectABranch => 'Tafadhali chagua tawi.';

  @override
  String get couldNotLoadBranches => 'Imeshindikana kupakia matawi.';

  @override
  String get branchIsRequired => 'Tawi linahitajika.';

  @override
  String get createUser => 'Sajili mtumiaji';

  @override
  String get maximumDistanceToConsiderARiderForPickup =>
      'Umbali wa juu wa kutafuta msafirishaji wa kuchukua kifurushi';

  @override
  String get howOldARiderLocationCanBeBeforeIt =>
      'Muda wa kutumia eneo la msafirishaji kabla halijapitwa na wakati';

  @override
  String get howLongARiderHasToAcceptAnAssignment =>
      'Muda wa msafirishaji kukubali kazi';

  @override
  String get allowTheSystemToGroupEligibleDeliveriesIntoBatches =>
      'Ruhusu mfumo kupanga usafirishaji unaostahiki katika mafungu';

  @override
  String get windowForGroupingRegionalDeliveries =>
      'Muda wa kupanga usafirishaji wa mikoani katika mafungu';

  @override
  String get closeABatchEarlyIfNoNewOrdersArrive =>
      'Funga fungu mapema ikiwa hakuna maagizo mapya';

  @override
  String get maxBatchSize => 'Ukubwa wa juu wa fungu';

  @override
  String get maximumNumberOfDeliveriesPerBatch =>
      'Idadi ya juu ya vifurushi kwa kila fungu';

  @override
  String get payoutSchedule => 'Ratiba ya kutoa malipo';

  @override
  String get payoutDay => 'Siku ya kutoa malipo';

  @override
  String get expenseCategories => 'Makundi ya matumizi';

  @override
  String get paymentMethods => 'Njia za malipo';

  @override
  String get refundWindow => 'Muda wa kurejesha fedha';

  @override
  String get hoursLabel => 'saa';

  @override
  String get timeDuringWhichAPaymentCanBeRefunded =>
      'Kipindi ambacho malipo yanaweza kurejeshwa';

  @override
  String get maxManualRefund => 'Kiwango cha juu cha marejesho ya mkono';

  @override
  String get largestManualRefundAManagerCanApprove =>
      'Kiasi cha juu cha marejesho ambacho meneja anaweza kuidhinisha';

  @override
  String get requireCodeAtPickup => 'Hitaji msimbo wakati wa kuchukua';

  @override
  String get distributorCodeMustBeEnteredAtPickup =>
      'Msimbo wa msambazaji lazima uingizwe wakati wa kuchukua kifurushi';

  @override
  String get requireCodeAtDelivery => 'Hitaji msimbo wakati wa kukabidhi';

  @override
  String get recipientCodeMustBeEnteredAtDelivery =>
      'Msimbo wa mpokeaji lazima uingizwe wakati wa kukabidhi kifurushi';

  @override
  String get maxCodeAttempts => 'Idadi ya juu ya majaribio ya msimbo';

  @override
  String get wrongCodeAttemptsBeforeCodeExpires =>
      'Majaribio yasiyo sahihi kabla ya msimbo kuisha';

  @override
  String get codeValidity => 'Muda wa uhalali wa msimbo';

  @override
  String get howLongAVerificationCodeRemainsValid =>
      'Muda ambao msimbo wa uthibitisho hubaki halali';

  @override
  String get smsNotifications => 'Arifa za SMS';

  @override
  String get sendSmsViaBeemAfrica => 'Tuma SMS kupitia Beem Africa';

  @override
  String get pushNotifications => 'Arifa kwenye kifaa';

  @override
  String get sendPushViaFcm => 'Tuma arifa kupitia FCM';

  @override
  String get emailNotifications => 'Arifa za barua pepe';

  @override
  String get sendEmailNotifications => 'Tuma arifa za barua pepe';

  @override
  String get minimumAppVersion => 'Toleo la chini la programu';

  @override
  String get clientsOlderThanThisMustUpgradeEG0 =>
      'Matoleo ya zamani zaidi lazima yasasishwe (mfano 0.1.0)';

  @override
  String get playStoreUpdateLink => 'Kiungo cha kusasisha kupitia Play Store';

  @override
  String get googlePlayUrlOpenedByTheRequiredUpdateScreen =>
      'Kiungo cha Google Play kinachofunguliwa ili kusasisha programu';

  @override
  String get maintenanceMode => 'Hali ya matengenezo';

  @override
  String get onlyTheOwnerCanSignInWhileMaintenanceIs =>
      'Mmiliki pekee ndiye anayeweza kuingia wakati wa matengenezo';

  @override
  String get appName => 'Jina la programu';

  @override
  String get displayedThroughoutTheApp => 'Huonyeshwa katika programu nzima';

  @override
  String get security => 'Usalama';

  @override
  String get notifications => 'Arifa';

  @override
  String get app => 'Programu';

  @override
  String get assignBranchManager => 'Panga meneja wa tawi';

  @override
  String get onlyActiveManagersNotCurrentlyAssignedAreShown =>
      'Wanaonyeshwa mameneja amilifu pekee ambao bado hawajapangiwa tawi.';

  @override
  String get couldNotLoadManagers => 'Imeshindikana kupakia mameneja.';

  @override
  String get noAvailableManagers => 'Hakuna mameneja wanaopatikana';

  @override
  String get createAManagerFromTheUsersTabToAssign =>
      'Sajili meneja kupitia kichupo cha Watumiaji ili umpange.';

  @override
  String get ledger => 'Daftari la fedha';

  @override
  String get allPaymentAttempts => 'Majaribio yote ya kulipa';

  @override
  String get riderDispatcherCompensation =>
      'Malipo ya wasafirishaji na watumaji';

  @override
  String get payoutBatches => 'Mafungu ya malipo';

  @override
  String get paymentsOutToRiders => 'Malipo kwa wasafirishaji';

  @override
  String get manualApprovals => 'Idhini za mkono';

  @override
  String get cashOffAppPayments => 'Malipo taslimu / nje ya programu';

  @override
  String get paymentReconciliation => 'Ulinganishaji wa malipo';

  @override
  String get reconcileLocalVsClickpesa =>
      'Linganisha rekodi za ndani na ClickPesa';

  @override
  String get neverRun => 'Bado haijafanyika';

  @override
  String get justNow => 'sasa hivi';

  @override
  String mAgo(Object minutes) {
    return 'dakika $minutes zilizopita';
  }

  @override
  String hAgo(Object hours) {
    return 'saa $hours zilizopita';
  }

  @override
  String dAgo(Object days) {
    return 'siku $days zilizopita';
  }

  @override
  String get loadingHistory => 'Inapakia historia…';

  @override
  String get couldNotLoadHistory => 'Imeshindikana kupakia historia.';

  @override
  String get released => 'Imekabidhiwa';

  @override
  String get updated => 'Imesasishwa';

  @override
  String get noHandoversYet => 'Bado hakuna makabidhiano';

  @override
  String get packagesYouReleaseAndRegionalDeliveriesYouDispatchWill =>
      'Vifurushi utakavyokabidhi na vile utakavyotuma mikoani vitaonekana hapa.';

  @override
  String get noHandoversMatchYourFilter =>
      'Hakuna makabidhiano yanayolingana na kichujio';

  @override
  String get clearFilter => 'Ondoa kichujio';

  @override
  String get couldNotLoadPackages => 'Imeshindikana kupakia vifurushi.';

  @override
  String get packageCannotBeReleased => 'Kifurushi hakiwezi kukabidhiwa.';

  @override
  String get theAssignedRider => 'msafirishaji aliyepangiwa';

  @override
  String get packageReleased => 'Kifurushi kimekabidhiwa.';

  @override
  String get releasePackage => 'Kabidhi kifurushi?';

  @override
  String releaseThisPackageTo(Object riderName) {
    return 'Kabidhi kifurushi hiki kwa $riderName?';
  }

  @override
  String get release => 'Kabidhi';

  @override
  String get cannotRelease => 'Haiwezekani kukabidhi';

  @override
  String get ok => 'Sawa';

  @override
  String get batched => 'Kimepangwa kwenye fungu';

  @override
  String get accepted => 'Imekubaliwa';

  @override
  String get awaitingRiderAssignment => 'Inasubiri kupangiwa msafirishaji.';

  @override
  String get batchedAwaitingRiderAssignment =>
      'Kimepangwa kwenye fungu — kinasubiri msafirishaji.';

  @override
  String get riderNotifiedAwaitingAcceptance =>
      'Msafirishaji amejulishwa, inasubiri akubali.';

  @override
  String get pleaseWait => 'Tafadhali subiri…';

  @override
  String get releaseToRider => 'Mkabidhi msafirishaji';

  @override
  String get noPackagesAtYourBranch => 'Hakuna vifurushi kwenye tawi lako';

  @override
  String get packagesWillAppearHereWhenTheyArriveAtYour =>
      'Vifurushi vitaonekana hapa vitakapofika kwenye tawi lako.';

  @override
  String get noPackagesMatchYourFilter =>
      'Hakuna vifurushi vinavyolingana na kichujio';

  @override
  String get loadingRegionalDeliveries => 'Inapakia usafirishaji wa mikoani…';

  @override
  String get couldNotLoadRegionalDeliveries =>
      'Imeshindikana kupakia usafirishaji wa mikoani.';

  @override
  String get dispatcherAssignedReadyToDispatch =>
      'Mtumaji amepangiwa. Tayari kutuma.';

  @override
  String dispatchedVia(Object provider) {
    return 'Kimetumwa kupitia $provider.';
  }

  @override
  String dispatchedViaTicket(Object provider, Object ticket) {
    return 'Kimetumwa kupitia $provider. Tiketi $ticket.';
  }

  @override
  String get theDestination => 'kinakopelekwa';

  @override
  String get confirmArrivalLabel => 'Thibitisha kuwasili?';

  @override
  String get confirm => 'Thibitisha';

  @override
  String get arrivalConfirmedDeliveryComplete =>
      'Kuwasili kumethibitishwa. Usafirishaji umekamilika.';

  @override
  String get dispatchViaProvider => 'Tuma kupitia kampuni';

  @override
  String get assignToMe => 'Nipangie mimi';

  @override
  String get confirmArrival => 'Thibitisha kuwasili';

  @override
  String estTransportFare(Object currency, Object amount) {
    return 'Makadirio ya nauli: $currency $amount';
  }

  @override
  String get viewFullDetails => 'Angalia taarifa zote';

  @override
  String get regionalDestination => 'Mahali kinakopelekwa mkoani';

  @override
  String transportFareLabel(Object fare) {
    return 'Nauli ya usafiri: $fare';
  }

  @override
  String dispatchLabel(Object trackingId) {
    return 'Tuma $trackingId';
  }

  @override
  String get providerName => 'Jina la kampuni';

  @override
  String get eGKilimanjaroExpress => 'mfano: Kilimanjaro Express';

  @override
  String get labelRequired => 'Inahitajika';

  @override
  String get providerType => 'Aina ya kampuni';

  @override
  String get ticketNumberOptional => 'Namba ya tiketi (si lazima)';

  @override
  String get eGTkt1234 => 'mfano: TKT-1234';

  @override
  String get routeFrom => 'Safari kutoka';

  @override
  String get routeTo => 'Safari kwenda';

  @override
  String get transportFareOptional => 'Nauli ya usafiri (si lazima)';

  @override
  String get leaveBlankToUseEstimate => 'Acha wazi kutumia makadirio';

  @override
  String get enterAValidNumberLabel => 'Weka namba sahihi';

  @override
  String get dispatch => 'Tuma';

  @override
  String get dispatcherAccessRequired => 'Ruhusa ya mtumaji inahitajika';

  @override
  String get askYourBranchManagerToEnableRegionalDispatcherPrivileges =>
      'Mwombe meneja wa tawi akupe ruhusa ya kutuma vifurushi mikoani ili udhibiti usafirishaji huo.';

  @override
  String get noRegionalDeliveries => 'Hakuna usafirishaji wa mikoani';

  @override
  String get regionalDeliveriesReadyForDispatchWillAppearHere =>
      'Vifurushi vya mikoani vilivyo tayari kutumwa vitaonekana hapa.';

  @override
  String get noDeliveriesMatchYourFilter =>
      'Hakuna usafirishaji unaolingana na kichujio';

  @override
  String get regionalDeliveryDetails => 'Taarifa za usafirishaji wa mikoani';

  @override
  String get phoneNumber => 'Namba ya simu';

  @override
  String get recipientDestination => 'Mpokeaji na mahali kinakopelekwa';

  @override
  String get additionalAddress => 'Anwani ya ziada';

  @override
  String get orderRequest => 'Agizo na ombi';

  @override
  String get odsOrderId => 'Namba ya agizo la ODS';

  @override
  String get deliveryRecord => 'Rekodi ya usafirishaji';

  @override
  String get branchAddress => 'Anwani ya tawi';

  @override
  String get requestCreated => 'Muda wa kuunda ombi';

  @override
  String get estimatedBusCargoFare => 'Makadirio ya nauli ya basi/mizigo';

  @override
  String get totalRecorded => 'Jumla iliyorekodiwa';

  @override
  String get distributorNotes => 'Maelezo ya msambazaji';

  @override
  String get orderIdentifiersItems => 'Vitambulisho vya agizo na bidhaa';

  @override
  String get noOrderIdentifiersOrItemsRecorded =>
      'Hakuna vitambulisho vya agizo au bidhaa zilizorekodiwa.';

  @override
  String itemLabel(Object index) {
    return 'Bidhaa $index';
  }

  @override
  String itemCode(Object index) {
    return 'Msimbo wa bidhaa $index';
  }

  @override
  String itemNotes(Object index) {
    return 'Maelezo ya bidhaa $index';
  }

  @override
  String get providerDispatch => 'Usafirishaji kupitia kampuni';

  @override
  String get providerAndTicketDetailsWillAppearHereAfterDispatch =>
      'Taarifa za kampuni na tiketi zitaonekana hapa baada ya kutuma.';

  @override
  String get provider => 'Kampuni';

  @override
  String get ticketNumber => 'Namba ya tiketi';

  @override
  String get notEntered => 'Haijaingizwa';

  @override
  String get recordedBy => 'Aliyerekodi';

  @override
  String get dispatchTime => 'Muda wa kutuma';

  @override
  String get providerConfirmation => 'Uthibitisho wa kampuni';

  @override
  String get notConfirmed => 'Haijathibitishwa';

  @override
  String get ticketImage => 'Picha ya tiketi';

  @override
  String get attached => 'Imeambatishwa';

  @override
  String get notAttached => 'Haijaambatishwa';

  @override
  String get dispatchNotes => 'Maelezo ya kutuma';

  @override
  String get notRecorded => 'Haijarekodiwa';

  @override
  String at(Object date, Object time) {
    return '$date saa $time';
  }

  @override
  String get noInformationRecorded => 'Hakuna taarifa zilizorekodiwa.';

  @override
  String couldNotLoadRiderDeliveriesForHome(Object errorMessage) {
    return 'Imeshindikana kupakia usafirishaji wa msafirishaji kwenye ukurasa wa mwanzo: $errorMessage';
  }

  @override
  String get loadingActiveDeliveries => 'Inapakia usafirishaji unaoendelea…';

  @override
  String get couldNotLoadActiveDeliveries =>
      'Imeshindikana kupakia usafirishaji unaoendelea.';

  @override
  String get pickupPackageLabel => 'Chukua kifurushi?';

  @override
  String confirmYouHaveCollectedFromTheBranchOnlyTap(Object trackingId) {
    return 'Thibitisha kuwa umechukua $trackingId kutoka tawini. Gusa Chukua baada tu ya kupata kifurushi mkononi.';
  }

  @override
  String get packagePickedUpConfirmDeliveryWhenYouHandIt =>
      'Kifurushi kimechukuliwa. Thibitisha kufikisha utakapokikabidhi.';

  @override
  String get confirmDeliveryLabel => 'Thibitisha kufikisha?';

  @override
  String confirmThatHasBeenHandedOverToTheRecipient(Object trackingId) {
    return 'Thibitisha kuwa $trackingId kimekabidhiwa kwa mpokeaji. Hii itakamilisha usafirishaji.';
  }

  @override
  String get deliveryCompletedNiceWork => 'Usafirishaji umekamilika. Hongera!';

  @override
  String get dropAt => 'Fikisha hapa';

  @override
  String get pickupPackage => 'Chukua kifurushi';

  @override
  String get confirmDelivery => 'Thibitisha kufikisha';

  @override
  String get noActiveDeliveries => 'Hakuna usafirishaji unaoendelea';

  @override
  String get acceptATaskFromTheTasksTabToSee =>
      'Kubali kazi kupitia kichupo cha Kazi ili uione hapa.';

  @override
  String get deliveryAgent => 'Wakala wa usafirishaji';

  @override
  String get tasks => 'Kazi';

  @override
  String get yourTasks => 'Kazi zako';

  @override
  String get totalDelivered => 'Jumla vilivyofikishwa';

  @override
  String get viewActiveDelivery => 'Angalia usafirishaji unaoendelea';

  @override
  String get noTasksYet => 'Bado hakuna kazi';

  @override
  String get newTasksWillAppearHereWhenADeliveryIs =>
      'Kazi mpya zitaonekana hapa utakapopangiwa kifurushi.';

  @override
  String get personalDetails => 'Taarifa binafsi';

  @override
  String get type => 'Aina';

  @override
  String get loadingYourTasks => 'Inapakia kazi zako…';

  @override
  String get couldNotLoadYourTasks => 'Imeshindikana kupakia kazi zako.';

  @override
  String get serviceLabel => 'Huduma:';

  @override
  String get noTasksMatchYourFilter => 'Hakuna kazi zinazolingana na kichujio';

  @override
  String get tryADifferentStatusOrServiceType =>
      'Jaribu hali au aina nyingine ya huduma.';

  @override
  String get acceptThisTask => 'Kubali kazi hii?';

  @override
  String youAreAcceptingToDeliverBeReadyToPick(Object trackingId) {
    return 'Unakubali kufikisha $trackingId. Jiandae kukichukua kutoka tawini.';
  }

  @override
  String get taskAcceptedOpenTheActiveTabToPickIt =>
      'Umekubali kazi. Fungua kichupo cha usafirishaji unaoendelea ili kuchukua kifurushi.';

  @override
  String get accepting => 'Inakubali…';

  @override
  String get acceptTask => 'Kubali kazi';

  @override
  String deliveryLabel(Object service) {
    return 'Usafirishaji: $service';
  }

  @override
  String get navigateToPickup => 'Elekezwa hadi mahali pa kuchukulia';

  @override
  String get pickupLocationNotRecorded => 'Mahali pa kuchukulia hapajarekodiwa';

  @override
  String get dropOff => 'Mahali pa kufikishia';

  @override
  String get navigateToDropOff => 'Elekezwa hadi mahali pa kufikishia';

  @override
  String get destinationNotRecorded => 'Mahali pa kufikishia hapajarekodiwa';

  @override
  String get notes => 'Maelezo';

  @override
  String get pinnedLocation => 'Eneo lililowekwa alama';

  @override
  String get call => 'Piga simu';

  @override
  String get couldNotOpenGoogleMaps => 'Imeshindikana kufungua Google Maps.';

  @override
  String get couldNotOpenTheDialer => 'Imeshindikana kufungua kipiga simu.';

  @override
  String packageLabel(Object quantity) {
    return 'Kifurushi ($quantity)';
  }

  @override
  String atBranchLabel(Object duration) {
    return '$duration tawini';
  }

  @override
  String get thePlayStoreLinkIsUnavailableContactTheAdministrator =>
      'Kiungo cha Play Store hakipatikani. Wasiliana na msimamizi.';

  @override
  String get updateRequired => 'Sasisho linahitajika';

  @override
  String installVersionOrLaterToContinueUsingOds(Object versionNumber) {
    return 'Sakinisha toleo la $versionNumber au jipya zaidi ili uendelee kutumia ODS.';
  }

  @override
  String get updateOnGooglePlay => 'Sasisha kupitia Google Play';

  @override
  String get ownerSignIn => 'Ingia kama mmiliki';

  @override
  String get passwordChangedSuccessfully => 'Nenosiri limebadilishwa.';

  @override
  String get currentPassword => 'Nenosiri la sasa';

  @override
  String get handoverVerification => 'Uthibitisho wa makabidhiano';

  @override
  String get codesAreStoredSecurelySoTheyRemainAvailableAfter =>
      'Misimbo imehifadhiwa kwa usalama ili ibaki kupatikana hata baada ya kuonyesha upya usafirishaji huu. Toa msimbo wa msambazaji wakati wa kuchukua na msimbo wa mpokeaji kabla ya kukabidhi.';

  @override
  String get previousCodesAreNoLongerRecoverableGenerateANew =>
      'Misimbo ya awali haiwezi kupatikana tena. Tengeneza jozi mpya ili ionekane hapa.';

  @override
  String get retrySavedCodeCheck =>
      'Jaribu tena kuangalia misimbo iliyohifadhiwa';

  @override
  String get checkingSavedCodes => 'Inaangalia misimbo iliyohifadhiwa';

  @override
  String get viewGeneratedCodes => 'Angalia misimbo iliyotengenezwa';

  @override
  String get generateReplacementCodes => 'Tengeneza misimbo mbadala';

  @override
  String get generateVerificationCodes => 'Tengeneza misimbo ya uthibitisho';

  @override
  String get managerVerification => 'Uthibitisho wa meneja';

  @override
  String get retryManagerCodeCheck => 'Jaribu tena kuangalia msimbo wa meneja';

  @override
  String get theSavedManagerCodeCannotBeRetrievedAskThe =>
      'Msimbo wa meneja uliohifadhiwa haupatikani. Mwombe msambazaji msimbo mpya wa meneja.';

  @override
  String get noManagerCodeHasBeenGeneratedForThisDelivery =>
      'Bado hakuna msimbo wa meneja kwa usafirishaji huu.';

  @override
  String get managerCode => 'Msimbo wa meneja';

  @override
  String get copyManagerCode => 'Nakili msimbo wa meneja';

  @override
  String get managerCodeCopied => 'Msimbo wa meneja umenakiliwa.';

  @override
  String get manualPaymentPendingApproval =>
      'Malipo ya mkono yanasubiri idhini';

  @override
  String get progress => 'Maendeleo';

  @override
  String get route => 'Njia';

  @override
  String get pickupCoordinates => 'Viwianishi vya mahali pa kuchukulia';

  @override
  String get destinationCoordinates => 'Viwianishi vya mahali pa kufikishia';

  @override
  String branchLabel(Object id) {
    return 'Tawi #$id';
  }

  @override
  String get callDistributor => 'Mpigie msambazaji';

  @override
  String get callPickupContact => 'Mpigie mhusika wa kuchukulia';

  @override
  String get callRecipient => 'Mpigie mpokeaji';

  @override
  String get couldNotOpenThePhoneDialer =>
      'Imeshindikana kufungua kipiga simu.';

  @override
  String get personalPickup => 'Kuchukua mwenyewe';

  @override
  String get recordId => 'Kitambulisho cha rekodi';

  @override
  String get orderIdLabel => 'Namba ya agizo';

  @override
  String get currentStatus => 'Hali ya sasa';

  @override
  String get lastUpdated => 'Ilisasishwa mwisho';

  @override
  String get archived => 'Imehifadhiwa kwenye jalada';

  @override
  String get paymentReview => 'Ukaguzi wa malipo';

  @override
  String get pricingCalculation => 'Kokotoo la bei';

  @override
  String get distance => 'Umbali';

  @override
  String get ratePerKilometre => 'Kiwango kwa kilomita';

  @override
  String get calculatedFee => 'Ada iliyokokotolewa';

  @override
  String get assignedRider => 'Msafirishaji aliyepangiwa';

  @override
  String get assignedAt => 'Muda wa kupangiwa';

  @override
  String get assignmentExpires => 'Mwisho wa mgawo';

  @override
  String get acceptedAt => 'Muda wa kukubali';

  @override
  String get pickedUpAt => 'Muda wa kuchukua';

  @override
  String get deliveredAt => 'Muda wa kufikisha';

  @override
  String get dispatcherId => 'Kitambulisho cha mtumaji';

  @override
  String get dispatchedAt => 'Muda wa kutuma';

  @override
  String get batchId => 'Namba ya fungu';

  @override
  String get batchWindowStarts => 'Mwanzo wa muda wa fungu';

  @override
  String get batchWindowEnds => 'Mwisho wa muda wa fungu';

  @override
  String get assignmentGroup => 'Kundi la mgawo';

  @override
  String get timeAtBranch => 'Muda tawini';

  @override
  String get cancelledAt => 'Muda wa kughairi';

  @override
  String get cancelledByUserId => 'Kitambulisho cha aliyeghairi';

  @override
  String get cancellationReason => 'Sababu ya kughairi';

  @override
  String get assignmentActivity => 'Mgawo na shughuli';

  @override
  String get ticketRecordId => 'Kitambulisho cha rekodi ya tiketi';

  @override
  String managerLabel(Object id) {
    return 'Meneja #$id';
  }

  @override
  String get confirmedByUserId => 'Kitambulisho cha aliyethibitisha';

  @override
  String get attachmentRecorded => 'Kiambatisho kimerekodiwa';

  @override
  String get ticketRecordUpdated => 'Rekodi ya tiketi imesasishwa';

  @override
  String get profileUpdated => 'Wasifu umesasishwa.';

  @override
  String get editProfile => 'Hariri wasifu';

  @override
  String get updateYourNameAndPhoneNumberYourEmailCannot =>
      'Sasisha jina na namba yako ya simu. Barua pepe haiwezi kubadilishwa hapa — wasiliana na huduma kwa wateja ikiwa unahitaji kuibadilisha.';

  @override
  String get odsIsUnderMaintenance => 'ODS inafanyiwa matengenezo';

  @override
  String get checkAgain => 'Angalia tena';

  @override
  String get updateYourNameAndPhoneNumber =>
      'Sasisha jina na namba yako ya simu';

  @override
  String get updateYourSignInPassword => 'Badili nenosiri lako la kuingia';

  @override
  String get appearance => 'Mwonekano';

  @override
  String get chooseHowOdsLooksOnThisDevice =>
      'Chagua jinsi ODS inavyoonekana kwenye kifaa hiki';

  @override
  String get chooseAppearance => 'Chagua mwonekano';

  @override
  String get light => 'Angavu';

  @override
  String get dark => 'Giza';

  @override
  String get systemDefault => 'Tumia mpangilio wa mfumo';

  @override
  String get verificationCodeRequired => 'Msimbo wa uthibitisho unahitajika';

  @override
  String get verifying => 'Inathibitisha…';

  @override
  String get verify => 'Thibitisha';

  @override
  String get showPassword => 'Onyesha nenosiri';

  @override
  String get hidePassword => 'Ficha nenosiri';

  @override
  String builtInPhase(Object phase) {
    return 'Imetengenezwa katika awamu ya $phase.';
  }

  @override
  String get enterAtLeast3CharactersToSearch =>
      'Weka angalau vibambo 3 ili kutafuta.';

  @override
  String get noPlacesFoundTryAnotherName =>
      'Hakuna mahali palipopatikana. Jaribu jina jingine.';

  @override
  String get searchIsUnavailableCheckYourConnectionAndTryAgain =>
      'Utafutaji haupatikani. Angalia muunganisho wako kisha ujaribu tena.';

  @override
  String get couldNotReadSearchResultsPleaseTryAgain =>
      'Imeshindikana kusoma matokeo ya utafutaji. Tafadhali jaribu tena.';

  @override
  String get selectALocationOnTheMap => 'Chagua mahali kwenye ramani.';

  @override
  String get selectLocation => 'Chagua mahali';

  @override
  String get searchByPlaceNameOrTapTheMapMap =>
      'Tafuta kwa jina la mahali au gusa ramani. Taarifa za ramani © wachangiaji wa OpenStreetMap.';

  @override
  String get searchPlaceOrAddress => 'Tafuta mahali au anwani';

  @override
  String get eGKariakooMarket => 'mfano: Soko la Kariakoo';

  @override
  String selected(Object latitude, Object longitude) {
    return 'Umechagua: $latitude, $longitude';
  }

  @override
  String toLabel(Object destination) {
    return 'Kwa $destination';
  }

  @override
  String get toRecipient => 'Kwa mpokeaji';

  @override
  String get toYourLocation => 'Mahali ulipo';

  @override
  String get logOut => 'Toka';

  @override
  String get logOutFromAllDevices => 'Toka kwenye vifaa vyote';

  @override
  String get logOutFromAllDevicesLabel => 'Toka kwenye vifaa vyote?';

  @override
  String get logOutLabel => 'Toka?';

  @override
  String get youWillBeSignedOutOnEveryDeviceWhere =>
      'Utaondolewa kwenye vifaa vyote ulivyoingia. Utahitaji kuingia tena kwenye kila kifaa.';

  @override
  String get youWillNeedToSignInAgainToContinue =>
      'Utahitaji kuingia tena ili kuendelea.';

  @override
  String get feeBreakdown => 'Mchanganuo wa ada';

  @override
  String get busCargoFare => 'Nauli ya basi / mizigo';

  @override
  String get calculatingFee => 'Inakokotoa ada…';

  @override
  String get backToLogin => 'Rudi kuingia';

  @override
  String panel(Object role) {
    return 'Dashibodi ya $role';
  }

  @override
  String get rewardProgress => 'Maendeleo ya zawadi';

  @override
  String tier1Off(Object percent) {
    return 'Daraja la 1 · punguzo la $percent%';
  }

  @override
  String get thisMonthLabel => 'mwezi huu';

  @override
  String get tier2FreeDelivery => 'Daraja la 2 · Usafirishaji bila malipo';

  @override
  String get inRollingWindow => 'katika kipindi kinachohesabiwa';

  @override
  String get availableLabelText => 'INAPATIKANA';

  @override
  String expires(Object date) {
    return 'Muda unaisha $date';
  }

  @override
  String more(Object remaining, Object period) {
    return 'Zimebaki $remaining $period';
  }

  @override
  String get language => 'Lugha';

  @override
  String get kiswahili => 'Kiswahili';

  @override
  String get english => 'English';

  @override
  String get tagline => 'Huduma Bila Umbali';

  @override
  String verificationInstruction(String action, String codeType) {
    String _temp0 = intl.Intl.selectLogic(
      codeType,
      {
        'recipient': 'mpokeaji',
        'other': 'msambazaji',
      },
    );
    String _temp1 = intl.Intl.selectLogic(
      action,
      {
        'deliver': 'kufikisha',
        'release': 'kukabidhi',
        'other': 'kuchukua',
      },
    );
    return 'Weka msimbo wa $_temp0 wa tarakimu 6 ili $_temp1 kifurushi hiki.';
  }

  @override
  String get daily => 'Kila siku';

  @override
  String get weekly => 'Kila wiki';

  @override
  String get biweekly => 'Kila baada ya wiki mbili';

  @override
  String get monthly => 'Kila mwezi';

  @override
  String get fuel => 'Mafuta';

  @override
  String get salary => 'Mshahara';

  @override
  String get rent => 'Kodi';

  @override
  String get utilities => 'Huduma za maji na umeme';

  @override
  String get supplies => 'Vifaa';

  @override
  String get maintenance => 'Matengenezo';

  @override
  String get transportProvider => 'Mtoa huduma ya usafiri';

  @override
  String get network => 'Mtandao';

  @override
  String get success => 'Imefanikiwa';

  @override
  String get error => 'Hitilafu';

  @override
  String availableRiderCount(String trackingId, int count) {
    return '$trackingId · Wasafirishaji wanaopatikana: $count';
  }

  @override
  String branchPackageCount(int count) {
    return 'Vifurushi tawini: $count';
  }

  @override
  String ledgerEntryCount(int count) {
    return 'Rekodi: $count';
  }

  @override
  String createdOn(String date) {
    return 'Iliundwa $date';
  }

  @override
  String get rider => 'Msafirishaji';

  @override
  String riderById(Object id) {
    return 'Msafirishaji #$id';
  }

  @override
  String get dispatcherRole => 'Mtumaji';

  @override
  String get available => 'Zinazopatikana';

  @override
  String get payments => 'Malipo';

  @override
  String orderIdWithValue(Object id) {
    return 'Namba ya agizo: $id';
  }

  @override
  String durationHours(Object hours) {
    return 'saa $hours';
  }

  @override
  String lastRunTime(Object time) {
    return 'Mara ya mwisho: $time';
  }

  @override
  String get busStopName => 'Kituo cha basi';

  @override
  String get otherOption => 'Nyingine';

  @override
  String userCreated(Object role, Object name) {
    return 'Akaunti ya $role imeundwa: $name';
  }

  @override
  String get oneDayAtBranch => 'Siku 1 tawini';

  @override
  String get phoneNumberExample => '0712 345 678';

  @override
  String get resetCodeRetryInstructions =>
      'Subiri dakika 5 kati ya maombi, hadi misimbo 5 ndani ya saa 12. Ukiingiza msimbo usio sahihi mara tano, hutaweza kuweka nenosiri jipya kwa saa 12.';

  @override
  String get enterDeliveryLocation =>
      'Weka mahali ulipo sasa — hapo ndipo msafirishaji atakapokuletea bidhaa.';

  @override
  String manualPaymentRecorded(Object method, Object amount) {
    return 'Malipo yako ya $method ya kiasi cha $amount yamerekodiwa. Meneja wa tawi anahitaji kuyaidhinisha kabla ya usafirishaji kuendelea.';
  }

  @override
  String recordManualPaymentPrompt(Object amount) {
    return 'Rekodi malipo ya mkono ya $amount kwa usafirishaji huu. Meneja wa tawi atayaidhinisha baada ya kuthibitisha kuwa yamepokelewa.';
  }

  @override
  String get regionalPricingExplanation =>
      'Ada ya kawaida ya ODS ni TZS 2,000. Ada ya chini na jinsi ya kuzungushia huathiri kiasi cha mwisho. Nauli hulipwa kando kwa kampuni ya basi/mizigo nje ya programu.';

  @override
  String confirmArrivalInstructions(Object trackingId, Object destination) {
    return 'Thibitisha tu baada ya mpokeaji au kampuni ya basi/mizigo kukiri kuwa $trackingId kimefika $destination.';
  }

  @override
  String riderAssignmentConfirmation(Object riderName) {
    return 'Amepangiwa $riderName. Msafirishaji anaweza kukubali kupitia Kazi.';
  }

  @override
  String riderReassignmentExplanation(Object riderName) {
    return 'Kwa sasa amepangiwa $riderName. Unaweza kubadili kwa sababu msafirishaji bado hajakubali.';
  }

  @override
  String resetCodeSentExplanation(Object email) {
    return 'Ikiwa kuna akaunti yenye $email, msimbo utatumwa kwenye simu iliyosajiliwa. Unaweza kuchukua dakika chache kufika. Ikiwa uliomba msimbo ndani ya dakika 5 zilizopita, tumia huo.';
  }

  @override
  String get maintenanceExplanation =>
      'Tunajitahidi kurejesha huduma. Tafadhali angalia tena baadaye. Mmiliki pekee ndiye anayeweza kuingia wakati wa matengenezo.';

  @override
  String get january => 'Januari';

  @override
  String get february => 'Februari';

  @override
  String get march => 'Machi';

  @override
  String get april => 'Aprili';

  @override
  String get may => 'Mei';

  @override
  String get june => 'Juni';

  @override
  String get july => 'Julai';

  @override
  String get august => 'Agosti';

  @override
  String get september => 'Septemba';

  @override
  String get october => 'Oktoba';

  @override
  String get november => 'Novemba';

  @override
  String get december => 'Desemba';

  @override
  String confirmUserAction(Object action, Object name) {
    return '$action $name?';
  }

  @override
  String get januaryShort => 'Jan';

  @override
  String get februaryShort => 'Feb';

  @override
  String get marchShort => 'Mac';

  @override
  String get aprilShort => 'Apr';

  @override
  String get mayShort => 'Mei';

  @override
  String get juneShort => 'Jun';

  @override
  String get julyShort => 'Jul';

  @override
  String get augustShort => 'Ago';

  @override
  String get septemberShort => 'Sep';

  @override
  String get octoberShort => 'Okt';

  @override
  String get novemberShort => 'Nov';

  @override
  String get decemberShort => 'Des';

  @override
  String get selectDeliveries => 'Chagua';

  @override
  String get selectAll => 'Chagua zote';

  @override
  String get deselectAll => 'Ondoa uchaguzi wote';

  @override
  String selectedDeliveries(Object count) {
    return '$count zimechaguliwa';
  }

  @override
  String get selectAtLeastOneDelivery =>
      'Chagua angalau usafirishaji mmoja wa kuagiza.';

  @override
  String get exportSharePdf => 'Toa na shiriki PDF';

  @override
  String get preparingPdf => 'Inaandaa PDF…';

  @override
  String get couldNotExportPdf =>
      'Imeshindwa kutengeneza PDF. Tafadhali jaribu tena.';

  @override
  String get dispatchManifest => 'Orodha ya usafirishaji mikoani';

  @override
  String generatedOn(Object date) {
    return 'Imetengenezwa $date';
  }

  @override
  String deliveriesCount(Object count) {
    return 'Usafirishaji $count';
  }

  @override
  String get manifestSummary => 'Muhtasari';

  @override
  String get itemsColumn => 'Bidhaa';

  @override
  String get onlinePayment => 'Malipo mtandaoni';

  @override
  String get customPaymentMethods => 'Njia maalum za malipo';

  @override
  String get chooseWhichPaymentMethodsAreAvailableWhenRecording =>
      'Chagua njia za malipo zinazopatikana wakati wa kurekodi malipo.';

  @override
  String get system => 'Mfumo';

  @override
  String get addPaymentMethod => 'Ongeza njia ya malipo';

  @override
  String get editPaymentMethod => 'Hariri njia ya malipo';

  @override
  String get delete => 'Futa';

  @override
  String get deletePaymentMethodTitle => 'Futa njia ya malipo?';

  @override
  String get thisPaymentMethodWillBePermanentlyRemoved =>
      'Njia hii ya malipo itafutwa kabisa.';

  @override
  String get paymentMethodNameHint => 'mf. Uhamisho wa benki, Lipa namba';

  @override
  String get paymentNumber => 'Nambari ya malipo';

  @override
  String get paymentNumberHint =>
      'mf. 0754 123 456, Lipa namba, akaunti ya benki';

  @override
  String get paymentName => 'Jina lililosajiliwa';

  @override
  String get paymentNameHint => 'mf. ODS Logistics Ltd, John Doe';

  @override
  String get descriptionOptional => 'Maelezo (hiari)';

  @override
  String get paymentMethodNameIsRequired =>
      'Jina la njia ya malipo linahitajika.';

  @override
  String get paymentMethodAdded => 'Njia ya malipo imeongezwa.';

  @override
  String get paymentMethodUpdated => 'Njia ya malipo imesasishwa.';

  @override
  String get paymentMethodDeleted => 'Njia ya malipo imefutwa.';

  @override
  String get couldNotLoadPaymentMethods =>
      'Imeshindikana kupakia njia za malipo.';

  @override
  String get noCustomPaymentMethodsYet => 'Hakuna njia maalum za malipo bado.';

  @override
  String get waysToPayForDeliveries =>
      'Njia unazoweza kutumia kulipia usafirishaji wako.';

  @override
  String get payTo => 'Lipa kwa';

  @override
  String get online => 'Mtandaoni';

  @override
  String get noPaymentMethodsAvailable =>
      'Hakuna njia za malipo zinazopatikana bado.';

  @override
  String get partialPayment => 'Malipo ya Sehemu';

  @override
  String get paymentRejectedBadge => 'Malipo Yamekataliwa';

  @override
  String get orderTotal => 'Jumla ya oda';

  @override
  String get totalPaid => 'Jumla Iliyolipwa';

  @override
  String get paymentHistory => 'Historia ya Malipo';

  @override
  String get alreadyPaid => 'Imelipwa';

  @override
  String get remainingDue => 'Iliyobaki';

  @override
  String get approvePartialPayment => 'Idhinisha Malipo ya Sehemu';

  @override
  String get confirmPartialPayment => 'Thibitisha Malipo ya Sehemu';

  @override
  String get partialApprovalNotice =>
      'Uidhinishaji huu unarekodi malipo ya sehemu. Oda itaendelea kusubiri malipo.';
}
