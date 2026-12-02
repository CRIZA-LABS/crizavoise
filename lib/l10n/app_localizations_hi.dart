// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'इनवॉइसो';

  @override
  String get actionSave => 'सहेजें';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionSkip => 'छोड़ें';

  @override
  String get actionNext => 'अगला';

  @override
  String get actionBack => 'पीछे';

  @override
  String get actionGetStarted => 'शुरू करें';

  @override
  String get commonLanguage => 'भाषा';

  @override
  String get commonBeta => 'बीटा';

  @override
  String get commonSystemDefault => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get commonTheme => 'थीम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get onboardingStepCompanyTitle => 'कंपनी';

  @override
  String get onboardingStepCompanySubtitle => 'अपने व्यवसाय के बारे में बताएं';

  @override
  String get onboardingStepInvoiceTitle => 'इनवॉइस सेटिंग्स';

  @override
  String get onboardingStepInvoiceSubtitle => 'अपने इनवॉइस की सेटिंग करें';

  @override
  String get onboardingStepPurchaseBillsTitle => 'खरीद बिल और आपूर्तिकर्ता';

  @override
  String get onboardingStepPurchaseBillsSubtitle =>
      'आपूर्तिकर्ता बिल और स्टॉक खरीद ट्रैक करें (वैकल्पिक)';

  @override
  String get onboardingStepAppearanceTitle => 'इनवॉइस स्वरूप';

  @override
  String get onboardingStepAppearanceSubtitle => 'पेज साइज़ और टेम्पलेट चुनें';

  @override
  String get onboardingStepDoneTitle => 'सब तैयार';

  @override
  String get onboardingCompanyNameLabel => 'कंपनी का नाम';

  @override
  String get onboardingCountryLabel => 'देश';

  @override
  String get onboardingLogoLabel => 'कंपनी लोगो';

  @override
  String get onboardingCurrencyLabel => 'मुद्रा';

  @override
  String get onboardingDateFormatLabel => 'तारीख़ प्रारूप';

  @override
  String get onboardingInvoiceStartingNumberLabel => 'इनवॉइस प्रारंभ संख्या';

  @override
  String get onboardingLeadingZerosLabel => 'अग्रणी शून्य';

  @override
  String get onboardingLeadingZerosSubtitle =>
      'इनवॉइस नंबर को 8 अंकों तक पैड करें (जैसे 00000007)';

  @override
  String get onboardingDefaultTaxRateLabel => 'डिफ़ॉल्ट टैक्स दर (%)';

  @override
  String get onboardingEnablePurchaseBillsSuppliersLabel =>
      'खरीद बिल और आपूर्तिकर्ता सक्षम करें';

  @override
  String get onboardingEnablePurchaseBillsSuppliersSubtitle =>
      'डैशबोर्ड मेनू में खरीद बिल और आपूर्तिकर्ता जोड़ता है। आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get onboardingPageSizeLabel => 'पेज साइज़';

  @override
  String get onboardingTemplateLabel => 'इनवॉइस टेम्पलेट';

  @override
  String get onboardingDoneHeadline => 'सब तैयार है!';

  @override
  String get onboardingDoneBody =>
      'आपकी कंपनी, इनवॉइस और टेम्पलेट का विवरण सहेजा जा चुका है। आप इन्हें बाद में सेटिंग्स से बदल सकते हैं।';

  @override
  String get splashInitErrorTitle => 'आरंभीकरण त्रुटि';

  @override
  String splashInitErrorMessage(String error) {
    return 'डेटाबेस आरंभ करने में विफल।\n\n$error';
  }

  @override
  String get actionRetry => 'पुनः प्रयास करें';

  @override
  String get splashInitializingMessage => 'ऐप आरंभ हो रहा है...';

  @override
  String get testGateNoInternetTitle =>
      'टेस्ट इंस्टॉलर को सत्यापन के लिए इंटरनेट एक्सेस चाहिए।';

  @override
  String get testGateExpiredTitle => 'यह टेस्ट बिल्ड समाप्त हो चुका है।';

  @override
  String get testGateNoInternetSubtitle =>
      'इंटरनेट से जुड़ें और पुनः प्रयास करें।';

  @override
  String testGateExpiredSubtitle(String email) {
    return 'सहायता से संपर्क करें: $email';
  }

  @override
  String get dashboardSessionExpiredMessage =>
      'निष्क्रियता के कारण सत्र समाप्त हो गया।';

  @override
  String get dashboardUnknownTabLabel => 'अज्ञात टैब';

  @override
  String dashboardInvoiceLayoutTooltip(String layout) {
    return 'इनवॉइस लेआउट: $layout — जानकारी के लिए टैप करें';
  }

  @override
  String get dashboardLayoutNew => 'नया';

  @override
  String get dashboardLayoutClassic => 'क्लासिक';

  @override
  String get dashboardInvoiceLayoutDialogTitle => 'इनवॉइस लेआउट';

  @override
  String dashboardInvoiceLayoutDialogBody(String layout) {
    return 'आप $layout \"नया इनवॉइस\" लेआउट उपयोग कर रहे हैं। आप इसे सेटिंग्स > एक्सेसिबिलिटी से बदल सकते हैं। ध्यान दें: बीच में बदलने से इस फ़ॉर्म के असहेजे बदलाव हट जाएंगे।';
  }

  @override
  String get actionClose => 'बंद करें';

  @override
  String get dashboardOpenSettingsAction => 'सेटिंग्स खोलें';

  @override
  String get dashboardCollapseSidebarTooltip => 'साइडबार संक्षिप्त करें';

  @override
  String get dashboardExpandSidebarTooltip => 'साइडबार विस्तृत करें';

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navNewInvoice => 'नया इनवॉइस';

  @override
  String get navInvoices => 'इनवॉइस';

  @override
  String get navServices => 'नकद विनिमय सेवाएँ';

  @override
  String get navQuotations => 'कोटेशन';

  @override
  String get navReceipts => 'रसीदें';

  @override
  String get navCreditNotes => 'क्रेडिट नोट';

  @override
  String get navDebitNotes => 'डेबिट नोट';

  @override
  String get navCustomers => 'ग्राहक';

  @override
  String get navProducts => 'उत्पाद';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navPurchaseBills => 'खरीद बिल';

  @override
  String get navSuppliers => 'आपूर्तिकर्ता';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get dashboardRoleAdmin => 'एडमिन';

  @override
  String get dashboardRoleUser => 'उपयोगकर्ता';

  @override
  String get dashboardSupportTooltip => 'सहायता';

  @override
  String get dashboardLogoutTooltip => 'लॉगआउट';

  @override
  String get dashboardTestBuildBadge => 'टेस्ट बिल्ड';

  @override
  String get dashboardTestBadgeShort => 'टेस्ट';

  @override
  String get dashboardKeyboardShortcutsTitle => 'कीबोर्ड शॉर्टकट';

  @override
  String get dashboardShortcutsBannerTitle => 'नया: कीबोर्ड शॉर्टकट';

  @override
  String get dashboardShortcutsBannerSubtitle =>
      'नए इनवॉइस के लिए Ctrl+Q, सहेजने के लिए Ctrl+S, और भी बहुत कुछ।';

  @override
  String get dashboardPurchaseBannerTitle => 'नया: खरीद बिल और आपूर्तिकर्ता';

  @override
  String get dashboardPurchaseBannerSubtitle =>
      'आपूर्तिकर्ता बिल दर्ज करें, स्टॉक अपने आप अपडेट करें, और हर आपूर्तिकर्ता का बकाया ट्रैक करें।';

  @override
  String get dashboardPurchaseBannerAction => 'चालू करें';

  @override
  String get dashboardViewAllAction => 'सभी देखें';

  @override
  String get dashboardLayoutBannerTitle => 'नया: कई डैशबोर्ड लेआउट';

  @override
  String get dashboardLayoutBannerSubtitle =>
      'ऊपर-दाईं ओर ग्रिड आइकन का उपयोग करके डिफ़ॉल्ट, क्लासिक, बेंटो और सिंपल फीड के बीच स्विच करें।';

  @override
  String get actionGotIt => 'समझ गया';

  @override
  String get dashboardThemeBannerTitle => 'नया: डार्क मोड';

  @override
  String get dashboardThemeBannerSubtitle =>
      'हम इसे अभी और बेहतर बना रहे हैं — सेटिंग्स > कंपनी जानकारी से इसे चालू करें और बताएं कि क्या ठीक नहीं लग रहा।';

  @override
  String dashboardSupportBannerTitle(String count) {
    return 'आपने $count इनवॉइस बनाए हैं!';
  }

  @override
  String get dashboardSupportBannerReviewSubtitle =>
      'CrizaVoise पसंद आ रहा है? हमें बताइए क्या अच्छा है और क्या नहीं।';

  @override
  String get dashboardSupportBannerSupportSubtitle =>
      'लगता है CrizaVoise आपके काम का हिस्सा बन गया है। कोई सवाल या सुझाव? हमें आपसे सुनकर खुशी होगी।';

  @override
  String get dashboardReviewAction => 'राय दें';

  @override
  String get dashboardSupportAction => 'संपर्क करें';

  @override
  String get dashboardOverviewTitle => 'डैशबोर्ड अवलोकन';

  @override
  String get actionRefresh => 'रीफ्रेश करें';

  @override
  String get helpSearchTooltip => 'Search Help & Settings';

  @override
  String dashboardOutOfStockCountLabel(int count) {
    return '$count स्टॉक में नहीं';
  }

  @override
  String get dashboardRevenueCollectedLabel => 'प्राप्त राजस्व';

  @override
  String get dashboardOutstandingLabel => 'बकाया';

  @override
  String dashboardOverdueCountLabel(int count) {
    return '$count अतिदेय';
  }

  @override
  String get dashboardRecentInvoicesTitle => 'हाल के दस्तावेज़';

  @override
  String get dashboardLastFiveInvoicesLabel => 'पिछले 5 दस्तावेज़';

  @override
  String get dashboardColDocumentNo => 'दस्तावेज़ सं.';

  @override
  String get dashboardColType => 'प्रकार';

  @override
  String get dashboardNoInvoicesYetTitle => 'अभी तक कोई इनवॉइस नहीं';

  @override
  String get dashboardNoInvoicesYetSubtitle =>
      'यहाँ देखने के लिए अपना पहला इनवॉइस बनाएं';

  @override
  String get actionView => 'देखें';

  @override
  String get actionEdit => 'संपादित करें';

  @override
  String get actionDuplicate => 'डुप्लिकेट करें';

  @override
  String get actionPdfPreview => 'PDF पूर्वावलोकन';

  @override
  String get actionDownloadPdf => 'PDF डाउनलोड करें';

  @override
  String get actionPrint => 'प्रिंट करें';

  @override
  String get actionPayment => 'भुगतान';

  @override
  String get actionDelete => 'हटाएं';

  @override
  String get actionRecordPayment => 'भुगतान दर्ज करें';

  @override
  String dashboardDueDateLabel(String date) {
    return 'देय: $date';
  }

  @override
  String get labelInvoice => 'इनवॉइस';

  @override
  String get labelQuotation => 'कोटेशन';

  @override
  String get labelReceipt => 'रसीद';

  @override
  String dashboardWelcomeBackMessage(String username) {
    return 'वापसी पर स्वागत है, $username';
  }

  @override
  String get dashboardBusinessGlanceSubtitle =>
      'यहाँ आपके व्यवसाय की एक झलक है';

  @override
  String get dashboardDueSoonTitle => 'जल्द देय';

  @override
  String dashboardInvoiceCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनवॉइस',
      one: '1 इनवॉइस',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTodayTomorrowLabel => 'आज और कल';

  @override
  String get dashboardDueTodayBadge => 'आज देय';

  @override
  String get dashboardDueTomorrowBadge => 'कल देय';

  @override
  String get dashboardOverdueSectionTitle => 'अतिदेय';

  @override
  String get dashboardOldestFirstLabel => 'सबसे पुराना पहले';

  @override
  String dashboardDaysOverdueLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन से अतिदेय',
      one: '1 दिन से अतिदेय',
    );
    return '$_temp0';
  }

  @override
  String get dashboardNewStockQuantityLabel => 'नई स्टॉक मात्रा';

  @override
  String get actionUpdate => 'अपडेट करें';

  @override
  String get labelService => 'सेवा';

  @override
  String get labelProduct => 'उत्पाद';

  @override
  String dashboardStockLabel(int count) {
    return 'स्टॉक: $count';
  }

  @override
  String get actionUpdateStock => 'स्टॉक अपडेट करें';

  @override
  String get paymentStatusPaid => 'भुगतान किया गया';

  @override
  String get paymentStatusPartial => 'आंशिक';

  @override
  String get paymentStatusUnpaid => 'अवैतनिक';

  @override
  String get dashboardDuplicateInvoiceTitle => 'इनवॉइस डुप्लिकेट करें';

  @override
  String dashboardDuplicateInvoiceBody(String number, String customerName) {
    return 'इनवॉइस #$number\n($customerName) की प्रतिलिपि इस रूप में बनाएं:';
  }

  @override
  String get dashboardDeleteInvoiceTitle => 'इनवॉइस हटाएं';

  @override
  String dashboardDeleteInvoiceBody(String number) {
    return 'क्या आप वाकई इनवॉइस #$number हटाना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।';
  }

  @override
  String get dashboardLayoutTooltip => 'डैशबोर्ड लेआउट';

  @override
  String get dashboardLayoutDefaultTitle => 'डिफ़ॉल्ट';

  @override
  String get dashboardLayoutDefaultSubtitle => 'मूल लेआउट';

  @override
  String get dashboardLayoutClassicSubtitle => 'चार्ट + KPI ग्रिड';

  @override
  String get dashboardLayoutBentoTitle => 'बेंटो';

  @override
  String get dashboardLayoutBentoSubtitle => 'मुख्य चार्ट + कार्ड ग्रिड';

  @override
  String get dashboardLayoutSimpleTitle => 'सिंपल फीड';

  @override
  String get dashboardLayoutSimpleSubtitle => 'साफ़ सूची दृश्य';

  @override
  String get dashboardTotalInvoicesLabel => 'कुल इनवॉइस';

  @override
  String get dashboardRevenueLast6MonthsTitle => 'राजस्व — पिछले 6 महीने';

  @override
  String get dashboardNoPaymentDataYetLabel => 'अभी तक भुगतान डेटा नहीं';

  @override
  String get dashboardFinancialOverviewTitle => 'वित्तीय अवलोकन';

  @override
  String get dashboardCollectedLabel => 'प्राप्त';

  @override
  String dashboardInvoiceCountOverdueLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count इनवॉइस अतिदेय',
      one: '1 इनवॉइस अतिदेय',
    );
    return '$_temp0';
  }

  @override
  String dashboardLastNLabel(int n) {
    return 'पिछले $n';
  }

  @override
  String get labelCustomer => 'ग्राहक';

  @override
  String get labelAmount => 'राशि';

  @override
  String get dashboardZeroLeftLabel => '0 बचे';

  @override
  String get labelStock => 'स्टॉक';

  @override
  String get actionPay => 'भुगतान करें';

  @override
  String get dashboardQuickActionsTitle => 'त्वरित कार्रवाइयां';

  @override
  String get dashboardPdfActionsTooltip => 'PDF कार्रवाइयां';

  @override
  String get dashboardActionsTooltip => 'कार्रवाइयां';

  @override
  String get dashboardTopCustomersTitle => 'शीर्ष ग्राहक';

  @override
  String get dashboardTopProductsTitle => 'शीर्ष उत्पाद';

  @override
  String dashboardUnitsLabel(String qty) {
    return '$qty इकाइयां';
  }

  @override
  String get dashboardBetaBadge => 'बीटा';

  @override
  String get dashboardOutOfStockSectionTitle => 'स्टॉक खत्म';

  @override
  String dashboardItemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वस्तुएं',
      one: '1 वस्तु',
    );
    return '$_temp0';
  }

  @override
  String get dashboardTapToRestockLabel => 'पुनः स्टॉक करने के लिए टैप करें';

  @override
  String get createInvoiceUnsavedChangesTitle => 'असहेजे परिवर्तन';

  @override
  String get createInvoiceUnsavedChangesMessage =>
      'इस इनवॉइस में असहेजे परिवर्तन हैं। बाहर जाने से पहले सहेजें?';

  @override
  String get createInvoiceKeepEditingButton => 'संपादन जारी रखें';

  @override
  String get actionDiscard => 'छोड़ दें';

  @override
  String createInvoiceErrorLoadingDataMessage(String e) {
    return 'डेटा लोड करने में त्रुटि: $e';
  }

  @override
  String get createInvoiceInsufficientStockTitle => 'अपर्याप्त स्टॉक';

  @override
  String createInvoiceInsufficientStockMessage(int stock, double qty) {
    return 'केवल $stock इकाई(यां) उपलब्ध हैं। फिर भी $qty जोड़ें?';
  }

  @override
  String get createInvoiceAddAnywayButton => 'फिर भी जोड़ें';

  @override
  String get createInvoiceOutOfStockTitle => 'स्टॉक में नहीं';

  @override
  String createInvoiceOutOfStockMessage(String name) {
    return '$name स्टॉक में नहीं है। फिर भी जोड़ें?';
  }

  @override
  String get createInvoiceUnlimitedStockLabel => 'असीमित स्टॉक';

  @override
  String createInvoiceAvailableStockLabel(int stock) {
    return 'उपलब्ध स्टॉक: $stock';
  }

  @override
  String get fieldDiscountLabel => 'छूट';

  @override
  String get fieldUnitPriceOverrideLabel => 'इकाई मूल्य (ओवरराइड)';

  @override
  String get fieldExtraCostLabel => 'अतिरिक्त लागत (वैकल्पिक)';

  @override
  String get fieldInsertAtPositionLabel => 'इस स्थिति पर जोड़ें';

  @override
  String get actionAdd => 'जोड़ें';

  @override
  String get createInvoiceProductAlreadyAddedMessage =>
      'यह उत्पाद पहले से जोड़ा जा चुका है';

  @override
  String get createInvoiceCustomerNameRequiredMessage =>
      'कृपया ग्राहक का नाम दर्ज करें';

  @override
  String get createInvoiceAtLeastOneItemRequiredMessage =>
      'कृपया कम से कम एक आइटम जोड़ें';

  @override
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक बनाया गया!';
  }

  @override
  String createInvoiceErrorCreatingMessage(String e) {
    return 'इनवॉइस बनाने में त्रुटि: $e';
  }

  @override
  String get createInvoiceEditItemTitle => 'आइटम संपादित करें';

  @override
  String get createInvoiceCustomItemTitle => 'कस्टम आइटम';

  @override
  String get fieldItemNameLabel => 'आइटम का नाम';

  @override
  String get fieldAliasForPdfLabel => 'उपनाम (PDF के लिए)';

  @override
  String get fieldUnitPriceLabel => 'इकाई मूल्य';

  @override
  String get fieldRateLabel => 'दर';

  @override
  String get fieldTaxRateLabel => 'टैक्स दर (%)';

  @override
  String get fieldPriceIncludesTaxLabel => 'मूल्य में टैक्स शामिल है';

  @override
  String get createInvoicePhoneAlreadyInUseTitle =>
      'फ़ोन नंबर पहले से उपयोग में है';

  @override
  String createInvoicePhoneAlreadyInUseMessage(String ownerName) {
    return 'यह फ़ोन नंबर \"$ownerName\" का है।\n\nइस ग्राहक को ऐसे फ़ोन नंबर से सहेजा नहीं जा सकता जो पहले से किसी और का है।';
  }

  @override
  String get actionOk => 'ठीक है';

  @override
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage =>
      'सहेजने से पहले कृपया ग्राहक का नाम दर्ज करें';

  @override
  String get createInvoicePhoneChangedTitle => 'फ़ोन नंबर बदला गया';

  @override
  String createInvoicePhoneChangedMessage(String name) {
    return '\"$name\" का फ़ोन नंबर बदल गया है।\n\nक्या उनका मौजूदा रिकॉर्ड अपडेट करें, या इसे नए ग्राहक के रूप में सहेजें?';
  }

  @override
  String get createInvoiceSaveAsNewButton => 'नए के रूप में सहेजें';

  @override
  String get createInvoiceUpdateExistingButton => 'मौजूदा अपडेट करें';

  @override
  String createInvoiceCustomerUpdatedMessage(String name) {
    return '$name ग्राहक सूची में अपडेट किया गया';
  }

  @override
  String get createInvoiceCustomerAlreadyExistsTitle =>
      'ग्राहक पहले से मौजूद है';

  @override
  String createInvoiceCustomerAlreadyExistsMessage(String name) {
    return '\"$name\" इस फ़ोन नंबर के साथ पहले से सहेजा गया है।\n\nक्या उनका मौजूदा विवरण उपयोग करें, या वर्तमान जानकारी से रिकॉर्ड अपडेट करें?';
  }

  @override
  String get createInvoiceUseExistingButton => 'मौजूदा उपयोग करें';

  @override
  String createInvoiceUsingExistingCustomerMessage(String name) {
    return 'मौजूदा ग्राहक \"$name\" का उपयोग किया जा रहा है';
  }

  @override
  String createInvoiceCustomerSavedMessage(String name) {
    return '$name ग्राहक सूची में सहेजा गया';
  }

  @override
  String get createInvoiceCustomerRecordGoneMessage =>
      'ग्राहक रिकॉर्ड अब मौजूद नहीं है';

  @override
  String get createInvoiceCustomerRefreshedMessage =>
      'ग्राहक विवरण ताज़ा किया गया';

  @override
  String get fieldLabelLabel => 'लेबल';

  @override
  String get hintLabelExample => 'जैसे शिपिंग';

  @override
  String get tooltipRemove => 'हटाएं';

  @override
  String get createInvoiceAddRowButton => 'पंक्ति जोड़ें';

  @override
  String get fieldDiscountPerUnitLabel => 'प्रति इकाई छूट';

  @override
  String get createInvoiceDiscountPerUnitFormulaOn => '(मूल्य − छूट) × मात्रा';

  @override
  String get createInvoiceDiscountPerUnitFormulaOff => '(मूल्य × मात्रा) − छूट';

  @override
  String get createInvoicePrevBalanceShortLabel => 'पिछला शेष';

  @override
  String get createInvoicePreviousBalanceDueLabel => 'पिछला बकाया शेष';

  @override
  String get createInvoicePaymentSectionLabel => 'भुगतान';

  @override
  String get createInvoiceBalanceDueLabel => 'शेष देय राशि';

  @override
  String createInvoicePaymentNotRecordedMessage(String error) {
    return 'इनवॉइस सहेजा गया, लेकिन भुगतान दर्ज नहीं हुआ: $error. इसे इनवॉइस सूची से जोड़ें।';
  }

  @override
  String get createInvoiceDueShortLabel => 'बकाया';

  @override
  String get createInvoiceTotalDueLabel => 'कुल बकाया';

  @override
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक अपडेट किया गया!';
  }

  @override
  String createInvoiceTotalBelowPaidMessage(String paid) {
    return 'नया कुल पहले से भुगतान किए गए $paid से कम है। पहले भुगतान लागू करें में भुगतान हटाएँ, या कुल को इस राशि के बराबर या अधिक रखें।';
  }

  @override
  String createInvoiceErrorUpdatingMessage(String e) {
    return 'इनवॉइस अपडेट करने में त्रुटि: $e';
  }

  @override
  String createInvoiceCreatedHeadline(String invoiceTypeLabel) {
    return '$invoiceTypeLabel सफलतापूर्वक बनाया गया!';
  }

  @override
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber) {
    return '$invoiceTypeLabel आईडी: $invoiceNumber';
  }

  @override
  String get createInvoiceViewDetailsLabel => 'विवरण देखें';

  @override
  String get createInvoicePreviewPdfLabel => 'PDF पूर्वावलोकन';

  @override
  String get createInvoicePreviewPdfTooltip => 'PDF पूर्वावलोकन (Ctrl+O)';

  @override
  String get createInvoicePrintPdfLabel => 'PDF प्रिंट करें';

  @override
  String get createInvoicePrintPdfTooltip => 'PDF प्रिंट करें (Ctrl+P)';

  @override
  String get actionDismiss => 'खारिज करें';

  @override
  String get createInvoiceCreateNewInvoiceButton => 'नया इनवॉइस बनाएं';

  @override
  String createInvoiceAppBarTitle(String invoiceTypeLabel) {
    return 'नया $invoiceTypeLabel बनाएं';
  }

  @override
  String get commonLoadingDataMessage => 'डेटा लोड हो रहा है...';

  @override
  String get createInvoiceAddItemBeforeCreatingMessage =>
      'इनवॉइस बनाने से पहले कम से कम एक आइटम जोड़ें।';

  @override
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel) {
    return '$invoiceTypeLabel बनाया गया';
  }

  @override
  String createInvoiceEditTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel संपादित करें';
  }

  @override
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel) {
    return '$invoiceTypeLabel के रूप में डुप्लिकेट करें';
  }

  @override
  String get createInvoiceNewShortLabel => 'नया';

  @override
  String get createInvoiceNewInvoiceShortcutLabel => 'नया इनवॉइस';

  @override
  String get createInvoiceSavingEllipsisLabel => 'सहेजा जा रहा है...';

  @override
  String get createInvoiceSaveCustomerLabel => 'ग्राहक सहेजें';

  @override
  String get createInvoiceSelectExistingCustomerButton => 'मौजूदा में से चुनें';

  @override
  String get createInvoiceRefreshCustomerTooltip =>
      'सहेजे गए ग्राहक से ताज़ा करें';

  @override
  String get createInvoiceClearCustomerTooltip => 'ग्राहक चयन साफ़ करें';

  @override
  String get fieldCustomerNameRequiredLabel => 'ग्राहक का नाम *';

  @override
  String get fieldBusinessNameLabel => 'व्यवसाय का नाम';

  @override
  String get fieldPhoneLabel => 'फ़ोन';

  @override
  String get fieldGstinVatLabel => 'जीएसटीआईएन / वैट';

  @override
  String get fieldEmailLabel => 'ईमेल';

  @override
  String get fieldAddressLabel => 'पता';

  @override
  String get tooltipEditInLargerView => 'बड़े दृश्य में संपादित करें';

  @override
  String get createInvoiceChooseCustomerTitle => 'ग्राहक चुनें';

  @override
  String get createInvoiceSearchCustomerLabel => 'ग्राहक खोजें';

  @override
  String get createInvoiceNoCustomersFoundMessage => 'कोई ग्राहक नहीं मिला';

  @override
  String createInvoiceDetailsHeading(String invoiceTypeLabel) {
    return '$invoiceTypeLabel विवरण';
  }

  @override
  String get createInvoiceTypeFieldLabel => 'इनवॉइस प्रकार';

  @override
  String get createInvoiceTypeLockedHelperText =>
      'बनने के बाद प्रकार बदला नहीं जा सकता';

  @override
  String get createInvoiceOrderDateLabel => 'ऑर्डर तिथि';

  @override
  String get createInvoiceOrderTimeLabel => 'ऑर्डर समय';

  @override
  String get createInvoiceDueDateLabel => 'देय तिथि';

  @override
  String get createInvoiceGstTitleLabel => 'जीएसटी शीर्षक';

  @override
  String get createInvoiceTaxTitleLabel => 'टैक्स शीर्षक';

  @override
  String get gstTitleTaxInvoiceLabel => 'कर चालान';

  @override
  String get gstTitleBillOfSupplyLabel => 'आपूर्ति बिल';

  @override
  String get gstTitleInvoiceCumBillLabel => 'इनवॉइस-सह-आपूर्ति बिल';

  @override
  String get gstTitleCashBillLabel => 'Cash Bill';

  @override
  String get gstTitleCreditNoteLabel => 'क्रेडिट नोट';

  @override
  String get gstTitleDebitNoteLabel => 'डेबिट नोट';

  @override
  String get gstTitleRevisedInvoiceLabel => 'संशोधित इनवॉइस';

  @override
  String get createInvoiceSearchProductLabel =>
      'नाम या क्विक कोड से खोजें और जोड़ें';

  @override
  String get createInvoiceCustomItemButton => 'कस्टम आइटम';

  @override
  String get createInvoiceNoProductsFoundMessage => 'कोई उत्पाद नहीं मिला';

  @override
  String createInvoiceItemAlreadyInProductListMessage(String name) {
    return '\"$name\" पहले से उत्पाद सूची में मौजूद है';
  }

  @override
  String createInvoiceProductSavedMessage(String name) {
    return '$name उत्पाद सूची में सहेजा गया';
  }

  @override
  String get createInvoiceSaveToProductListTooltip => 'उत्पाद सूची में सहेजें';

  @override
  String get tooltipEditItem => 'आइटम संपादित करें';

  @override
  String get tooltipRemoveItem => 'आइटम हटाएं';

  @override
  String get createInvoiceNoItemsAddedMessage =>
      'अभी तक कोई आइटम नहीं जोड़ा गया';

  @override
  String get createInvoiceSearchHintMessage => 'नीचे खोजें या Ctrl+F दबाएं';

  @override
  String get createInvoiceDiscountFieldLabel => 'इनवॉइस छूट';

  @override
  String get discountTypeAmountShortLabel => 'राशि';

  @override
  String get createInvoiceNotesOptionalLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get createInvoiceNotesHint => 'भुगतान शर्तें, धन्यवाद संदेश…';

  @override
  String get createInvoiceNotesTitle => 'नोट्स';

  @override
  String get createInvoiceHideNumberInPdfLabel => 'PDF में इनवॉइस नंबर छिपाएं';

  @override
  String get createInvoiceCustomNumberLabel => 'कस्टम नंबर (वैकल्पिक)';

  @override
  String get createInvoiceCustomNumberHint =>
      'जैसे QUO-2026-014 — इसके बजाय PDF में दिखाया जाएगा';

  @override
  String get createInvoiceEnableTaxLabel => 'टैक्स सक्षम करें';

  @override
  String get createInvoiceGlobalRateTooltip => 'वैश्विक दर';

  @override
  String get createInvoicePerItemRateTooltip => 'प्रति आइटम दर';

  @override
  String get createInvoiceDefaultTaxRateLabel => 'डिफ़ॉल्ट टैक्स दर';

  @override
  String get createInvoiceTaxRateFromProductMessage =>
      'प्रत्येक उत्पाद से टैक्स दर';

  @override
  String get createInvoiceInterStateLabel => 'Interstate supply (IGST)';

  @override
  String get createInvoicePaymentUpiAccountLabel => 'भुगतान यूपीआई खाता';

  @override
  String get commonNoneLabel => 'कोई नहीं';

  @override
  String get createInvoiceBankAccountLabel => 'बैंक खाता';

  @override
  String get fieldSubtotalLabel => 'उप-योग';

  @override
  String get createInvoiceDiscountColonLabel => 'छूट:';

  @override
  String get fieldTaxLabel => 'टैक्स';

  @override
  String get createInvoiceExtraCostFallbackLabel => 'अतिरिक्त लागत';

  @override
  String createInvoiceDiscountPercentLabel(String toStringAsFixed) {
    return 'इनवॉइस छूट ($toStringAsFixed%):';
  }

  @override
  String get createInvoiceInvoiceDiscountColonLabel => 'इनवॉइस छूट:';

  @override
  String get fieldTotalLabel => 'कुल';

  @override
  String get createInvoicePreviewLabel => 'पूर्वावलोकन';

  @override
  String get createInvoicePreviewTooltip => 'पूर्वावलोकन (Ctrl+O)';

  @override
  String get createInvoiceDownloadLabel => 'डाउनलोड करें';

  @override
  String get createInvoicePrintTooltip => 'प्रिंट करें (Ctrl+P)';

  @override
  String get fieldUnitOverrideLabel => 'इकाई (ओवरराइड)';

  @override
  String get commonCustomEllipsisLabel => 'कस्टम…';

  @override
  String get fieldCustomUnitLabel => 'कस्टम इकाई';

  @override
  String get invoiceMgmtMoveToTrashTitle => 'ट्रैश में ले जाएँ';

  @override
  String invoiceMgmtMoveToTrashBody(String number) {
    return 'चालान #$number को ट्रैश में ले जाएँ?';
  }

  @override
  String get invoiceMgmtMovedToTrashMessage => 'चालान ट्रैश में ले जाया गया।';

  @override
  String invoiceMgmtFailedToLoadMessage(String error) {
    return 'चालान लोड करने में विफल: $error';
  }

  @override
  String invoiceMgmtExportToCsvTitle(String type) {
    return '$type को CSV में निर्यात करें';
  }

  @override
  String get invoiceMgmtExportAllRecordsLabel => 'सभी रिकॉर्ड निर्यात करें';

  @override
  String get invoiceMgmtFilterByDateRangeLabel =>
      'या दिनांक सीमा के अनुसार फ़िल्टर करें:';

  @override
  String get invoiceMgmtFromDateLabel => 'प्रारंभ तिथि';

  @override
  String get invoiceMgmtToDateLabel => 'अंतिम तिथि';

  @override
  String get invoiceMgmtDateRangeInvalidMessage =>
      'अंतिम तिथि प्रारंभ तिथि के बाद होनी चाहिए।';

  @override
  String get actionExport => 'निर्यात करें';

  @override
  String invoiceMgmtExportedRecordsMessage(int count, String path) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिकॉर्ड यहाँ निर्यात किए गए: $path',
      one: '1 रिकॉर्ड यहाँ निर्यात किया गया: $path',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtExportFailedMessage(String error) {
    return 'निर्यात विफल: $error';
  }

  @override
  String invoiceMgmtBulkMoveToTrashBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालानों को ट्रैश में ले जाएँ?',
      one: '1 चालान को ट्रैश में ले जाएँ?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkMovedToTrashMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान ट्रैश में ले जाए गए।',
      one: '1 चालान ट्रैश में ले जाया गया।',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtBulkDeleteFailedMessage(String error) {
    return 'बल्क डिलीट विफल: $error';
  }

  @override
  String invoiceMgmtBulkExportedCsvMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान CSV में निर्यात किए गए',
      one: '1 चालान CSV में निर्यात किया गया',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtCsvExportFailedMessage(String error) {
    return 'CSV निर्यात विफल: $error';
  }

  @override
  String get invoiceMgmtDownloadPdfsTitle => 'PDF डाउनलोड करें';

  @override
  String invoiceMgmtSavePdfsPromptMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आप $count PDF कैसे सहेजना चाहते हैं?',
      one: 'आप 1 PDF कैसे सहेजना चाहते हैं?',
    );
    return '$_temp0';
  }

  @override
  String get invoiceMgmtSaveToFolderLabel => 'फ़ोल्डर में सहेजें';

  @override
  String get invoiceMgmtSaveAsZipLabel => 'ZIP के रूप में सहेजें';

  @override
  String get invoiceMgmtChooseFolderDialogTitle =>
      'PDF सहेजने के लिए फ़ोल्डर चुनें';

  @override
  String get invoiceMgmtSaveZipDialogTitle => 'ZIP फ़ाइल सहेजें';

  @override
  String get invoiceMgmtCreatingZipLabel => 'ZIP बनाई जा रही है';

  @override
  String get invoiceMgmtGeneratingPdfsLabel => 'PDF तैयार की जा रही हैं';

  @override
  String invoiceMgmtProcessingPdfsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count PDF संसाधित हो रहे हैं...',
      one: '1 PDF संसाधित हो रहा है...',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtSavedToMessage(String path) {
    return 'यहाँ सहेजा गया: $path';
  }

  @override
  String invoiceMgmtPdfExportFailedMessage(String error) {
    return 'PDF निर्यात विफल: $error';
  }

  @override
  String get invoiceMgmtDownloadByFilterTitle =>
      'फ़िल्टर द्वारा PDF डाउनलोड करें';

  @override
  String get invoiceMgmtByDateLabel => 'दिनांक द्वारा';

  @override
  String get invoiceMgmtByInvoiceNumberLabel => 'चालान संख्या द्वारा';

  @override
  String get invoiceMgmtFromInvoiceNumberLabel => 'प्रारंभ चालान #';

  @override
  String get invoiceMgmtToInvoiceNumberLabel => 'अंतिम चालान #';

  @override
  String get invoiceMgmtCheckCountLabel => 'संख्या जाँचें';

  @override
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit) {
    return '$count चालान — $limit की सीमा से अधिक';
  }

  @override
  String invoiceMgmtInvoicesMatchMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान मेल खाते हैं',
      one: '1 चालान मेल खाता है',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit) {
    return 'प्रति डाउनलोड अधिकतम $limit PDF। अपना फ़िल्टर सीमित करें।';
  }

  @override
  String get invoiceMgmtNoInvoicesForFilterMessage =>
      'चयनित फ़िल्टर के लिए कोई चालान नहीं मिला।';

  @override
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit) {
    return 'फ़िल्टर ने $count चालान लौटाए — अधिकतम $limit है।';
  }

  @override
  String get invoiceMgmtFilterInvoicesTitle => 'चालान फ़िल्टर करें';

  @override
  String get invoiceMgmtHideFullyPaidLabel =>
      'पूरी तरह भुगतान किए गए चालान छिपाएँ';

  @override
  String get invoiceMgmtHideDeclinedLabel => 'अस्वीकृत चालान छिपाएँ';

  @override
  String get invoiceMgmtPaymentStatusLabel => 'भुगतान स्थिति';

  @override
  String get invoiceMgmtDueDateLabel => 'देय तिथि';

  @override
  String get invoiceMgmtInvoiceDateRangeLabel => 'चालान तिथि सीमा';

  @override
  String get invoiceMgmtInvoiceNumberRangeLabel => 'चालान # सीमा';

  @override
  String get invoiceMgmtFromHashLabel => 'प्रारंभ #';

  @override
  String get invoiceMgmtToHashLabel => 'अंतिम #';

  @override
  String get actionReset => 'रीसेट करें';

  @override
  String get actionApply => 'लागू करें';

  @override
  String get invoiceMgmtSortByTitle => 'क्रमबद्ध करें';

  @override
  String get invoiceMgmtSearchHintMessage =>
      'चालान ID या ग्राहक के नाम से खोजें…';

  @override
  String get invoiceMgmtFilterLabel => 'फ़िल्टर';

  @override
  String get invoiceMgmtSortLabel => 'क्रमबद्ध करें';

  @override
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages) {
    return 'कुल: $total   ·   पृष्ठ $page/$totalPages';
  }

  @override
  String invoiceMgmtSelectedCountLabel(int count) {
    return '$count चयनित';
  }

  @override
  String get invoiceMgmtDeselectLabel => 'चयन हटाएँ';

  @override
  String get invoiceMgmtSelectPageLabel => 'पृष्ठ चुनें';

  @override
  String get invoiceMgmtMarkPaidLabel => 'भुगतान के रूप में चिह्नित करें';

  @override
  String get invoiceMgmtCsvLabel => 'CSV';

  @override
  String get invoiceMgmtPdfsLabel => 'PDF';

  @override
  String get invoiceMgmtTrashLabel => 'ट्रैश';

  @override
  String get actionApplyPayment => 'भुगतान लागू करें';

  @override
  String get invoiceMgmtMoreActionsTooltip => 'अधिक कार्य';

  @override
  String get invoiceMgmtColSlNo => 'क्र.सं.';

  @override
  String get invoiceMgmtColInvoiceCustomer => 'चालान / ग्राहक';

  @override
  String get invoiceMgmtColTitle => 'शीर्षक';

  @override
  String get invoiceMgmtColDate => 'तिथि';

  @override
  String get invoiceMgmtColItems => 'आइटम';

  @override
  String get invoiceMgmtColStatus => 'स्थिति';

  @override
  String get invoiceMgmtColOutstanding => 'बकाया';

  @override
  String get invoiceMgmtColActions => 'कार्य';

  @override
  String get invoiceMgmtRowsPerPageLabel => 'प्रति पृष्ठ पंक्तियाँ:';

  @override
  String get actionPrevious => 'पिछला';

  @override
  String invoiceMgmtPageOfLabel(int page, int totalPages) {
    return 'पृष्ठ $page / $totalPages';
  }

  @override
  String invoiceMgmtNoResultsForQueryMessage(String query) {
    return '\"$query\" के लिए कोई परिणाम नहीं';
  }

  @override
  String invoiceMgmtNoFilteredTypeFoundMessage(String type) {
    return 'कोई $type नहीं मिला';
  }

  @override
  String invoiceMgmtCreateFirstTypeMessage(String type) {
    return 'यहाँ देखने के लिए अपना पहला $type बनाएँ';
  }

  @override
  String get invoiceMgmtTryAdjustingFiltersMessage =>
      'अपनी खोज या फ़िल्टर समायोजित करने का प्रयास करें';

  @override
  String get invoiceMgmtDownloadByRangeTooltip =>
      'दिनांक या चालान सीमा के अनुसार PDF डाउनलोड करें';

  @override
  String get invoiceMgmtExportAllCsvTooltip => 'सभी को CSV में निर्यात करें';

  @override
  String get invoiceMgmtDownloadByRangeMenuLabel =>
      'सीमा के अनुसार PDF डाउनलोड करें';

  @override
  String invoiceMgmtManagementTitle(String type) {
    return '$type प्रबंधन';
  }

  @override
  String invoiceMgmtNewDocumentButton(String type) {
    return 'नया $type';
  }

  @override
  String get invoiceMgmtConvertToInvoiceAction => 'इनवॉइस में बदलें';

  @override
  String get invoiceMgmtConvertAgainTitle => 'फिर से बदलें?';

  @override
  String invoiceMgmtConvertAgainBody(String number) {
    return 'कोटेशन $number पहले ही इनवॉइस में बदला जा चुका है। इससे एक और इनवॉइस बनाएं?';
  }

  @override
  String get invoiceMgmtMarkAsSent => 'भेजा गया चिह्नित करें';

  @override
  String get invoiceMgmtMarkAsAccepted => 'स्वीकृत चिह्नित करें';

  @override
  String get invoiceMgmtMarkAsDeclined => 'अस्वीकृत चिह्नित करें';

  @override
  String get quotationStatusDraft => 'ड्राफ़्ट';

  @override
  String get quotationStatusSent => 'भेजा गया';

  @override
  String get quotationStatusAccepted => 'स्वीकृत';

  @override
  String get quotationStatusDeclined => 'अस्वीकृत';

  @override
  String get quotationStatusConverted => 'परिवर्तित';

  @override
  String get invoiceMgmtDeclineInvoiceTitle => 'यह बिक्री रद्द / शून्य करें?';

  @override
  String invoiceMgmtDeclineInvoiceBody(String number) {
    return '#$number को अस्वीकृत चिह्नित किया जाएगा। यह सूची में रहेगा, पर रिपोर्ट या बैलेंस में नहीं गिना जाएगा। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String invoiceMgmtDeclineHasPaymentsMessage(String number) {
    return 'चालान #$number पर भुगतान दर्ज हैं। अस्वीकृत करने से पहले उन्हें भुगतान लागू करें में हटाएँ।';
  }

  @override
  String get invoiceMgmtDeclinedSuccessMessage =>
      'बिक्री रद्द हुई, स्टॉक वापस कर दिया गया।';

  @override
  String get invoiceStatusDeclinedBadge => 'अस्वीकृत';

  @override
  String get createInvoiceConvertTitle => 'इनवॉइस में बदलें';

  @override
  String createInvoiceConvertedSuccessMessage(String invoiceNumber) {
    return 'इनवॉइस #$invoiceNumber में बदला गया';
  }

  @override
  String get createInvoiceTrashQuotationAction => 'कोटेशन हटाएं';

  @override
  String get createInvoiceQuotationTrashedMessage =>
      'कोटेशन ट्रैश में ले जाया गया';

  @override
  String get invoiceMgmtOverdueBadge => 'अतिदेय';

  @override
  String get invoiceMgmtTodayBadge => 'आज';

  @override
  String get invoiceMgmtTrashIsEmptyLabel => 'ट्रैश खाली है';

  @override
  String get actionRestore => 'पुनर्स्थापित करें';

  @override
  String get invoiceMgmtPermanentlyDeleteTitle => 'स्थायी रूप से हटाएँ';

  @override
  String invoiceMgmtPermanentlyDeleteBody(String number) {
    return 'चालान #$number को स्थायी रूप से हटाएँ? इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get invoiceMgmtInvoiceRestoredMessage =>
      'चालान पुनर्स्थापित किया गया।';

  @override
  String get invoiceMgmtAnyDateLabel => 'कोई भी';

  @override
  String get invoiceMgmtStatusAllLabel => 'सभी';

  @override
  String get invoiceMgmtDueAllLabel => 'सभी देय';

  @override
  String get invoiceMgmtDueTodayLabel => 'आज देय';

  @override
  String get invoiceMgmtDueWeekLabel => 'इस सप्ताह देय';

  @override
  String get invoiceMgmtDueMonthLabel => 'इस महीने देय';

  @override
  String get invoiceMgmtSortRecentlyAdded => 'हाल ही में जोड़ा गया';

  @override
  String get invoiceMgmtSortOldestAdded => 'सबसे पहले जोड़ा गया';

  @override
  String get invoiceMgmtSortDateNewest => 'चालान तिथि (नवीनतम पहले)';

  @override
  String get invoiceMgmtSortDateOldest => 'चालान तिथि (सबसे पुराना पहले)';

  @override
  String get invoiceMgmtSortCustomerAZ => 'ग्राहक का नाम (A–Z)';

  @override
  String get invoiceMgmtSortCustomerZA => 'ग्राहक का नाम (Z–A)';

  @override
  String get invoiceMgmtMarkAsPaidTitle => 'भुगतान के रूप में चिह्नित करें';

  @override
  String invoiceMgmtMarkAsPaidBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालानों को पूर्ण भुगतान के रूप में चिह्नित करें?',
      one: '1 चालान को पूर्ण भुगतान के रूप में चिह्नित करें?',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtAlreadyPaidNoteMessage(int count) {
    return '\n($count पहले से ही भुगतान किए गए — छोड़े जाएँगे)';
  }

  @override
  String get invoiceMgmtAllAlreadyPaidMessage =>
      'चयनित सभी चालान पहले से ही पूरी तरह भुगतान किए जा चुके हैं।';

  @override
  String invoiceMgmtMarkedAsPaidMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चालान भुगतान के रूप में चिह्नित किए गए।',
      one: '1 चालान भुगतान के रूप में चिह्नित किया गया।',
    );
    return '$_temp0';
  }

  @override
  String invoiceMgmtMarkAsPaidFailedMessage(String error) {
    return 'भुगतान के रूप में चिह्नित करने में विफल: $error';
  }

  @override
  String get fieldNameLabel => 'नाम';

  @override
  String get customerMgmtEditCustomerTitle => 'ग्राहक संपादित करें';

  @override
  String get customerMgmtViewCustomerTitle => 'ग्राहक देखें';

  @override
  String fieldTaxVatNumberLabel(String taxWord) {
    return '$taxWord / वैट नंबर';
  }

  @override
  String get customerMgmtUpdatedMessage => 'ग्राहक सफलतापूर्वक अपडेट किया गया!';

  @override
  String fieldRequiredMessage(String field) {
    return 'कृपया $field दर्ज करें';
  }

  @override
  String get customerMgmtConfirmDeleteTitle => 'हटाने की पुष्टि करें';

  @override
  String customerMgmtDeleteConfirmBody(String name) {
    return 'क्या आप वाकई \"$name\" को हटाना चाहते हैं?';
  }

  @override
  String get customerMgmtDeletedMessage => 'ग्राहक सफलतापूर्वक हटाया गया!';

  @override
  String get customerMgmtSaveSampleCsvDialogTitle => 'नमूना CSV सहेजें';

  @override
  String get customerMgmtSampleSavedMessage =>
      'नमूना CSV सफलतापूर्वक सहेजा गया!';

  @override
  String customerMgmtErrorSavingSampleMessage(String error) {
    return 'नमूना सहेजने में त्रुटि: $error';
  }

  @override
  String get customerMgmtImportCsvDialogTitle => 'CSV से ग्राहक आयात करें';

  @override
  String get customerMgmtCsvFormatInstructionMessage =>
      'आपकी CSV फ़ाइल में निम्न कॉलम हेडर होने चाहिए (सटीक वर्तनी, किसी भी क्रम में):';

  @override
  String get customerMgmtCsvColColumnHeader => 'कॉलम';

  @override
  String get customerMgmtCsvColRequiredHeader => 'आवश्यक';

  @override
  String get customerMgmtCsvColDescriptionHeader => 'विवरण';

  @override
  String get commonYesLabel => 'हाँ';

  @override
  String get commonNoLabel => 'नहीं';

  @override
  String get customerMgmtCsvDescName => 'ग्राहक का पूरा नाम';

  @override
  String get customerMgmtCsvDescEmail => 'ईमेल पता';

  @override
  String get customerMgmtCsvDescPhone => 'फ़ोन नंबर';

  @override
  String get customerMgmtCsvDescAddress => 'पूरा पता';

  @override
  String get customerMgmtCsvDescBusinessName => 'कंपनी / व्यवसाय का नाम';

  @override
  String get customerMgmtCsvDescTaxNumber => 'टैक्स / वैट / GSTIN नंबर';

  @override
  String customerMgmtCsvMaxRowsNote(int max) {
    return 'प्रति आयात अधिकतम $max पंक्तियाँ।';
  }

  @override
  String get customerMgmtCsvDuplicatesNote =>
      'डुप्लिकेट ईमेल या फ़ोन द्वारा पहचाने जाते हैं। आपसे प्रत्येक को अधिलेखित करने या छोड़ने के लिए कहा जाएगा।';

  @override
  String get customerMgmtCsvMissingNameNote =>
      'नाम रहित पंक्तियों को छोड़ दिया जाता है और अंत में रिपोर्ट किया जाता है।';

  @override
  String get customerMgmtCsvEncodingNote =>
      'UTF-8 एन्कोडिंग की सिफारिश की जाती है। Excel BOM स्वचालित रूप से संभाला जाता है।';

  @override
  String get customerMgmtDownloadSampleCsvButton => 'नमूना CSV डाउनलोड करें';

  @override
  String get customerMgmtChooseFileButton => 'फ़ाइल चुनें';

  @override
  String get customerMgmtSelectCsvDialogTitle => 'ग्राहक CSV चुनें';

  @override
  String get customerMgmtCsvEmptyMessage => 'CSV फ़ाइल खाली है।';

  @override
  String get customerMgmtCsvMissingNameColumnMessage =>
      'CSV में आवश्यक कॉलम गायब है: \"name\"';

  @override
  String customerMgmtUnknownColumnMessage(String col, String expected) {
    return 'अज्ञात कॉलम \"$col\"। अपेक्षित: $expected';
  }

  @override
  String customerMgmtCsvTooManyRowsMessage(int count, int max) {
    return 'CSV में $count पंक्तियाँ हैं। अधिकतम $max है। कृपया फ़ाइल को विभाजित करें।';
  }

  @override
  String get customerMgmtImportingTitle => 'ग्राहक आयात हो रहे हैं';

  @override
  String customerMgmtValidatingRowsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'डुप्लिकेट जाँच रहे हैं और $count पंक्तियाँ सत्यापित कर रहे हैं...',
      one: 'डुप्लिकेट जाँच रहे हैं और 1 पंक्ति सत्यापित कर रहे हैं...',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtRowMissingNameMessage(int n) {
    return 'पंक्ति $n: नाम गायब है — छोड़ी गई';
  }

  @override
  String customerMgmtCsvReadErrorMessage(String error) {
    return 'CSV पढ़ने में त्रुटि: $error';
  }

  @override
  String get customerMgmtImportPreviewTitle => 'आयात पूर्वावलोकन';

  @override
  String customerMgmtNewCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count नए',
      one: '1 नया',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtDuplicatesCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count डुप्लिकेट',
      one: '1 डुप्लिकेट',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtErrorsCountChip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count त्रुटियाँ',
      one: '1 त्रुटि',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDuplicatesMatchedLabel =>
      'डुप्लिकेट (ईमेल या फ़ोन से मिलान):';

  @override
  String get customerMgmtOverwriteAllButton => 'सभी अधिलेखित करें';

  @override
  String get customerMgmtSkipAllButton => 'सभी छोड़ें';

  @override
  String get customerMgmtOverwriteLabel => 'अधिलेखित करें';

  @override
  String get customerMgmtSkippedRowsLabel => 'छोड़ी गई पंक्तियाँ (त्रुटियाँ):';

  @override
  String customerMgmtErrorBulletLabel(String error) {
    return '• $error';
  }

  @override
  String customerMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ग्राहक आयात किए जाएँगे।',
      one: '1 ग्राहक आयात किया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportCountButton(int total) {
    return '$total आयात करें';
  }

  @override
  String get customerMgmtDeleteAllTitle => 'सभी ग्राहक हटाएं';

  @override
  String get customerMgmtNoCustomersToDeleteMessage =>
      'हटाने के लिए कोई ग्राहक नहीं है।';

  @override
  String customerMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह सभी $count ग्राहकों को स्थायी रूप से हटा देगा। मौजूदा चालान प्रभावित नहीं होंगे। यह पूर्ववत नहीं किया जा सकता।',
      one:
          'यह सभी 1 ग्राहक को स्थायी रूप से हटा देगा। मौजूदा चालान प्रभावित नहीं होंगे। यह पूर्ववत नहीं किया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String get customerMgmtDeleteAllButton => 'सभी हटाएं';

  @override
  String get customerMgmtAllDeletedMessage => 'सभी ग्राहक हटा दिए गए।';

  @override
  String customerMgmtDeleteAllErrorMessage(String error) {
    return 'ग्राहकों को हटाने में त्रुटि: $error';
  }

  @override
  String get customerMgmtSaveCsvDialogTitle => 'ग्राहक CSV सहेजें';

  @override
  String get customerMgmtCsvExportedMessage =>
      'CSV सफलतापूर्वक निर्यात किया गया!';

  @override
  String customerMgmtCsvExportErrorMessage(String error) {
    return 'CSV निर्यात करने में त्रुटि: $error';
  }

  @override
  String get customerMgmtSavePdfDialogTitle => 'ग्राहक PDF सहेजें';

  @override
  String get customerMgmtPdfExportedMessage =>
      'PDF सफलतापूर्वक निर्यात किया गया!';

  @override
  String customerMgmtPdfExportErrorMessage(String error) {
    return 'PDF निर्यात करने में त्रुटि: $error';
  }

  @override
  String get customerMgmtTotalCustomersLabel => 'कुल ग्राहक';

  @override
  String get customerMgmtAllCustomersSubtitle => 'सभी ग्राहक';

  @override
  String get customerMgmtBusinessesLabel => 'व्यवसाय';

  @override
  String get customerMgmtRegisteredBusinessesSubtitle => 'पंजीकृत व्यवसाय';

  @override
  String get customerMgmtIndividualsLabel => 'व्यक्तिगत';

  @override
  String get customerMgmtIndividualCustomersSubtitle => 'व्यक्तिगत ग्राहक';

  @override
  String customerMgmtTaxRegisteredLabel(String taxWord) {
    return '$taxWord पंजीकृत';
  }

  @override
  String customerMgmtWithTaxNumberSubtitle(String taxWord) {
    return '$taxWord नंबर के साथ';
  }

  @override
  String customerMgmtWithoutTaxLabel(String taxWord) {
    return '$taxWord रहित';
  }

  @override
  String get customerMgmtTitle => 'ग्राहक प्रबंधन';

  @override
  String get customerMgmtSubtitle =>
      'अपने ग्राहकों और संपर्क विवरण प्रबंधित करें';

  @override
  String get actionImport => 'आयात करें';

  @override
  String get customerMgmtExportPdfMenuLabel => 'PDF निर्यात करें';

  @override
  String get customerMgmtNewCustomerButton => 'नया ग्राहक';

  @override
  String get customerMgmtSortNameAZ => 'नाम A-Z';

  @override
  String get customerMgmtSortNameZA => 'नाम Z-A';

  @override
  String get customerMgmtSortIdOldest => 'ID (सबसे पुराना पहले)';

  @override
  String get customerMgmtSortIdNewest => 'ID (सबसे नया पहले)';

  @override
  String get customerMgmtSortOutstandingHighLow => 'बकाया (अधिक से कम)';

  @override
  String get customerMgmtSortOutstandingLowHigh => 'बकाया (कम से अधिक)';

  @override
  String get customerMgmtWithOutstandingLabel => 'बकाया वाले';

  @override
  String customerMgmtSearchHint(String taxWord) {
    return 'नाम, व्यवसाय, फ़ोन, $taxWord, ईमेल से ग्राहक खोजें…';
  }

  @override
  String customerMgmtAllTaxStatusesLabel(String taxWord) {
    return 'सभी $taxWord स्थितियाँ';
  }

  @override
  String customerMgmtTaxRegisteredLowerLabel(String taxWord) {
    return '$taxWord पंजीकृत';
  }

  @override
  String customerMgmtSortWithLabel(String label) {
    return 'क्रमबद्ध करें: $label';
  }

  @override
  String get customerMgmtColumnsLabel => 'कॉलम';

  @override
  String customerMgmtTaxVatNoColumnLabel(String taxWord) {
    return '$taxWord / वैट नंबर';
  }

  @override
  String get customerMgmtHideStatCardsTooltip => 'आँकड़े कार्ड छिपाएं';

  @override
  String get customerMgmtShowStatCardsTooltip => 'आँकड़े कार्ड दिखाएं';

  @override
  String customerMgmtTabChipLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get customerMgmtColSlNo => 'क्र. सं.';

  @override
  String get customerMgmtColNameBusiness => 'नाम / व्यवसाय';

  @override
  String get customerMgmtColPhone => 'फ़ोन';

  @override
  String get customerMgmtColEmail => 'ईमेल';

  @override
  String customerMgmtColTaxVatNo(String taxWord) {
    return '$taxWord / वैट नंबर';
  }

  @override
  String get customerMgmtColAddress => 'पता';

  @override
  String get customerMgmtColActions => 'कार्रवाइयां';

  @override
  String get customerMgmtViewStatementTooltip =>
      'स्टेटमेंट देखें (रिपोर्ट में)';

  @override
  String customerMgmtShowingRangeLabel(int from, int to, int total) {
    return '$total में से $from से $to दिखा रहे हैं';
  }

  @override
  String get customerMgmtRowsPerPageLabel => 'प्रति पृष्ठ पंक्तियाँ';

  @override
  String customerMgmtOfTotalPagesLabel(int totalPages) {
    return '$totalPages में से';
  }

  @override
  String get customerMgmtAddAnotherLabel => 'सहेजने के बाद एक और जोड़ें';

  @override
  String get customerMgmtSaveCustomerButton => 'ग्राहक सहेजें';

  @override
  String get customerMgmtAddFirstCustomerSubtitle =>
      'शुरू करने के लिए अपना पहला ग्राहक जोड़ें';

  @override
  String get customerMgmtTryAdjustingSearchSubtitle =>
      'अपनी खोज समायोजित करने का प्रयास करें';

  @override
  String customerMgmtLoadErrorMessage(String error) {
    return 'ग्राहकों को लोड करने में त्रुटि: $error';
  }

  @override
  String get customerMgmtAddedMessage => 'ग्राहक सफलतापूर्वक जोड़ा गया!';

  @override
  String customerMgmtSaveErrorMessage(String error) {
    return 'ग्राहक सहेजने में त्रुटि: $error';
  }

  @override
  String customerMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ग्राहक सफलतापूर्वक आयात किए गए!',
      one: '1 ग्राहक सफलतापूर्वक आयात किया गया!',
    );
    return '$_temp0';
  }

  @override
  String customerMgmtImportErrorMessage(String error) {
    return 'आयात त्रुटि: $error';
  }

  @override
  String get taxWordGst => 'GST';

  @override
  String get taxWordTax => 'टैक्स';

  @override
  String get commonMoreLabel => 'अधिक';

  @override
  String get productMgmtSellingAtLossTitle => 'घाटे पर बिक्री';

  @override
  String productMgmtSellingAtLossMessage(String purchase, String sale) {
    return 'खरीद मूल्य ($purchase) बिक्री मूल्य ($sale) से अधिक है। फिर भी सहेजें?';
  }

  @override
  String get actionSaveAnyway => 'फिर भी सहेजें';

  @override
  String get productMgmtAdvancedInformationLabel => 'उन्नत जानकारी';

  @override
  String get productMgmtStorageLocationLabel => 'भंडारण स्थान';

  @override
  String get productMgmtContainerNumberLabel => 'कंटेनर नंबर';

  @override
  String get productMgmtBatchNumberLabel => 'बैच नंबर';

  @override
  String get productMgmtExpiryDateLabel => 'समाप्ति तिथि';

  @override
  String get productMgmtManufactureDateLabel => 'निर्माण तिथि';

  @override
  String get productMgmtManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productMgmtSupplierNameLabel => 'आपूर्तिकर्ता का नाम';

  @override
  String get productMgmtSkuCodeLabel => 'SKU कोड';

  @override
  String get productMgmtNotesLabel => 'नोट्स';

  @override
  String get fieldEnterValidPriceMessage => 'मान्य मूल्य दर्ज करें';

  @override
  String get fieldEnterValidStockMessage => 'मान्य स्टॉक दर्ज करें';

  @override
  String get fieldTaxRangeMessage => 'टैक्स 0-100 के बीच होना चाहिए';

  @override
  String get productMgmtImportProductsCsvTitle => 'CSV से उत्पाद आयात करें';

  @override
  String get productMgmtCsvDescName => 'उत्पाद का नाम';

  @override
  String get productMgmtCsvDescPrice => 'इकाई मूल्य (संख्यात्मक)';

  @override
  String get productMgmtCsvDescHsnCode => 'HSN / SAC कोड';

  @override
  String get productMgmtCsvDescDescription => 'संक्षिप्त विवरण';

  @override
  String get productMgmtCsvDescTaxRate => 'टैक्स % (0–100), डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescStock => 'स्टॉक मात्रा, डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescType =>
      '\"product\" या \"service\", डिफ़ॉल्ट product';

  @override
  String get productMgmtCsvDescDefaultDiscount =>
      'फ्लैट छूट राशि (मुद्रा), डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescPurchasePrice =>
      'लागत मूल्य (संख्यात्मक), डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescAliasName =>
      'PDF के लिए स्थानीय-भाषा प्रदर्शन नाम';

  @override
  String get productMgmtCsvDescUnit =>
      'मापन इकाई (जैसे kg, bag, pcs), डिफ़ॉल्ट pcs';

  @override
  String get productMgmtCsvDescUnlimitedStock =>
      'असीमित स्टॉक के लिए 1/true, डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescPriceIncludesTax =>
      'यदि मूल्य में टैक्स शामिल है तो 1/true, डिफ़ॉल्ट 0';

  @override
  String get productMgmtCsvDescLowStockLimit =>
      'इस उत्पाद की कम स्टॉक सीमा, खाली = डिफ़ॉल्ट 10';

  @override
  String get productMgmtCsvDescStorageLocation => 'गोदाम/शेल्फ स्थान';

  @override
  String get productMgmtCsvDescContainerNumber => 'कंटेनर/बॉक्स नंबर';

  @override
  String get productMgmtCsvDescBatchNumber => 'बैच/लॉट नंबर';

  @override
  String get productMgmtCsvDescExpiryDate => 'समाप्ति तिथि';

  @override
  String get productMgmtCsvDescManufactureDate => 'निर्माण तिथि';

  @override
  String get productMgmtCsvDescManufactureName => 'Manufacturer name';

  @override
  String get productMgmtCsvDescSupplierName => 'आपूर्तिकर्ता का नाम';

  @override
  String get productMgmtCsvDescSkuCode => 'SKU कोड';

  @override
  String get productMgmtCsvDescNotes => 'स्वतंत्र-पाठ टिप्पणियां';

  @override
  String get productMgmtCsvDuplicateNote =>
      'डुप्लिकेट उत्पाद नाम (केस-असंवेदनशील) से पहचाने जाते हैं। आपसे प्रत्येक को अधिलेखित करने या छोड़ने के लिए पूछा जाएगा।';

  @override
  String get productMgmtCsvMissingRequiredNote =>
      'नाम या मूल्य के बिना पंक्तियों को छोड़ दिया जाता है और रिपोर्ट किया जाता है।';

  @override
  String get productMgmtSelectCsvDialogTitle => 'उत्पाद CSV चुनें';

  @override
  String get productMgmtCsvMissingPriceColumnMessage =>
      'CSV में आवश्यक कॉलम गायब है: \"price\"';

  @override
  String productMgmtRowInvalidPriceMessage(int n, String price) {
    return 'पंक्ति $n: अमान्य मूल्य \"$price\" — छोड़ा गया';
  }

  @override
  String get productMgmtImportingTitle => 'उत्पाद आयात हो रहे हैं';

  @override
  String get productMgmtDuplicatesMatchedByNameLabel =>
      'डुप्लिकेट (नाम से मिलान):';

  @override
  String productMgmtWillImportMessage(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total उत्पाद आयात किए जाएंगे।',
      one: '1 उत्पाद आयात किया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtNoProductsToDeleteMessage =>
      'हटाने के लिए कोई उत्पाद नहीं।';

  @override
  String get productMgmtDeleteAllTitle => 'सभी उत्पाद हटाएं';

  @override
  String productMgmtDeleteAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह सभी $count उत्पादों को स्थायी रूप से हटा देगा। मौजूदा इनवॉइस प्रभावित नहीं होंगे। इसे पूर्ववत नहीं किया जा सकता।',
      one:
          'यह सभी 1 उत्पाद को स्थायी रूप से हटा देगा। मौजूदा इनवॉइस प्रभावित नहीं होंगे। इसे पूर्ववत नहीं किया जा सकता।',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtAllDeletedMessage => 'सभी उत्पाद हटा दिए गए।';

  @override
  String productMgmtDeleteAllErrorMessage(String error) {
    return 'उत्पाद हटाने में त्रुटि: $error';
  }

  @override
  String get productMgmtSaveProductsCsvDialogTitle => 'उत्पाद CSV सहेजें';

  @override
  String get productMgmtExportToPdfTitle => 'PDF में निर्यात करें';

  @override
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount) {
    return 'वर्तमान पृष्ठ ($pageSize उत्पाद) या सभी $allCount उत्पाद निर्यात करें?';
  }

  @override
  String get productMgmtCurrentPageLabel => 'वर्तमान पृष्ठ';

  @override
  String get productMgmtAllProductsLabel => 'सभी उत्पाद';

  @override
  String get productMgmtSaveProductsPdfDialogTitle => 'उत्पाद PDF सहेजें';

  @override
  String get productMgmtTitle => 'उत्पाद प्रबंधन';

  @override
  String get productMgmtSubtitle => 'अपने उत्पाद और सेवाएं प्रबंधित करें';

  @override
  String get productMgmtNewProductButton => 'नया उत्पाद';

  @override
  String get productMgmtSearchHint =>
      'नाम, क्विक कोड, उपनाम, HSN/SAC से खोजें…';

  @override
  String get productMgmtFilterByStockStatusTooltip =>
      'स्टॉक स्थिति के अनुसार फ़िल्टर करें';

  @override
  String get productMgmtAllStockLevelsLabel => 'सभी स्टॉक स्तर';

  @override
  String get productMgmtLowStockLabel => 'कम स्टॉक';

  @override
  String get productMgmtLowStockTabLabel => 'कम स्टॉक';

  @override
  String get productMgmtOutOfStockLabel => 'स्टॉक समाप्त';

  @override
  String get productMgmtOutOfStockTabLabel => 'स्टॉक समाप्त';

  @override
  String get productMgmtExpiredLabel => 'समाप्त';

  @override
  String get productMgmtSortPriceLowHigh => 'मूल्य कम-अधिक';

  @override
  String get productMgmtSortPriceHighLow => 'मूल्य अधिक-कम';

  @override
  String get productMgmtSortStockLowHigh => 'स्टॉक कम-अधिक';

  @override
  String get productMgmtSortStockHighLow => 'स्टॉक अधिक-कम';

  @override
  String get productMgmtServicesTabLabel => 'सेवाएं';

  @override
  String get productMgmtColSlNo => 'क्र.सं.';

  @override
  String get productMgmtColNameAlias => 'नाम / उपनाम';

  @override
  String get productMgmtColHsnSac => 'HSN / SAC';

  @override
  String get productMgmtColPrice => 'मूल्य';

  @override
  String get productMgmtColPurchase => 'खरीद';

  @override
  String get productMgmtColStock => 'स्टॉक';

  @override
  String get productMgmtColTaxPercent => 'टैक्स %';

  @override
  String get productMgmtColExpiryDate => 'समाप्ति तिथि';

  @override
  String get productMgmtCustomizeColumnsLabel => 'Customize Product Columns';

  @override
  String get productMgmtShowColumnsLabel => 'Show Columns';

  @override
  String productMgmtShowColumnsMaxHint(int max) {
    return 'Show up to $max columns';
  }

  @override
  String productMgmtShowingRangeLabel(int from, int to, int total) {
    return '$total उत्पादों में से $from से $to दिखाया जा रहा है';
  }

  @override
  String get productMgmtAddFirstProductSubtitle =>
      'शुरू करने के लिए अपना पहला उत्पाद जोड़ें';

  @override
  String get productMgmtColumnsBannerTitle =>
      'नया: उत्पाद फ़ील्ड अनुकूलित करें';

  @override
  String get productMgmtColumnsBannerSubtitle =>
      'सरल कैटलॉग के लिए कौन से फ़ील्ड दिखाने हैं चुनें। सेटिंग्स > उत्पाद विवरण अनुकूलित करें।';

  @override
  String get productMgmtConfigureAction => 'कॉन्फ़िगर करें';

  @override
  String productMgmtAddNewItemTitle(String type) {
    return 'नया $type जोड़ें';
  }

  @override
  String get productMgmtEnterProductDetailsSubtitle => 'उत्पाद विवरण दर्ज करें';

  @override
  String get productMgmtSaveProductButton => 'उत्पाद सहेजें';

  @override
  String get productMgmtAliasNameLabel => 'उपनाम (इनवॉइस PDF के लिए)';

  @override
  String get productMgmtAliasHelperText =>
      'वैकल्पिक स्थानीय-भाषा प्रदर्शन नाम जो केवल PDF इनवॉइस पर उपयोग होता है।';

  @override
  String get productMgmtDescriptionLabel => 'विवरण';

  @override
  String get productMgmtHsnSacLabel => 'HSN/SAC';

  @override
  String get productMgmtSalePriceLabel => 'बिक्री मूल्य';

  @override
  String get productMgmtPurchasePriceLabel => 'खरीद मूल्य';

  @override
  String get productMgmtDefaultDiscountLabel => 'डिफ़ॉल्ट छूट';

  @override
  String get productMgmtTaxPercentLabel => 'टैक्स (%)';

  @override
  String get productMgmtPerItemTaxModeOnlyLabel => 'केवल प्रति-आइटम टैक्स मोड';

  @override
  String get productMgmtSectionGeneral => 'सामान्य';

  @override
  String get productMgmtSectionPricing => 'मूल्य निर्धारण';

  @override
  String get productMgmtSectionInventory => 'इन्वेंट्री';

  @override
  String get productMgmtUnlimitedStockLabel => 'असीमित स्टॉक';

  @override
  String get productMgmtTrackInfiniteStockSubtitle =>
      'इस उत्पाद के लिए असीमित स्टॉक ट्रैक करें';

  @override
  String get productMgmtLowStockLimitLabel => 'कम स्टॉक सीमा';

  @override
  String get productMgmtLowStockLimitHelper =>
      'स्टॉक इस संख्या के बराबर या कम होने पर कम स्टॉक में दिखता है। डिफ़ॉल्ट (10) के लिए खाली छोड़ें।';

  @override
  String get productMgmtTipEnableCustomFieldsMessage =>
      'सुझाव: अधिक विवरण जोड़ने के लिए कॉलम से कस्टम फ़ील्ड सक्षम करें।';

  @override
  String get productMgmtEditProductTitle => 'उत्पाद संपादित करें';

  @override
  String get productMgmtViewProductTitle => 'उत्पाद देखें';

  @override
  String get productMgmtUpdateProductDetailsSubtitle =>
      'उत्पाद विवरण अपडेट करें';

  @override
  String get productMgmtProductDetailsSubtitle => 'उत्पाद विवरण';

  @override
  String get productMgmtUpdatedMessage => 'उत्पाद/सेवा सफलतापूर्वक अपडेट हुई!';

  @override
  String get productMgmtDeleteProductButton => 'उत्पाद हटाएं';

  @override
  String get productMgmtSaveChangesButton => 'परिवर्तन सहेजें';

  @override
  String get fieldUnitLabel => 'इकाई';

  @override
  String get productMgmtAddedMessage => 'उत्पाद सफलतापूर्वक जोड़ा गया!';

  @override
  String productMgmtAddErrorMessage(String error) {
    return 'उत्पाद जोड़ने में त्रुटि: $error';
  }

  @override
  String productMgmtLoadErrorMessage(String error) {
    return 'उत्पाद लोड करने में त्रुटि: $error';
  }

  @override
  String get productMgmtDeletedMessage => 'उत्पाद सफलतापूर्वक हटाया गया!';

  @override
  String productMgmtImportedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उत्पाद सफलतापूर्वक आयात किए गए!',
      one: '1 उत्पाद सफलतापूर्वक आयात किया गया!',
    );
    return '$_temp0';
  }

  @override
  String get productMgmtTotalItemsSubtitle => 'कुल आइटम';

  @override
  String get productMgmtTangibleProductsSubtitle => 'मूर्त उत्पाद';

  @override
  String get productMgmtNonTangibleServicesSubtitle => 'अमूर्त सेवाएं';

  @override
  String get productMgmtNeedAttentionSubtitle => 'ध्यान देने की आवश्यकता है';

  @override
  String get productMgmtProductNameLabel => 'उत्पाद का नाम';

  @override
  String get productMgmtPriceLabel => 'मूल्य';

  @override
  String get actionClear => 'साफ़ करें';

  @override
  String get reportsAboutConversionRateTitle => 'रूपांतरण दर के बारे में';

  @override
  String reportsAgedReceivablesTitle(int count) {
    return 'पुराने प्राप्य ($count)';
  }

  @override
  String get reportsAllCurrenciesLabel => 'सभी मुद्राएं';

  @override
  String get reportsArAgingSummaryTitle => 'प्राप्य आयु सारांश';

  @override
  String get reportsAvgInvoiceValueLabel => 'औसत इनवॉइस मूल्य';

  @override
  String get reportsBalanceColumnLabel => 'बैलेंस';

  @override
  String get reportsBilledLabel => 'बिल किया गया';

  @override
  String get reportsBucket0to30Label => '0–30 दिन';

  @override
  String get reportsBucket31to60Label => '31–60 दिन';

  @override
  String get reportsBucket61to90Label => '61–90 दिन';

  @override
  String get reportsBucket90PlusLabel => '90+ दिन';

  @override
  String get reportsBucketLabel => 'समूह';

  @override
  String get reportsClosingLabel => 'समापन शेष';

  @override
  String get reportsCogsColumnLabel => 'बिक्री लागत';

  @override
  String get reportsConversionRateExplanationBody =>
      'रूपांतरण दर = बनाए गए इनवॉइस ÷ जारी किए गए कोटेशन × 100।\n100% से अधिक दर का मतलब है कि चयनित अवधि में कोटेशन से अधिक इनवॉइस बनाए गए (जब बिना पूर्व कोटेशन के सीधे इनवॉइस बनाए जाते हैं तो यह सामान्य है)।\n\nनोट: यह अवधि-स्तर का अनुपात है, व्यक्तिगत कोटेशन-से-इनवॉइस ट्रैकिंग नहीं।';

  @override
  String get reportsConversionRateLabel => 'रूपांतरण दर';

  @override
  String get reportsCreditColumnLabel => 'क्रेडिट';

  @override
  String get reportsCurrencySectionLabel => 'मुद्रा';

  @override
  String get reportsCurrentBucketLabel => 'वर्तमान';

  @override
  String reportsCurrentSelectedCurrencyLabel(String currency) {
    return 'वर्तमान चयनित मुद्रा ($currency)';
  }

  @override
  String get reportsCustomRangeLabel => 'कस्टम रेंज';

  @override
  String get reportsDailySalesProfitTitle => 'दैनिक बिक्री और लाभ';

  @override
  String reportsDaysCountLabel(int d) {
    return '$d दिन';
  }

  @override
  String get reportsDaysOverdueLabel => 'अतिदेय दिन';

  @override
  String get reportsDebitColumnLabel => 'डेबिट';

  @override
  String get reportsDiscountGivenColumnLabel => 'दी गई छूट';

  @override
  String get reportsExportCsvLabel => 'CSV निर्यात करें';

  @override
  String reportsFilteredToDateLabel(String date) {
    return '$date तक फ़िल्टर किया गया';
  }

  @override
  String reportsInvoiceCountInPeriodLabel(int count, String scope) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'अवधि में $countString इनवॉइस · $scope',
      one: 'अवधि में 1 इनवॉइस · $scope',
    );
    return '$_temp0';
  }

  @override
  String get reportsInvoiceIdLabel => 'इनवॉइस आईडी';

  @override
  String get reportsInvoicedLabel => 'इनवॉइस किया गया';

  @override
  String get reportsInvoicesColumnLabel => 'इनवॉइस';

  @override
  String get reportsInvoicesInPeriodLabel => 'अवधि में इनवॉइस';

  @override
  String reportsLabelWithCountLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get reportsMarginColumnLabel => 'मार्जिन';

  @override
  String get reportsMaxRangeOneYearMessage =>
      'अधिकतम सीमा 1 वर्ष है। अंतिम तिथि सीमित कर दी गई।';

  @override
  String get reportsMaxRangeThirtyOneDaysMessage =>
      'अधिकतम सीमा 31 दिन है। अंतिम तिथि सीमित कर दी गई।';

  @override
  String reportsMissingCostBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'इस अवधि में बेची गई $count वस्तुओं का खरीद मूल्य सेट नहीं है — जब तक उत्पाद में खरीद मूल्य नहीं जोड़ा जाता तब तक उन वस्तुओं के लिए लाभ/मार्जिन कम दिखाया जाएगा।',
      one:
          'इस अवधि में बेची गई 1 वस्तु का खरीद मूल्य सेट नहीं है — जब तक उत्पाद में खरीद मूल्य नहीं जोड़ा जाता तब तक उस वस्तु के लिए लाभ/मार्जिन कम दिखाया जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get reportsMonthYearLabel => 'महीना और वर्ष';

  @override
  String get reportsMonthlyRevenueTrendTitle => 'मासिक राजस्व रुझान';

  @override
  String get reportsMonthlyBreakdownTitle => 'मासिक विवरण';

  @override
  String get reportsMonthColumnLabel => 'महीना';

  @override
  String get reportsTotalRowLabel => 'कुल';

  @override
  String get reportsNavDailyReportLabel => 'दैनिक रिपोर्ट';

  @override
  String get reportsNavInventoryLabel => 'Inventory';

  @override
  String get reportsNavInvoiceStatusLabel => 'इनवॉइस स्थिति';

  @override
  String get reportsNavReceivablesLabel => 'प्राप्य';

  @override
  String get reportsNavRevenueLabel => 'राजस्व';

  @override
  String get reportsNavTaxLabel => 'टैक्स';

  @override
  String get reportsInventoryBlockedValueLabel => 'Inventory Value Blocked';

  @override
  String get reportsInventoryPotentialSaleValueLabel => 'Potential Sale Value';

  @override
  String get reportsInventoryLockedProfitLabel => 'Profit Locked in Stock';

  @override
  String get reportsInventoryTotalUnitsLabel => 'Total Units';

  @override
  String get reportsInventoryProductCountLabel => 'Products Tracked';

  @override
  String get reportsInventoryBreakdownTitle => 'Product Breakdown';

  @override
  String get reportsNoInventoryDataMessage => 'No inventory data';

  @override
  String get reportsInventoryProductColumnLabel => 'Product';

  @override
  String get reportsInventoryStockColumnLabel => 'Stock';

  @override
  String get reportsInventoryPurchasePriceColumnLabel => 'Purchase Price';

  @override
  String get reportsInventoryStockValueColumnLabel => 'Stock Value';

  @override
  String get reportsInventorySaleValueColumnLabel => 'Sale Value';

  @override
  String reportsInventoryExcludedBannerMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count items are excluded from inventory value — they\'re services or have unlimited stock tracking on.',
      one:
          '1 item is excluded from inventory value — it\'s a service or has unlimited stock tracking on.',
    );
    return '$_temp0';
  }

  @override
  String get reportsNoCustomerDataMessage => 'इस अवधि में कोई ग्राहक डेटा नहीं';

  @override
  String get reportsNoCustomersMatchSearchMessage =>
      'इस खोज से कोई ग्राहक मेल नहीं खाता';

  @override
  String get reportsNoCustomersWithInvoicesMessage =>
      'इनवॉइस वाले कोई ग्राहक नहीं';

  @override
  String get reportsNoDueDateLabel => 'कोई देय तिथि नहीं';

  @override
  String get reportsNoInvoiceDataMessage => 'इस अवधि में कोई इनवॉइस डेटा नहीं';

  @override
  String get reportsNoInvoicesInPeriodMessage => 'इस अवधि में कोई इनवॉइस नहीं';

  @override
  String get reportsNoInvoicesMatchFilterMessage =>
      'इस फ़िल्टर से कोई इनवॉइस मेल नहीं खाता';

  @override
  String get reportsNoOutstandingInvoicesMessage => 'कोई बकाया इनवॉइस नहीं';

  @override
  String get reportsNoProductDataMessage => 'इस अवधि में कोई उत्पाद डेटा नहीं';

  @override
  String get reportsNoSalesInPeriodMessage => 'इस अवधि में कोई बिक्री नहीं';

  @override
  String get reportsNoStatementActivityMessage =>
      'इस ग्राहक के लिए कोई स्टेटमेंट गतिविधि नहीं';

  @override
  String get reportsNoTaxableItemsMessage =>
      'इस अवधि में कोई कर योग्य वस्तु नहीं';

  @override
  String get reportsNoTransactionsMessage => 'इस अवधि में कोई लेन-देन नहीं';

  @override
  String get reportsOpeningLabel => 'प्रारंभिक शेष';

  @override
  String get reportsOverviewLabel => 'अवलोकन';

  @override
  String get reportsPaymentStatusBreakdownTitle => 'भुगतान स्थिति विवरण';

  @override
  String get reportsPeriodSectionLabel => 'अवधि';

  @override
  String get reportsPresetLast30DaysLabel => 'पिछले 30 दिन';

  @override
  String get reportsPresetLast3MonthsLabel => 'पिछले 3 महीने';

  @override
  String get reportsPresetLast6MonthsLabel => 'पिछले 6 महीने';

  @override
  String get reportsPresetLastFYLabel => 'पिछला वित्त वर्ष';

  @override
  String get reportsPresetThisFYLabel => 'इस वित्त वर्ष';

  @override
  String get reportsPresetThisYearLabel => 'इस वर्ष';

  @override
  String get reportsProductServiceColumnLabel => 'उत्पाद / सेवा';

  @override
  String get reportsProfitLabel => 'लाभ';

  @override
  String get reportsQuotationsIssuedLabel => 'जारी किए गए कोटेशन';

  @override
  String get reportsRankByProfitLabel => 'रैंक: लाभ';

  @override
  String get reportsRankByRevenueLabel => 'रैंक: राजस्व';

  @override
  String get reportsReferenceColumnLabel => 'संदर्भ';

  @override
  String get reportsSalesColumnLabel => 'बिक्री';

  @override
  String get reportsSaveCsvReportTitle => 'CSV रिपोर्ट सहेजें';

  @override
  String get reportsSavePdfReportTitle => 'PDF रिपोर्ट सहेजें';

  @override
  String reportsSavedAtMessage(String path) {
    return 'सहेजा गया: $path';
  }

  @override
  String get reportsSelectCustomerTitle => 'ग्राहक चुनें';

  @override
  String get reportsSelectDailyRangeMaxDaysHelpText =>
      'तिथि या तिथि सीमा चुनें (अधिकतम 31 दिन)';

  @override
  String get reportsSelectDateRangeMaxYearHelpText =>
      'तिथि सीमा चुनें (अधिकतम 1 वर्ष)';

  @override
  String get reportsShareLabel => 'हिस्सा';

  @override
  String reportsShowingInvoicesDatedLabel(String range) {
    return '$range की तिथि वाले इनवॉइस दिखाए जा रहे हैं';
  }

  @override
  String reportsShowingRangeLabel(int start, int end, int total) {
    return '$start – $end / $total';
  }

  @override
  String get reportsSlColumnLabel => 'क्र.सं.';

  @override
  String get reportsStatementsLabel => 'स्टेटमेंट';

  @override
  String get reportsTaxCollectedByRateTitle => 'दर के अनुसार एकत्रित कर';

  @override
  String get reportsTaxCollectedLabel => 'एकत्रित कर';

  @override
  String get reportsTaxableAmountLabel => 'कर योग्य राशि';

  @override
  String get reportsGrossAmountLabel => 'सकल';

  @override
  String get reportsTaxAccrualNote =>
      'इस अवधि की तारीख वाले चालानों पर लगाया गया कर — प्रोद्भवन आधार, भुगतान से पहले।';

  @override
  String get reportsTaxRateBucketsLabel => 'कर दर समूह';

  @override
  String get reportsTodayLabel => 'आज';

  @override
  String reportsTopCustomersByRevenueTitle(int count) {
    return 'राजस्व के अनुसार शीर्ष $count ग्राहक';
  }

  @override
  String reportsTopProductsByMetricTitle(int count, String metric) {
    return '$metric के अनुसार शीर्ष $count उत्पाद / सेवाएं';
  }

  @override
  String get reportsTotalBilledLabel => 'कुल बिल किया गया';

  @override
  String get reportsTotalCollectedLabel => 'कुल एकत्रित';

  @override
  String reportsTotalInvoicesCountLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कुल $countString इनवॉइस',
      one: 'कुल 1 इनवॉइस',
    );
    return '$_temp0';
  }

  @override
  String get reportsTotalInvoicesLabel => 'कुल इनवॉइस';

  @override
  String get reportsRealizedProfitLabel => 'प्राप्त लाभ';

  @override
  String get reportsTotalProfitLabel => 'कुल लाभ';

  @override
  String get reportsTotalTaxCollectedLabel => 'कुल एकत्रित कर';

  @override
  String get reportsTypeColumnLabel => 'प्रकार';

  @override
  String get reportsUnitsSoldColumnLabel => 'बेची गई इकाइयां';

  @override
  String userMgmtLoadErrorMessage(String error) {
    return 'उपयोगकर्ता लोड करने में त्रुटि: $error';
  }

  @override
  String get userMgmtAddedMessage => 'उपयोगकर्ता सफलतापूर्वक जोड़ा गया';

  @override
  String get userMgmtUpdatedMessage => 'उपयोगकर्ता सफलतापूर्वक अपडेट किया गया';

  @override
  String userMgmtSaveErrorMessage(String error) {
    return 'उपयोगकर्ता सहेजने में त्रुटि: $error';
  }

  @override
  String get userMgmtChangePasswordTitle => 'पासवर्ड बदलें';

  @override
  String userMgmtUserColonLabel(String username) {
    return 'उपयोगकर्ता: $username';
  }

  @override
  String get userMgmtCurrentPasswordLabel => 'वर्तमान पासवर्ड';

  @override
  String get userMgmtCurrentPasswordRequiredMessage =>
      'वर्तमान पासवर्ड आवश्यक है';

  @override
  String get userMgmtNewPasswordLabel => 'नया पासवर्ड';

  @override
  String get userMgmtNewPasswordRequiredMessage => 'नया पासवर्ड आवश्यक है';

  @override
  String get userMgmtPasswordMinLengthMessage =>
      'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए';

  @override
  String get userMgmtConfirmNewPasswordLabel => 'नए पासवर्ड की पुष्टि करें';

  @override
  String get userMgmtConfirmPasswordRequiredMessage =>
      'कृपया अपने पासवर्ड की पुष्टि करें';

  @override
  String get userMgmtPasswordsDoNotMatchMessage => 'पासवर्ड मेल नहीं खाते';

  @override
  String get userMgmtPasswordChangedMessage => 'पासवर्ड सफलतापूर्वक बदला गया';

  @override
  String get userMgmtCurrentPasswordIncorrectMessage =>
      'वर्तमान पासवर्ड गलत है';

  @override
  String get userMgmtDeleteUserTitle => 'उपयोगकर्ता हटाएं';

  @override
  String get userMgmtDeleteUserConfirmLabel =>
      'क्या आप वाकई इस उपयोगकर्ता को हटाना चाहते हैं:';

  @override
  String get userMgmtActionCannotBeUndoneMessage =>
      'यह क्रिया पूर्ववत नहीं की जा सकती।';

  @override
  String get userMgmtDeletedMessage => 'उपयोगकर्ता सफलतापूर्वक हटाया गया';

  @override
  String get userMgmtCantDeleteOwnAccountMessage =>
      'आप अपना खुद का खाता नहीं हटा सकते';

  @override
  String get userMgmtCantDemoteLastAdminMessage =>
      'आप एकमात्र एडमिन की भूमिका नहीं बदल सकते';

  @override
  String get userMgmtCantChangeOwnRoleMessage =>
      'आप अपनी खुद की भूमिका नहीं बदल सकते';

  @override
  String get userMgmtUsernameTakenMessage =>
      'यह उपयोगकर्ता नाम पहले से मौजूद है';

  @override
  String get userMgmtDeleteSelectedTitle => 'चयनित उपयोगकर्ताओं को हटाएं?';

  @override
  String userMgmtBulkDeleteBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यह स्थायी रूप से $count उपयोगकर्ताओं को हटा देगा। यह क्रिया पूर्ववत नहीं की जा सकती।',
      one:
          'यह स्थायी रूप से 1 उपयोगकर्ता को हटा देगा। यह क्रिया पूर्ववत नहीं की जा सकती।',
    );
    return '$_temp0';
  }

  @override
  String get userMgmtOwnAccountSkippedMessage =>
      'आपका अपना खाता चयन में था लेकिन इसे छोड़ दिया जाएगा।';

  @override
  String userMgmtBulkDeletedMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count उपयोगकर्ता हटाए गए',
      one: '1 उपयोगकर्ता हटाया गया',
    );
    return '$_temp0';
  }

  @override
  String userMgmtBulkDeleteErrorMessage(String error) {
    return 'उपयोगकर्ताओं को हटाने में त्रुटि: $error';
  }

  @override
  String get userMgmtTitle => 'उपयोगकर्ता प्रबंधन';

  @override
  String get userMgmtSubtitle =>
      'एप्लिकेशन उपयोगकर्ताओं और एक्सेस अनुमतियों का प्रबंधन करें';

  @override
  String get userMgmtAddUserButton => 'उपयोगकर्ता जोड़ें';

  @override
  String get userMgmtSearchHint => 'नाम या भूमिका द्वारा उपयोगकर्ता खोजें…';

  @override
  String get userMgmtFilterByRoleTooltip => 'भूमिका के अनुसार फ़िल्टर करें';

  @override
  String get userMgmtAllRolesLabel => 'सभी भूमिकाएं';

  @override
  String get userMgmtAllLabel => 'सभी';

  @override
  String userMgmtRoleColonLabel(String role) {
    return 'भूमिका: $role';
  }

  @override
  String get userMgmtColUser => 'उपयोगकर्ता';

  @override
  String get userMgmtColRole => 'भूमिका';

  @override
  String get userMgmtYouBadgeLabel => 'आप';

  @override
  String get userMgmtDeleteSelectedMenuLabel => 'चयनित हटाएं';

  @override
  String get userMgmtBulkActionsTooltip => 'बल्क क्रियाएं';

  @override
  String get userMgmtBulkActionsLabel => 'बल्क क्रियाएं';

  @override
  String userMgmtShowingRangeLabel(int from, int to, int total) {
    return 'कुल $total उपयोगकर्ताओं में से $from से $to दिखा रहे हैं';
  }

  @override
  String get userMgmtNoUsersFoundMessage => 'कोई उपयोगकर्ता नहीं मिला';

  @override
  String get userMgmtAddNewUserTitle => 'नया उपयोगकर्ता जोड़ें';

  @override
  String get userMgmtEditUserTitle => 'उपयोगकर्ता संपादित करें';

  @override
  String get userMgmtUsernameRequiredLabel => 'उपयोगकर्ता नाम *';

  @override
  String get userMgmtEnterUsernameHint => 'उपयोगकर्ता नाम दर्ज करें';

  @override
  String get userMgmtUsernameRequiredMessage => 'उपयोगकर्ता नाम आवश्यक है';

  @override
  String get userMgmtUsernameMinLengthMessage =>
      'उपयोगकर्ता नाम कम से कम 3 अक्षरों का होना चाहिए';

  @override
  String get userMgmtPasswordRequiredLabel => 'पासवर्ड *';

  @override
  String get userMgmtEnterPasswordHint => 'पासवर्ड दर्ज करें';

  @override
  String get userMgmtPasswordRequiredMessage => 'पासवर्ड आवश्यक है';

  @override
  String get userMgmtMinimum6CharsMessage => 'न्यूनतम 6 अक्षर';

  @override
  String get userMgmtRoleRequiredLabel => 'भूमिका *';

  @override
  String get userMgmtRoleRequiredMessage => 'भूमिका आवश्यक है';

  @override
  String get userMgmtSaveUserButton => 'उपयोगकर्ता सहेजें';

  @override
  String get userMgmtThisIsYourAccountMessage => 'यह आपका खाता है';

  @override
  String get invoiceSettingsAppBarTitle => 'इनवॉइस सेटिंग्स';

  @override
  String get invoiceSettingsSavedMessage =>
      'इनवॉइस सेटिंग्स सफलतापूर्वक सहेजी गईं!';

  @override
  String get invoiceSettingsSectionGeneral => 'सामान्य';

  @override
  String get invoiceSettingsSectionBranding => 'ब्रांडिंग';

  @override
  String get invoiceSettingsSectionTax => 'टैक्स और GST';

  @override
  String get invoiceSettingsSectionItems => 'इनवॉइस आइटम';

  @override
  String get invoiceSettingsSectionSuppliers => 'आपूर्तिकर्ता';

  @override
  String get settingsEnablePurchaseBillsSuppliersLabel =>
      'खरीद बिल और आपूर्तिकर्ता सक्षम करें';

  @override
  String get settingsEnablePurchaseBillsSuppliersSubtitle =>
      'डैशबोर्ड मेनू में खरीद बिल और आपूर्तिकर्ता दिखाता है';

  @override
  String get invoiceSettingsSectionCustomer => 'Customer Details';

  @override
  String get invoiceSettingsSectionColumns => 'Invoice Columns';

  @override
  String get invoiceSettingsColumnsSectionHint =>
      'Choose which columns appear in the invoice PDF items table. Item Name, Price and Total are always shown.';

  @override
  String get invoiceSettingsShowSlNoLabel => 'Sl No column';

  @override
  String get invoiceSettingsShowSlNoSubtitle =>
      'Print the serial-number column on A4/Letter invoices';

  @override
  String get invoiceSettingsColumnHsnLabel => 'HSN/SAC column';

  @override
  String get invoiceSettingsColumnHsnSubtitle =>
      'Print the HSN/SAC code column (tied to Show GST Fields)';

  @override
  String get invoiceSettingsColumnTaxLabel => 'Show tax column';

  @override
  String get invoiceSettingsColumnTaxSubtitle =>
      'Show the tax % and amount for each item, for global and per-item tax';

  @override
  String get invoiceSettingsSplitCgstSgstLabel => 'Split CGST / SGST';

  @override
  String get invoiceSettingsSplitCgstSgstSubtitle =>
      'Split the tax into CGST/SGST, or IGST for interstate (India GST)';

  @override
  String get invoiceSettingsColumnRequiredSubtitle => 'Always shown';

  @override
  String get invoiceSettingsColumnItemNameLabel => 'Item Name column';

  @override
  String get invoiceSettingsColumnPriceLabel => 'Price / Rate column';

  @override
  String get invoiceSettingsColumnTotalLabel => 'Total column';

  @override
  String get invoiceSettingsCustomerSectionHint =>
      'Choose which customer details print on invoice PDFs and thermal receipts. A field only shows when it\'s enabled and the customer has a value for it. Customer name is always shown.';

  @override
  String get invoiceSettingsShowCustomerBusinessNameLabel =>
      'Show Business Name';

  @override
  String get invoiceSettingsShowCustomerBusinessNameSubtitle =>
      'Print the customer\'s business name under their name';

  @override
  String get invoiceSettingsShowCustomerAddressLabel => 'Show Address';

  @override
  String get invoiceSettingsShowCustomerAddressSubtitle =>
      'Print the customer\'s address in the Bill To block';

  @override
  String get invoiceSettingsShowCustomerPhoneLabel => 'Show Phone';

  @override
  String get invoiceSettingsShowCustomerPhoneSubtitle =>
      'Print the customer\'s phone number';

  @override
  String get invoiceSettingsShowCustomerEmailLabel => 'Show Email';

  @override
  String get invoiceSettingsShowCustomerEmailSubtitle =>
      'Print the customer\'s email address (not shown on thermal receipts)';

  @override
  String get invoiceSettingsShowCustomerGstinLabel => 'Show GSTIN / Tax ID';

  @override
  String get invoiceSettingsShowCustomerGstinSubtitle =>
      'Print the customer\'s GSTIN / tax id (requires GST fields on)';

  @override
  String get invoiceSettingsCustomerFieldsHeader => 'ग्राहक फ़ील्ड';

  @override
  String get invoiceSettingsCustomerFieldsHint =>
      'ग्राहकों और इनवॉइस पर दर्ज किए जा सकने वाले अतिरिक्त विवरण। हर एक केवल चालू होने पर ही ग्राहक और इनवॉइस फ़ॉर्म में दिखता है और PDF पर छपता है।';

  @override
  String get invoiceSettingsShippingAddressLabel => 'अलग शिपिंग पता';

  @override
  String get invoiceSettingsShippingAddressSubtitle =>
      'शिप टू नाम, फ़ोन और पता जोड़ें। बिलिंग पते जैसा होने पर केवल एक ब्लॉक छपता है';

  @override
  String get invoiceSettingsCustomerDobLabel => 'जन्म तिथि';

  @override
  String get invoiceSettingsCustomerDobSubtitle =>
      'ग्राहक की जन्म तिथि दर्ज करें। दर्ज होने पर उम्र उसी से गणना की जाती है';

  @override
  String get invoiceSettingsCustomerAgeLabel => 'उम्र';

  @override
  String get invoiceSettingsCustomerAgeSubtitle =>
      'ग्राहक की उम्र दर्ज करें। केवल तब उपयोग होती है जब जन्म तिथि न हो';

  @override
  String get invoiceSettingsCustomerGenderLabel => 'लिंग';

  @override
  String get invoiceSettingsCustomerGenderSubtitle =>
      'ग्राहक का लिंग दर्ज करें (पुरुष / महिला / अन्य)';

  @override
  String get invoiceSettingsCustomerCustomFieldsLabel => 'ग्राहक कस्टम फ़ील्ड';

  @override
  String get invoiceSettingsCustomerCustomFieldsSubtitle =>
      'अपने ग्राहक फ़ील्ड बनाएँ (जैसे मरीज़ ID, ब्लड ग्रुप) और हर ग्राहक पर भरें';

  @override
  String get invoiceSettingsCustomerCustomFieldHint => 'जैसे मरीज़ ID';

  @override
  String get invoiceSettingsPrintOnPdfLabel => 'PDF पर प्रिंट करें';

  @override
  String get invoiceSettingsPrintOnPdfSubtitle =>
      'इस फ़ील्ड को इनवॉइस PDF और थर्मल रसीदों पर दिखाएँ';

  @override
  String get customFieldPrintedOnPdfTooltip =>
      'PDF पर प्रिंट होता है — छिपाने के लिए क्लिक करें';

  @override
  String get customFieldNotPrintedOnPdfTooltip =>
      'PDF पर प्रिंट नहीं होता — प्रिंट करने के लिए क्लिक करें';

  @override
  String customFieldMaxReachedHint(int max) {
    return 'आप अधिकतम $max फ़ील्ड जोड़ सकते हैं।';
  }

  @override
  String get customerFieldDobLabel => 'जन्म तिथि';

  @override
  String get customerFieldClearDobTooltip => 'जन्म तिथि साफ़ करें';

  @override
  String get customerFieldAgeLabel => 'उम्र';

  @override
  String get customerFieldAgeFromDobHelper => 'जन्म तिथि से गणना की गई';

  @override
  String get customerFieldAgeInvalidMessage => '0 से 150 के बीच उम्र दर्ज करें';

  @override
  String get customerFieldGenderLabel => 'लिंग';

  @override
  String get customerFieldGenderNotSpecified => 'निर्दिष्ट नहीं';

  @override
  String get customerFieldGenderMale => 'पुरुष';

  @override
  String get customerFieldGenderFemale => 'महिला';

  @override
  String get customerFieldGenderOther => 'अन्य';

  @override
  String get customerFieldShippingSameAsBillingLabel =>
      'शिपिंग पता बिलिंग पते जैसा';

  @override
  String get customerFieldShipToNotPrintedHint =>
      'यह चुना होने पर PDF पर केवल बिलिंग पता छपता है।';

  @override
  String get customerFieldShipToHeader => 'शिप टू';

  @override
  String get createInvoiceCustomerDetailsDialogTitle => 'ग्राहक विवरण';

  @override
  String get customerFieldPersonalDetailsHeader => 'व्यक्तिगत विवरण';

  @override
  String get customerFieldAdditionalDetailsHeader => 'अतिरिक्त विवरण';

  @override
  String get customerFieldCopyFromBillingButton => 'बिलिंग से कॉपी करें';

  @override
  String get customerFieldRecipientNameLabel => 'प्राप्तकर्ता का नाम';

  @override
  String get customerFieldRecipientPhoneLabel => 'प्राप्तकर्ता का फ़ोन';

  @override
  String get customerFieldShippingAddressLabel => 'शिपिंग पता';

  @override
  String get customerFieldShippingAddressRequiredMessage =>
      'शिपिंग पता दर्ज करें, या \"बिलिंग पते जैसा\" चुनें';

  @override
  String get customerMgmtCsvDescShippingName => 'शिप टू प्राप्तकर्ता का नाम';

  @override
  String get customerMgmtCsvDescShippingPhone => 'शिप टू प्राप्तकर्ता का फ़ोन';

  @override
  String get customerMgmtCsvDescShippingAddress =>
      'शिप टू पता। खाली = बिलिंग पते जैसा';

  @override
  String get customerMgmtCsvDescDob =>
      'जन्म तिथि, yyyy-MM-dd (जैसे 1990-06-15)';

  @override
  String get customerMgmtCsvDescAge =>
      'वर्षों में उम्र (केवल तब जब dob खाली हो)';

  @override
  String get customerMgmtCsvDescGender => 'male, female या other';

  @override
  String get customerMgmtCsvDescCustomField =>
      'हर ग्राहक कस्टम फ़ील्ड के लिए एक कॉलम, हेडर custom:<फ़ील्ड का नाम> (जैसे custom:Patient ID)';

  @override
  String get invoiceSettingsShowTimeInPdfLabel => 'Show Time on PDF';

  @override
  String get invoiceSettingsShowTimeInPdfSubtitle =>
      'Append the invoice creation time next to the date on PDFs and thermal receipts';

  @override
  String get invoiceSettingsTimeFormatLabel => 'Time Format';

  @override
  String get invoiceSettingsTimeFormat24 => '24-hour (14:30)';

  @override
  String get invoiceSettingsTimeFormat12 => '12-hour (2:30 PM)';

  @override
  String get invoiceSettingsPrefixLabel => 'इनवॉइस प्रीफ़िक्स';

  @override
  String get invoiceSettingsStartingNumberHelper =>
      'पहला इनवॉइस इस नंबर से शुरू होगा';

  @override
  String get invoiceSettingsStartingNumberLockedMessage =>
      'इनवॉइस मौजूद रहते हुए प्रारंभ संख्या नहीं बदली जा सकती। कृपया सभी इनवॉइस/कोटेशन (ट्रैश सहित) स्थायी रूप से हटाएं और पुनः प्रयास करें।';

  @override
  String get invoiceSettingsQuantityColumnLabel => 'मात्रा कॉलम लेबल';

  @override
  String get invoiceSettingsQuantityColumnHint => 'जैसे Words, Hours, Units';

  @override
  String get invoiceSettingsQuantityColumnHelper =>
      'डिफ़ॉल्ट \"Qty\" उपयोग करने के लिए खाली छोड़ें';

  @override
  String get invoiceSettingsAdditionalInfoLabel => 'अतिरिक्त जानकारी';

  @override
  String get invoiceSettingsThankYouNoteLabel => 'धन्यवाद नोट';

  @override
  String get invoiceSettingsHideInvoiceNumberLabel =>
      'डिफ़ॉल्ट रूप से इनवॉइस नंबर छिपाएं';

  @override
  String get invoiceSettingsHideInvoiceNumberSubtitle =>
      'नया इनवॉइस बनाते समय डिफ़ॉल्ट रूप से \"PDF में इनवॉइस नंबर छिपाएं\" सक्षम करें।';

  @override
  String get invoiceSettingsTaxRateHint => 'जैसे 18';

  @override
  String get invoiceSettingsTaxRateHelper => 'नए इनवॉइस पर लागू होता है';

  @override
  String get invoiceSettingsTaxEnabledLabel => 'डिफ़ॉल्ट रूप से टैक्स सक्षम';

  @override
  String get invoiceSettingsTaxEnabledSubtitle =>
      'नया इनवॉइस बनाते समय डिफ़ॉल्ट रूप से टैक्स टॉगल सक्षम करें।';

  @override
  String get invoiceSettingsTaxModeLabel => 'डिफ़ॉल्ट टैक्स दर मोड';

  @override
  String get invoiceSettingsAppliesNewInvoicesOnly =>
      'केवल नए इनवॉइस पर लागू होता है';

  @override
  String get invoiceSettingsTaxModeGlobal => 'समग्र';

  @override
  String get invoiceSettingsTaxModePerItem => 'प्रति आइटम';

  @override
  String get invoiceSettingsShowGstFieldsLabel => 'GST फ़ील्ड दिखाएं';

  @override
  String get invoiceSettingsShowGstFieldsSubtitle =>
      'इनवॉइस, PDF और CSV एक्सपोर्ट पर GSTIN फ़ील्ड (HSN/SAC) दिखाएं';

  @override
  String get invoiceSettingsShowCgstSgstLabel => 'CGST/SGST दिखाएं';

  @override
  String get invoiceSettingsShowCgstSgstSubtitle =>
      'इनवॉइस पर टैक्स को CGST + SGST में विभाजित करें (केवल भारत)।';

  @override
  String get invoiceSettingsDefaultGstTitleLabel =>
      'डिफ़ॉल्ट GST इनवॉइस शीर्षक';

  @override
  String get invoiceSettingsDefaultTaxTitleLabel =>
      'डिफ़ॉल्ट टैक्स इनवॉइस शीर्षक';

  @override
  String get invoiceSettingsGstTitleHelperGst =>
      'नए इनवॉइस पर पूर्व-चयनित — जैसे GST कंपोज़िशन स्कीम व्यापारियों के लिए \"Bill of Supply\"';

  @override
  String get invoiceSettingsGstTitleHelperGeneric => 'नए इनवॉइस पर पूर्व-चयनित';

  @override
  String get invoiceSettingsShowRoundOffLabel => 'राउंड ऑफ दिखाएं';

  @override
  String get invoiceSettingsShowRoundOffSubtitle =>
      'इनवॉइस PDF पर राउंड ऑफ पंक्ति + नेट राशि (निकटतम तक) और शब्दों में राशि दिखाएं।';

  @override
  String get invoiceSettingsShowAliasNameLabel => 'PDF में उपनाम दिखाएं';

  @override
  String get invoiceSettingsShowAliasNameSubtitle =>
      'PDF पर उत्पाद के वास्तविक नाम के बजाय उसका स्थानीय-भाषा उपनाम (यदि सेट है) प्रिंट करें';

  @override
  String get invoiceSettingsShowDescriptionLabel => 'उत्पाद विवरण दिखाएं';

  @override
  String get invoiceSettingsShowDescriptionSubtitle =>
      'प्रत्येक आइटम का विवरण A4 PDF में उसके नीचे एक पंक्ति के रूप में छापें (थर्मल रसीदों पर नहीं)';

  @override
  String get invoiceSettingsDescriptionNewLineLabel => 'विवरण नई पंक्ति में';

  @override
  String get invoiceSettingsDescriptionNewLineSubtitle =>
      'विवरण को आइटम के नाम के नीचे एक पंक्ति के बजाय आइटम के नीचे पूरी-चौड़ाई की पंक्ति के रूप में छापें';

  @override
  String get invoiceSettingsAllowFractionalQtyLabel =>
      'भिन्नात्मक मात्रा की अनुमति दें';

  @override
  String get invoiceSettingsAllowFractionalQtySubtitle =>
      'दशमलव मात्रा सक्षम करें (जैसे 1.5 घंटे, 0.5 किग्रा)';

  @override
  String get invoiceSettingsShowQuantityLabel => 'मात्रा फ़ील्ड दिखाएं';

  @override
  String get invoiceSettingsShowQuantitySubtitle =>
      'सेवा-आधारित बिलिंग के लिए मात्रा छिपाएं; मूल्य कॉलम \"दर\" बन जाता है';

  @override
  String get invoiceSettingsShowDiscountLabel => 'छूट कॉलम दिखाएं';

  @override
  String get invoiceSettingsShowDiscountSubtitle =>
      'आइटम-स्तरीय छूट का उपयोग न करने वाले ग्राहकों के लिए छूट कॉलम छिपाएं';

  @override
  String get invoiceSettingsShowTypeTagLabel => 'उत्पाद/सेवा टैग दिखाएं';

  @override
  String get invoiceSettingsShowTypeTagSubtitle =>
      'प्रत्येक इनवॉइस आइटम पर उत्पाद/सेवा लेबल दिखाएं या छिपाएं';

  @override
  String get invoiceSettingsAllowDuplicateItemsLabel =>
      'डुप्लिकेट इनवॉइस आइटम की अनुमति दें';

  @override
  String get invoiceSettingsAllowDuplicateItemsSubtitle =>
      'एक ही उत्पाद को इनवॉइस में एक से अधिक बार जोड़ने की अनुमति दें';

  @override
  String get invoiceSettingsShowPrevBalanceLabel => 'पिछला बकाया शेष दिखाएं';

  @override
  String get invoiceSettingsShowPrevBalanceSubtitle =>
      'इनवॉइस PDF पर गणना की गई पिछली बकाया राशि दिखाएं';

  @override
  String get invoiceSettingsLogoPositionLabel => 'कंपनी लोगो स्थिति';

  @override
  String get invoiceSettingsLogoSizeLabel => 'कंपनी लोगो आकार';

  @override
  String get commonLeftLabel => 'बाएं';

  @override
  String get commonRightLabel => 'दाएं';

  @override
  String get invoiceSettingsSignatureImageLabel => 'हस्ताक्षर छवि';

  @override
  String get invoiceSettingsSignatureImageSubtitle =>
      'इनवॉइस पर अधिकृत हस्ताक्षर के रूप में मुद्रित';

  @override
  String get invoiceSettingsChangeSignatureButton => 'हस्ताक्षर बदलें';

  @override
  String get invoiceSettingsUploadSignatureButton => 'हस्ताक्षर अपलोड करें';

  @override
  String get invoiceSettingsSignatureSizeLabel => 'हस्ताक्षर आकार';

  @override
  String get invoiceSettingsSignaturePositionLabel => 'हस्ताक्षर स्थिति';

  @override
  String get invoiceSettingsWatermarkImageLabel => 'वॉटरमार्क छवि';

  @override
  String get invoiceSettingsWatermarkImageSubtitle =>
      'इनवॉइस PDF पर दिखाया जाता है (थर्मल रसीदों पर मुद्रित नहीं)';

  @override
  String get invoiceSettingsChangeWatermarkButton => 'वॉटरमार्क बदलें';

  @override
  String get invoiceSettingsUploadWatermarkButton => 'वॉटरमार्क अपलोड करें';

  @override
  String get invoiceSettingsWatermarkPlacementLabel => 'वॉटरमार्क स्थान';

  @override
  String get invoiceSettingsWatermarkPlacementItemsTable => 'आइटम तालिका';

  @override
  String get invoiceSettingsWatermarkPlacementFullPage => 'पूरा पृष्ठ';

  @override
  String invoiceSettingsOpacityLabel(int value) {
    return 'अपारदर्शिता: $value%';
  }

  @override
  String invoiceSettingsPercentValueLabel(int value) {
    return '$value%';
  }

  @override
  String get invoiceSettingsPromoTitle => 'अपने इनवॉइस पर और फ़ील्ड चाहिए?';

  @override
  String get invoiceSettingsPromoBody =>
      'PO नंबर, प्रोजेक्ट कोड, विभाग या कोई भी कस्टम फ़ील्ड जोड़ें।';

  @override
  String get invoiceSettingsPromoButton => 'विकल्प देखें';

  @override
  String get pdfSettingsTitle => 'पीडीएफ सेटिंग्स';

  @override
  String get pdfSettingsSubtitle =>
      'इनवॉइस, कोटेशन और रसीद पीडीएफ टेम्पलेट्स को अनुकूलित करें';

  @override
  String get pdfSettingsResetToDefaultButton => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get pdfSettingsSaveSettingsButton => 'सेटिंग्स सहेजें';

  @override
  String get pdfSettingsTemplatesLabel => 'टेम्पलेट्स';

  @override
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize) {
    return '$pageSize के लिए कोई टेम्पलेट नहीं';
  }

  @override
  String get pdfSettingsSavedSnackbar => 'पीडीएफ सेटिंग्स सहेजी गईं';

  @override
  String get commonActiveLabel => 'सक्रिय';

  @override
  String get commonUnavailableLabel => 'अनुपलब्ध';

  @override
  String get pdfSettingsDisplayOptionsLabel => 'प्रदर्शन विकल्प';

  @override
  String get pdfSettingsShowTotalQtyRowLabel => 'कुल मात्रा पंक्ति दिखाएं';

  @override
  String get pdfSettingsOrientationLabel => 'Orientation';

  @override
  String get pdfSettingsOrientationPortrait => 'Portrait';

  @override
  String get pdfSettingsOrientationLandscape => 'Landscape';

  @override
  String get pdfSettingsMetadataColumnsLabel => 'Product metadata columns';

  @override
  String get pdfSettingsMetadataColumnsHint =>
      'Print product metadata as extra columns in the items table.';

  @override
  String get pdfSettingsMetadataColumnsWarning =>
      'Metadata columns print on any A4 template (not A5/A6 or thermal receipts). Each one narrows the others — if the table looks cramped, turn a few off, or switch Grid Classic to Landscape above. Values are captured when an item is added; editing the product later won\'t change past invoices.';

  @override
  String get pdfSettingsItemLayoutLabel => 'आइटम लेआउट';

  @override
  String get pdfSettingsItemLayoutTableLabel => 'तालिका';

  @override
  String get pdfSettingsItemLayoutDetailedLabel => 'विस्तृत';

  @override
  String get pdfSettingsItemLayoutHelpText =>
      'तालिका: प्रति आइटम एक पंक्ति (Sl/नाम/मात्रा/दर/कुल)। विस्तृत: नाम अपनी पंक्ति में, फिर नीचे मात्रा/दर/कुल।';

  @override
  String get pdfSettingsCompanyNameSizeLabel => 'कंपनी नाम का आकार';

  @override
  String get pdfSettingsFontSizeLabel => 'PDF टेक्स्ट का आकार';

  @override
  String get pdfSettingsSectionSizesLabel => 'सेक्शन के आकार';

  @override
  String get pdfSettingsDocTitleSizeLabel => 'दस्तावेज़ शीर्षक का आकार';

  @override
  String get pdfSettingsTableHeaderSizeLabel => 'टेबल हेडर का आकार';

  @override
  String get pdfSettingsTableItemsSizeLabel => 'टेबल आइटम का आकार';

  @override
  String get pdfSettingsTotalsSizeLabel => 'कुल राशि का आकार';

  @override
  String get pdfFontSizeSameAsOverallLabel => 'सामान्य के समान';

  @override
  String get pdfSettingsThemeColorLabel => 'थीम रंग';

  @override
  String get pdfSettingsHexErrorText => '#RRGGBB का उपयोग करें';

  @override
  String get pdfSettingsPickColorTooltip => 'रंग चयनकर्ता खोलें';

  @override
  String get pdfSettingsPickThemeColorDialogTitle => 'थीम रंग चुनें';

  @override
  String get pdfSettingsPreviewDisclaimer =>
      'पूर्वावलोकन अंतिम पीडीएफ से थोड़ा भिन्न हो सकता है।';

  @override
  String get pdfSettingsCustomTemplatePromoTitle => 'कस्टम टेम्पलेट चाहिए?';

  @override
  String get pdfSettingsCustomTemplatePromoBody =>
      'अपने ब्रांड से मेल खाता डिज़ाइन पाएं — रंग, फ़ॉन्ट और लेआउट।';

  @override
  String get pdfSettingsCustomizationOptionsButton => 'कस्टमाइज़ेशन विकल्प';

  @override
  String get pdfTemplateClassicName => 'क्लासिक';

  @override
  String get pdfTemplateClassicDescription =>
      'साफ़ संरचना के साथ पारंपरिक लेआउट';

  @override
  String get pdfTemplateModernName => 'मॉडर्न';

  @override
  String get pdfTemplateModernDescription =>
      'समकालीन स्टाइलिंग के साथ बोल्ड हेडर';

  @override
  String get pdfTemplateMinimalName => 'मिनिमल';

  @override
  String get pdfTemplateMinimalDescription => 'सरल और ध्यान भंग न करने वाला';

  @override
  String get pdfTemplateExecutiveName => 'एक्ज़ीक्यूटिव';

  @override
  String get pdfTemplateExecutiveDescription =>
      'संरचित बिलिंग ब्लॉक्स के साथ प्रीमियम व्यावसायिक लेआउट';

  @override
  String get pdfTemplateCompactName => 'कॉम्पैक्ट';

  @override
  String get pdfTemplateCompactDescription =>
      'A6 प्रिंटिंग के लिए आदर्श, स्थान-कुशल रसीद लेआउट';

  @override
  String get pdfTemplateThermalName => 'थर्मल';

  @override
  String get pdfTemplateThermalDescription =>
      '80mm और 58mm थर्मल प्रिंटर के लिए संकरा रसीद लेआउट';

  @override
  String get pdfTemplateGridClassicName => 'ग्रिड क्लासिक';

  @override
  String get pdfTemplateGridClassicDescription =>
      'A4, A5 और A6 के लिए पुराने ढंग की बॉर्डर वाली तालिका बिल';

  @override
  String get companyInfoAppBarTitle => 'कंपनी जानकारी';

  @override
  String get companyInfoUploadLogoLabel => 'लोगो अपलोड करें';

  @override
  String get companyInfoClickToBrowseLabel => 'ब्राउज़ करने के लिए क्लिक करें';

  @override
  String get companyInfoRemoveLogoButton => 'लोगो हटाएं';

  @override
  String get companyInfoShowOnPdfLabel => 'PDF पर दिखाएं';

  @override
  String get companyInfoLogoSectionLabel => 'कंपनी लोगो';

  @override
  String get companyInfoDetailsSectionLabel => 'कंपनी विवरण';

  @override
  String get companyInfoBusinessTypeSectionLabel => 'व्यवसाय प्रकार';

  @override
  String get companyInfoPaymentSettingsSectionLabel => 'भुगतान सेटिंग्स';

  @override
  String get companyInfoUpiAccountsSectionLabel => 'UPI खाते';

  @override
  String get companyInfoBankAccountsSectionLabel => 'बैंक खाते';

  @override
  String get fieldGstinLabel => 'GSTIN';

  @override
  String get fieldTaxVatNoLabel => 'कर/वैट नंबर';

  @override
  String get fieldPanLabel => 'PAN';

  @override
  String get fieldTinLabel => 'TIN';

  @override
  String get fieldVatRegNoLabel => 'वैट पंजीकरण संख्या';

  @override
  String get companyInfoFssaiCodeLabel => 'FSSAI कोड';

  @override
  String get companyInfoPhoneHelperText => 'कई नंबर: अल्पविराम से अलग करें';

  @override
  String get fieldWebsiteLabel => 'वेबसाइट';

  @override
  String get companyInfoBusinessTypeTitle => 'व्यवसाय प्रकार';

  @override
  String get companyInfoBusinessTypeSubtitle =>
      'उत्पाद सूची और इनवॉइस में आइटम प्रकार विकल्पों को नियंत्रित करता है';

  @override
  String get labelBoth => 'दोनों';

  @override
  String get companyInfoSetAsDefaultTooltip => 'डिफ़ॉल्ट के रूप में सेट करें';

  @override
  String get companyInfoUpiIdLabel => 'UPI ID';

  @override
  String get companyInfoAddUpiAccountButton => 'UPI खाता जोड़ें';

  @override
  String get companyInfoShowQrToggleTitle => 'इनवॉइस पर QR कोड दिखाएं';

  @override
  String get companyInfoShowQrToggleSubtitle =>
      'जनरेट किए गए PDF में स्कैन करने योग्य UPI भुगतान QR कोड जोड़ता है';

  @override
  String get companyInfoShowBankDetailsToggleTitle =>
      'इनवॉइस पर बैंक विवरण दिखाएं';

  @override
  String get companyInfoShowBankDetailsToggleSubtitle =>
      'जनरेट किए गए PDF पर बैंक खाता विवरण प्रिंट करता है';

  @override
  String get fieldBankNameLabel => 'बैंक का नाम';

  @override
  String get fieldAccountNumberLabel => 'खाता संख्या';

  @override
  String get fieldIfscCodeLabel => 'IFSC कोड';

  @override
  String get fieldIbanLabel => 'IBAN';

  @override
  String get companyInfoAddBankAccountButton => 'बैंक खाता जोड़ें';

  @override
  String get companyInfoEditBankAccountTitle => 'बैंक खाता संपादित करें';

  @override
  String get fieldBankAccountNameLabel => 'खाता नाम';

  @override
  String get tooltipShowOnInvoicePdf => 'इनवॉइस PDF पर दिखाएं';

  @override
  String get companyInfoSavedSuccessMessage =>
      'कंपनी की जानकारी सफलतापूर्वक सहेजी गई';

  @override
  String get companyInfoInvalidImageMessage => 'अमान्य छवि फ़ाइल।';

  @override
  String get companyInfoHintExampleBankName => 'जैसे HDFC बैंक';

  @override
  String get companyInfoHintExampleAccountLabel => 'जैसे मुख्य खाता';

  @override
  String get actionConfirm => 'पुष्टि करें';

  @override
  String get actionShare => 'साझा करें';

  @override
  String get appInfoTitle => 'CrizaVoise के बारे में';

  @override
  String get appInfoAppDetailsTitle => 'ऐप विवरण';

  @override
  String get appInfoAppNameLabel => 'ऐप का नाम';

  @override
  String get appInfoVersionLabel => 'संस्करण';

  @override
  String get appInfoLicenseLabel => 'लाइसेंस';

  @override
  String get appInfoDeveloperTitle => 'निर्माता';

  @override
  String get appInfoDeveloperLabel => 'निर्माता';

  @override
  String get appInfoSupportEmailLabel => 'सहायता ईमेल';

  @override
  String get appInfoCheckingLabel => 'जाँच हो रही है...';

  @override
  String get appInfoUpdateAvailableLabel => 'अपडेट उपलब्ध है';

  @override
  String get appInfoUpToDateLabel => 'अद्यतन';

  @override
  String get appInfoCheckFailedLabel => 'जाँच विफल';

  @override
  String get appInfoUpdatesTitle => 'अपडेट';

  @override
  String get appInfoCurrentVersionLabel => 'वर्तमान संस्करण';

  @override
  String get appInfoLatestVersionLabel => 'नवीनतम संस्करण';

  @override
  String get appInfoCheckNowButton => 'अभी जाँचें';

  @override
  String get backupManagementTitle => 'बैकअप प्रबंधन';

  @override
  String get backupCreateDbButton => 'DB बैकअप बनाएं';

  @override
  String get backupExportJsonButton => 'JSON निर्यात करें';

  @override
  String get backupImportButton => 'बैकअप आयात करें';

  @override
  String get backupNoBackupsFoundMessage => 'कोई बैकअप नहीं मिला';

  @override
  String backupSizeLabel(String size) {
    return 'आकार: $size';
  }

  @override
  String backupCreatedLabel(String date) {
    return 'बनाया गया: $date';
  }

  @override
  String backupLoadErrorMessage(String error) {
    return 'बैकअप लोड करने में विफल: $error';
  }

  @override
  String get backupCreatedSuccessMessage => 'बैकअप सफलतापूर्वक बनाया गया!';

  @override
  String backupCreateErrorMessage(String error) {
    return 'बैकअप बनाने में विफल: $error';
  }

  @override
  String get backupRestoreConfirmTitle => 'बैकअप पुनर्स्थापित करें';

  @override
  String get backupRestoreConfirmBody =>
      'यह सभी वर्तमान डेटा को बैकअप से बदल देगा। क्या आप सुनिश्चित हैं?';

  @override
  String backupRestoreErrorMessage(String error) {
    return 'बैकअप पुनर्स्थापित करने में विफल: $error';
  }

  @override
  String get backupDeleteConfirmTitle => 'बैकअप हटाएं';

  @override
  String get backupDeleteConfirmBody =>
      'क्या आप वाकई इस बैकअप को हटाना चाहते हैं?';

  @override
  String get backupDeletedSuccessMessage => 'बैकअप सफलतापूर्वक हटाया गया!';

  @override
  String get backupDeleteFailedMessage => 'बैकअप हटाने में विफल';

  @override
  String backupDeleteErrorMessage(String error) {
    return 'बैकअप हटाने में विफल: $error';
  }

  @override
  String get backupSavedToDownloadsMessage =>
      'बैकअप डाउनलोड फ़ोल्डर में सहेजा गया।';

  @override
  String backupDownloadErrorMessage(String error) {
    return 'बैकअप डाउनलोड करने में विफल: $error';
  }

  @override
  String backupShareErrorMessage(String error) {
    return 'बैकअप साझा करने में विफल: $error';
  }

  @override
  String backupImportErrorMessage(String error) {
    return 'बैकअप आयात करने में विफल: $error';
  }

  @override
  String get backupRestoreSuccessTitle => 'पुनर्स्थापन सफल';

  @override
  String get backupRestoreSuccessBody =>
      'डेटाबेस सफलतापूर्वक पुनर्स्थापित हो गया है।\n\nपरिवर्तनों को लागू करने के लिए ऐप को पुनः आरंभ करना होगा। कृपया एप्लिकेशन बंद करें और फिर से खोलें।';

  @override
  String get backupCloseLaterButton => 'बाद में बंद करें';

  @override
  String get backupCloseAppNowButton => 'अभी ऐप बंद करें';

  @override
  String get commonSuccessTitle => 'सफलता';

  @override
  String get commonErrorTitle => 'त्रुटि';

  @override
  String get productColumnsScreenTitle => 'उत्पाद विवरण अनुकूलित करें';

  @override
  String get productColumnsSavedMessage => 'उत्पाद कॉलम सहेजे गए।';

  @override
  String get productColumnsIntroText =>
      'चुनें कि उत्पाद जोड़ें/संपादित करें फ़ॉर्म, उत्पाद सूची और इनवॉइस लाइन आइटम में कौन से फ़ील्ड दिखाई दें। नाम और मूल्य हमेशा आवश्यक हैं।';

  @override
  String get productColumnsNameLabel => 'नाम';

  @override
  String get productColumnsPriceLabel => 'मूल्य';

  @override
  String get productColumnsAlwaysRequiredSubtitle =>
      'हमेशा दिखाया जाता है — आवश्यक।';

  @override
  String get productColumnsStockLabel => 'स्टॉक';

  @override
  String get productColumnsStockSubtitle =>
      'यदि आप कभी स्टॉक ट्रैक नहीं करते हैं तो बंद करें — उत्पाद डिफ़ॉल्ट रूप से असीमित स्टॉक मानते हैं।';

  @override
  String get productColumnsProductFieldsSectionTitle => 'उत्पाद फ़ील्ड';

  @override
  String get productColumnsAliasNameLabel => 'उपनाम';

  @override
  String get productColumnsAliasNameSubtitle =>
      'PDF/प्रिंटिंग के लिए स्थानीय-भाषा प्रदर्शन नाम।';

  @override
  String get productColumnsTaxRateLabel => 'कर दर';

  @override
  String get productColumnsTaxRateSubtitle => 'प्रति-उत्पाद कर प्रतिशत।';

  @override
  String get productColumnsHsnSacLabel => 'HSN/SAC';

  @override
  String get productColumnsHsnSacSubtitle => 'HSN या SAC कोड फ़ील्ड।';

  @override
  String get productColumnsDescriptionLabel => 'विवरण';

  @override
  String get productColumnsDescriptionSubtitle => 'स्वतंत्र-पाठ उत्पाद विवरण।';

  @override
  String get productColumnsPurchasePriceLabel => 'खरीद मूल्य';

  @override
  String get productColumnsPurchasePriceSubtitle =>
      'मार्जिन ट्रैकिंग के लिए लागत मूल्य।';

  @override
  String get productColumnsPurchasePriceAdminOnlyLabel =>
      'खरीद मूल्य: केवल एडमिन';

  @override
  String get productColumnsPurchasePriceAdminOnlySubtitle =>
      'गैर-एडमिन उपयोगकर्ताओं से खरीद मूल्य, लाभ और स्टॉक मूल्य छिपाएँ।';

  @override
  String get productColumnsStockEditAdminOnlyLabel =>
      'स्टॉक संपादन: केवल एडमिन';

  @override
  String get productColumnsStockEditAdminOnlySubtitle =>
      'गैर-एडमिन उपयोगकर्ता स्टॉक मात्रा सेट या बदल नहीं सकते, न ही CSV से उत्पाद आयात कर सकते हैं।';

  @override
  String get productColumnsDefaultDiscountLabel => 'डिफ़ॉल्ट छूट';

  @override
  String get productColumnsDefaultDiscountSubtitle =>
      'इस उत्पाद को इनवॉइस में जोड़ते समय पूर्व-भरी छूट।';

  @override
  String get productColumnsUnitLabel => 'इकाई';

  @override
  String get productColumnsUnitSubtitle =>
      'माप की इकाई (पीस, किग्रा, घंटे...)।';

  @override
  String get productColumnsProductServiceTypeLabel => 'उत्पाद/सेवा प्रकार';

  @override
  String get productColumnsProductServiceTypeSubtitle =>
      'खंडित उत्पाद बनाम सेवा चयनकर्ता।';

  @override
  String get productColumnsMetadataLabel => 'उत्पाद मेटाडेटा';

  @override
  String get productColumnsMetadataSubtitle =>
      'भंडारण स्थान, कंटेनर/बैच संख्या, समाप्ति, निर्माण तिथि, आपूर्तिकर्ता, SKU, नोट्स।';

  @override
  String get productColumnsMetaStorageLocationLabel => 'भंडारण स्थान';

  @override
  String get productColumnsMetaContainerNumberLabel => 'कंटेनर संख्या';

  @override
  String get productColumnsMetaBatchNumberLabel => 'बैच संख्या';

  @override
  String get productColumnsMetaExpiryDateLabel => 'समाप्ति तिथि';

  @override
  String get productColumnsMetaManufactureDateLabel => 'निर्माण तिथि';

  @override
  String get productColumnsMetaManufactureNameLabel => 'Manufacturer Name';

  @override
  String get productColumnsMetaSupplierNameLabel => 'आपूर्तिकर्ता नाम';

  @override
  String get productColumnsMetaSkuCodeLabel => 'SKU कोड';

  @override
  String get productColumnsMetaNotesLabel => 'नोट्स';

  @override
  String get productColumnsExtraCostLabel => 'अतिरिक्त लागत';

  @override
  String get productColumnsExtraCostSubtitle =>
      'इनवॉइस लाइन आइटम पर वैकल्पिक फ्लैट अतिरिक्त शुल्क।';

  @override
  String get settingsOptionsComingSoonMessage => 'विकल्प जल्द आ रहे हैं...';

  @override
  String get settingsNavCompanyInfoLabel => 'कंपनी जानकारी';

  @override
  String get settingsNavCompaniesLabel => 'कंपनियाँ';

  @override
  String get settingsNavTeamLabel => 'टीम';

  @override
  String get settingsNavBackupLabel => 'बैकअप';

  @override
  String get settingsNavUsersLabel => 'उपयोगकर्ता';

  @override
  String get settingsNavProductDetailsLabel => 'उत्पाद विवरण';

  @override
  String get settingsNavCustomizeLabel => 'कस्टमाइज़ करें';

  @override
  String get settingsNavAccessibilityLabel => 'सुगम्यता';

  @override
  String get settingsNavSoftwareInfoLabel => 'परिचय';

  @override
  String get companyMgmtTitle => 'कंपनियाँ प्रबंधित करें';

  @override
  String get companyMgmtActiveBadge => 'सक्रिय';

  @override
  String get companyMgmtSwitchButton => 'स्विच करें';

  @override
  String get companyMgmtSwitchConfirmTitle => 'कंपनी स्विच करें?';

  @override
  String companyMgmtSwitchConfirmBody(String name) {
    return '\"$name\" पर स्विच करने के लिए CrizaVoise पुनः आरंभ होगा।';
  }

  @override
  String get companyMgmtNewCompanyButton => '+ नई कंपनी';

  @override
  String get companyMgmtNewCompanyTitle => 'नई कंपनी';

  @override
  String get companyMgmtAdminAccountSectionLabel => 'एडमिन खाता';

  @override
  String get companyMgmtCreateButton => 'बनाएं';

  @override
  String get companyMgmtDeleteButton => 'यह कंपनी हटाएं';

  @override
  String companyMgmtDeleteConfirmTitle(String name) {
    return '\"$name\" हटाएं?';
  }

  @override
  String get companyMgmtDeleteConfirmBody =>
      'इससे इस कंपनी का सारा डेटा स्थायी रूप से हट जाएगा और इसे पूर्ववत नहीं किया जा सकता। पुष्टि के लिए कंपनी का नाम टाइप करें।';

  @override
  String get companyMgmtRenameTooltip => 'नाम बदलें';

  @override
  String get companyMgmtRenameTitle => 'कंपनी का नाम बदलें';

  @override
  String get companyMgmtNameTakenMessage => 'इस नाम की कंपनी पहले से मौजूद है';

  @override
  String companyMgmtSwitchErrorMessage(String error) {
    return 'कंपनी स्विच करने में विफल: $error';
  }

  @override
  String get companyMgmtSwitchRestartTitle => 'कंपनी स्विच हो गई';

  @override
  String get companyMgmtSwitchRestartBody =>
      'कंपनी स्विच पूरा करने के लिए CrizaVoise को पुनः आरंभ करना होगा। कृपया एप्लिकेशन बंद करके फिर से खोलें।';

  @override
  String get companyMgmtCreateRestartTitle => 'कंपनी बन गई';

  @override
  String get companyMgmtCreateRestartBody =>
      'आपकी नई कंपनी तैयार है। जारी रखने के लिए कृपया एप्लिकेशन बंद करके फिर से खोलें।';

  @override
  String get companyMgmtDeletedMessage => 'कंपनी हटा दी गई';

  @override
  String get companyMgmtDeleteRestartTitle => 'कंपनी हटा दी गई';

  @override
  String get companyMgmtDeleteRestartBody =>
      'कंपनी हटा दी गई और CrizaVoise दूसरी कंपनी में स्विच हो गया। जारी रखने के लिए कृपया एप्लिकेशन बंद करके फिर से खोलें।';

  @override
  String get companyMgmtOnlyCompanyTooltip =>
      'इसे हटाने से पहले आपके पास कम से कम एक और कंपनी होनी चाहिए';

  @override
  String get loginCompanyGearTooltip => 'कंपनियाँ प्रबंधित करें';

  @override
  String get loginCompanySelectorLabel => 'कंपनी';

  @override
  String get customizationEyebrowLabel => 'कस्टमाइज़ेशन';

  @override
  String get customizationHeadline => 'आपके व्यवसाय के लिए अनुकूलित';

  @override
  String get customizationSubtitle =>
      'जो चाहिए वह चुनें और अनुरोध भेजें। हम आपको एक व्यक्तिगत कोटेशन भेजेंगे।';

  @override
  String get customizationRecommendedBadge => 'अनुशंसित';

  @override
  String get customizationRequestButton => 'अनुरोध करें';

  @override
  String customizationDisclaimerMessage(String email) {
    return 'हर अनुरोध के लिए काम के दायरे के अनुसार अलग कोटेशन मिलता है। किसी और चीज़ के लिए $email पर लिखें।';
  }

  @override
  String get customizationPdfTemplateTitle => 'कस्टम PDF टेम्पलेट';

  @override
  String get customizationPdfTemplateDescription =>
      'अपने ब्रांड से मेल खाता इनवॉइस टेम्पलेट पाएं — आपके रंग, फ़ॉन्ट, लोगो प्लेसमेंट और लेआउट।';

  @override
  String get customizationCustomFieldsTitle => 'कस्टम फ़ील्ड्स';

  @override
  String get customizationCustomFieldsDescription =>
      'अपने इनवॉइस पर अतिरिक्त फ़ील्ड चाहिए? (PO नंबर, प्रोजेक्ट कोड, विभाग, आदि) हम आपके लिए जोड़ देंगे।';

  @override
  String get customizationWhiteLabelTitle => 'व्हाइट-लेबल / ब्रांडिंग हटाएं';

  @override
  String get customizationWhiteLabelDescription =>
      'ऐप और PDF आउटपुट से सारी CrizaVoise ब्रांडिंग हटाएं, और इसे अपनी कंपनी की पहचान से बदलें।';

  @override
  String get customizationIndustryBuildTitle => 'उद्योग-विशिष्ट निर्माण';

  @override
  String get customizationIndustryBuildDescription =>
      'अपने उद्योग के लिए अनुकूलित संस्करण चाहिए? (निर्माण, परामर्श, खुदरा, आदि) हम आपकी ज़रूरत के अनुसार वर्कफ़्लो कस्टमाइज़ करेंगे।';

  @override
  String get accessibilityCreateInvoiceLayoutSectionTitle =>
      'नया इनवॉइस बनाएँ पृष्ठ लेआउट';

  @override
  String get accessibilityClassicLayoutLabel => 'क्लासिक लेआउट';

  @override
  String get accessibilityNewLayoutLabel => 'नया लेआउट';

  @override
  String get accessibilityLayoutDescription =>
      'कौन सा \"नया इनवॉइस\" स्क्रीन डिज़ाइन उपयोग करना है चुनें।';

  @override
  String get accessibilityShortcutsSubtitle =>
      'माउस छुए बिना इनवॉइस बनाना तेज़ करें।';

  @override
  String paymentDialogInvoiceRefLabel(String number, String customer) {
    return '#$number — $customer';
  }

  @override
  String get paymentDialogInvoiceTotalLabel => 'इनवॉइस कुल';

  @override
  String get paymentDialogAmountPaidLabel => 'भुगतान की गई राशि';

  @override
  String get paymentDialogHistoryTitle => 'भुगतान इतिहास';

  @override
  String get paymentDialogNoPaymentsMessage =>
      'अभी तक कोई भुगतान दर्ज नहीं किया गया';

  @override
  String get paymentDialogFullyPaidExclaimMessage =>
      'इनवॉइस पूरी तरह भुगतान हो गया!';

  @override
  String get paymentDialogFullyPaidBannerLabel =>
      'इनवॉइस पूरी तरह भुगतान हो गया';

  @override
  String paymentDialogRecordedMessage(String symbol, String amount) {
    return 'भुगतान दर्ज किया गया। बकाया: $symbol $amount';
  }

  @override
  String paymentDialogRecordFailedMessage(String error) {
    return 'भुगतान दर्ज करने में विफल: $error';
  }

  @override
  String get paymentDialogDeleteTitle => 'भुगतान हटाएं';

  @override
  String paymentDialogDeleteConfirmBody(String receiptNumber) {
    return 'रसीद $receiptNumber हटाएं?\n\nइसे वापस नहीं लिया जा सकता।';
  }

  @override
  String get paymentDialogNewPaymentTitle => 'नया भुगतान';

  @override
  String paymentDialogAmountFieldLabel(String symbol) {
    return 'राशि ($symbol)';
  }

  @override
  String paymentDialogMaxHelperText(String symbol, String amount) {
    return 'अधिकतम: $symbol $amount';
  }

  @override
  String get paymentDialogInvalidAmountError => 'मान्य राशि दर्ज करें';

  @override
  String get paymentDialogExceedsOutstandingError => 'बकाया राशि से अधिक है';

  @override
  String get paymentDialogMethodFieldLabel => 'भुगतान विधि';

  @override
  String get paymentDialogSelectMethodHint => 'विधि चुनें';

  @override
  String get paymentDialogTaxCoveredLabel => 'कर शामिल';

  @override
  String get paymentDialogAutoCalculatedHelper => 'स्वतः गणना की गई';

  @override
  String get paymentDialogNotesFieldLabel => 'संदर्भ / टिप्पणी (वैकल्पिक)';

  @override
  String get paymentDialogNotesHint => 'जैसे: चेक नंबर, लेनदेन आईडी...';

  @override
  String get paymentDialogReceiptColLabel => 'रसीद #';

  @override
  String get paymentDialogMethodColLabel => 'विधि';

  @override
  String get paymentDialogDownloadReceiptTooltip => 'रसीद डाउनलोड करें';

  @override
  String get paymentDialogDeletePaymentTooltip => 'भुगतान हटाएं';

  @override
  String get paymentMethodCash => 'नकद';

  @override
  String get paymentMethodBankTransfer => 'बैंक ट्रांसफर';

  @override
  String get paymentMethodCheck => 'चेक';

  @override
  String get paymentMethodOnline => 'ऑनलाइन';

  @override
  String get paymentMethodUpi => 'UPI';

  @override
  String get paymentMethodOther => 'अन्य';

  @override
  String get accessibilityOptionalFeaturesSectionTitle => 'वैकल्पिक सुविधाएँ';

  @override
  String get accessibilityCashExchangeLabel => 'नकद / UPI विनिमय सेवा';

  @override
  String get accessibilityCashExchangeSubtitle =>
      'नया इनवॉइस के बाद नकद विनिमय सेवाएँ मेनू जोड़ता है, जिससे UPI ↔ नकद विनिमय, सेवा शुल्क और नकद लेन-देन दर्ज कर सकें, नकद और UPI/बैंक शेष के साथ।';

  @override
  String get accessibilityReportsAdminOnlyLabel => 'रिपोर्ट: केवल एडमिन';

  @override
  String get accessibilityReportsAdminOnlySubtitle =>
      'गैर-एडमिन उपयोगकर्ताओं से रिपोर्ट मेनू छिपाएँ।';

  @override
  String get accessibilityPurchaseBillsAdminOnlyLabel =>
      'Purchase Bills & Suppliers: Admins Only';

  @override
  String get accessibilityPurchaseBillsAdminOnlySubtitle =>
      'Hides the Purchase Bills and Suppliers menus from non-admin users.';

  @override
  String get cashExchangeCashLabel => 'नकद';

  @override
  String get cashExchangeUpiBankLabel => 'UPI/बैंक';

  @override
  String get cashExchangeTotalLabel => 'कुल शेष';

  @override
  String get cashExchangeIncomeTodayLabel => 'सेवा आय (आज)';

  @override
  String get cashExchangeIncomeMonthLabel => 'सेवा आय (इस माह)';

  @override
  String get reportsServiceIncomeLabel => 'सेवा आय';

  @override
  String get reportsTxnsLabel => 'लेन-देन';

  @override
  String get reportsInvoiceProfitLabel => 'इनवॉइस लाभ';

  @override
  String get reportsTransactionsLabel => 'लेन-देन';

  @override
  String get reportsCashExchangeTypeLabel => 'नकद विनिमय';

  @override
  String get reportsCountColumnLabel => 'संख्या';

  @override
  String get cashExchangeExpensesMonthLabel => 'खर्च (इस माह)';

  @override
  String get cashExchangeSetupTitle => 'प्रारंभिक शेष सेट करें';

  @override
  String get cashExchangeSetupMessage =>
      'इस तारीख को आपके पास मौजूद नकद और UPI/बैंक राशि दर्ज करें। इस तारीख से इनवॉइस भुगतान शेष में जुड़ते हैं।';

  @override
  String get cashExchangeSetupAdminOnlyMessage =>
      'प्रारंभिक शेष सेट करने के लिए एडमिन से कहें।';

  @override
  String get cashExchangeUpiToCash => 'UPI → नकद';

  @override
  String get cashExchangeCashToUpi => 'नकद → UPI';

  @override
  String get cashExchangeExpense => 'खर्च';

  @override
  String get cashExchangeWithdrawal => 'निकासी';

  @override
  String get cashExchangeBankDeposit => 'बैंक जमा';

  @override
  String get cashExchangeOpeningBalance => 'प्रारंभिक शेष';

  @override
  String get cashExchangeAdjustment => 'समायोजन';

  @override
  String get cashExchangeInvoicePayment => 'इनवॉइस भुगतान';

  @override
  String get cashExchangeAmountLabel => 'राशि';

  @override
  String get cashExchangeFeeLabel => 'सेवा शुल्क';

  @override
  String get cashExchangeFeePaidByLabel => 'सेवा शुल्क भुगतान माध्यम';

  @override
  String get cashExchangeFromAccountLabel => 'भुगतान खाता';

  @override
  String get cashExchangeCustomerNameLabel => 'ग्राहक का नाम (वैकल्पिक)';

  @override
  String get cashExchangeCustomerSearchHint => 'ग्राहक खोजें या नया नाम लिखें';

  @override
  String get cashExchangeCustomerPhoneLabel => 'फ़ोन (वैकल्पिक)';

  @override
  String get cashExchangeNotesLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get cashExchangeDateTimeLabel => 'तारीख और समय';

  @override
  String get cashExchangeDateLabel => 'तारीख';

  @override
  String get cashExchangeCashDeltaLabel => 'नकद बदलाव (+ / −)';

  @override
  String get cashExchangeUpiDeltaLabel => 'UPI/बैंक बदलाव (+ / −)';

  @override
  String get cashExchangeDeleteTitle => 'प्रविष्टि हटाएँ';

  @override
  String get cashExchangeDeleteMessage =>
      'यह प्रविष्टि हटाएँ? शेष दोबारा गणना किया जाएगा।';

  @override
  String get cashExchangeEditTitle => 'प्रविष्टि संपादित करें';

  @override
  String get cashExchangeEdited => 'संपादित';

  @override
  String get cashExchangeHistoryTitle => 'परिवर्तन इतिहास';

  @override
  String get cashExchangeHistoryCurrent => 'वर्तमान';

  @override
  String cashExchangeHistoryEdited(String user, String date) {
    return '$user द्वारा संपादित · $date';
  }

  @override
  String cashExchangeHistoryDeleted(String user, String date) {
    return '$user द्वारा हटाया गया · $date';
  }

  @override
  String get cashExchangeChangeLog => 'परिवर्तन लॉग';

  @override
  String get cashExchangeDeleted => 'हटाया गया';

  @override
  String get cashExchangeNoChanges => 'कोई परिवर्तन दर्ज नहीं।';

  @override
  String get cashExchangeChangeFailed =>
      'यह प्रविष्टि अब बदली नहीं जा सकती। हो सकता है यह हटा दी गई हो, या 24 घंटे की संपादन अवधि समाप्त हो गई हो।';

  @override
  String get cashExchangeEmpty => 'इस अवधि में कोई प्रविष्टि नहीं।';

  @override
  String get cashExchangePeriodToday => 'आज';

  @override
  String get cashExchangePeriodMonth => 'इस माह';

  @override
  String get cashExchangePeriodAll => 'सभी समय';

  @override
  String get cashExchangePeriodCustom => 'कस्टम तारीख';

  @override
  String get cashExchangeShowingLabel => 'दिखा रहे हैं';

  @override
  String get cashExchangeChangeDates => 'तारीखें बदलें';

  @override
  String get cashExchangeClosingBalance => 'अंतिम शेष';

  @override
  String get cashExchangeShowBalances => 'शेष दिखाएँ';

  @override
  String get cashExchangeHideBalances => 'शेष छिपाएँ';

  @override
  String get cashExchangeAllTypes => 'सभी प्रकार';

  @override
  String cashExchangeSummaryUpiToCash(
      String amount, String fee, String method) {
    return 'ग्राहक UPI/बैंक से $amount भेजता है • आप $amount नकद देते हैं • शुल्क $fee $method से';
  }

  @override
  String cashExchangeSummaryCashToUpi(
      String amount, String fee, String method) {
    return 'ग्राहक $amount नकद देता है • आप UPI/बैंक से $amount भेजते हैं • शुल्क $fee $method से';
  }

  @override
  String cashExchangeLowBalanceWarning(String balance, String account) {
    return '$account में केवल $balance उपलब्ध है।';
  }

  @override
  String get customerInfoButtonTooltip => 'संपर्क विवरण देखें';

  @override
  String get customerInfoButtonNoContactMessage =>
      'कोई संपर्क विवरण उपलब्ध नहीं है।';

  @override
  String get updateDialogTitle => 'अपडेट उपलब्ध है';

  @override
  String get updateDialogBodyMessage =>
      'CrizaVoise का नया संस्करण उपलब्ध है। नवीनतम रिलीज़ पाने के लिए डाउनलोड पेज पर जाएं।';

  @override
  String get pageSizeA4Label => 'मानक A4';

  @override
  String get pageSizeA5Label => 'मानक A5';

  @override
  String get pageSizeA6Label => 'मानक A6';

  @override
  String get pageSizeThermal80Label => 'थर्मल पेपर 80mm';

  @override
  String get pageSizeThermal58Label => 'थर्मल पेपर 58mm';

  @override
  String get dateFormatDdmmyyyyLabel => 'DD/MM/YYYY  (उदा. 15/04/2026)';

  @override
  String get dateFormatMmddyyyyLabel => 'MM/DD/YYYY  (उदा. 04/15/2026)';

  @override
  String get dateFormatDdMmmyyyyLabel => 'DD MMM YYYY  (उदा. 15 Apr 2026)';

  @override
  String get dateFormatYyyymmddLabel => 'YYYY-MM-DD  (उदा. 2026-04-15)';

  @override
  String get sizeXSmallLabel => 'बहुत छोटा';

  @override
  String get sizeSmallLabel => 'छोटा';

  @override
  String get sizeMediumLabel => 'मध्यम';

  @override
  String get sizeLargeLabel => 'बड़ा';

  @override
  String get sizeXLargeLabel => 'बहुत बड़ा';

  @override
  String get shortcutNewInvoiceDescription =>
      'नया इनवॉइस (डैशबोर्ड से) / फ़ॉर्म रीसेट करें (इनवॉइस बनाएं में)';

  @override
  String get shortcutSaveInvoiceDescription => 'इनवॉइस सहेजें / बनाएं';

  @override
  String get shortcutAddProductDescription =>
      'इस स्क्रीन पर खोजें (बिल पर: प्रोडक्ट जोड़ें)';

  @override
  String get shortcutAddCustomItemDescription => 'कस्टम आइटम जोड़ें';

  @override
  String get shortcutPreviewPdfDescription => 'इनवॉइस PDF पूर्वावलोकन करें';

  @override
  String get shortcutPrintPdfDescription => 'इनवॉइस PDF जनरेट/प्रिंट करें';

  @override
  String supplierMgmtLoadErrorMessage(String error) {
    return 'आपूर्तिकर्ता लोड करने में विफल: $error';
  }

  @override
  String get supplierMgmtAddedMessage => 'आपूर्तिकर्ता सफलतापूर्वक जोड़ा गया!';

  @override
  String get supplierMgmtUpdatedMessage =>
      'आपूर्तिकर्ता सफलतापूर्वक अपडेट किया गया!';

  @override
  String supplierMgmtSaveErrorMessage(String error) {
    return 'आपूर्तिकर्ता सहेजने में त्रुटि: $error';
  }

  @override
  String supplierMgmtOutstandingLabel(String amount) {
    return 'बकाया: $amount';
  }

  @override
  String supplierMgmtMoveToTrashBody(String name) {
    return '\"$name\" को ट्रैश में ले जाएँ? मौजूदा खरीद बिल आपूर्तिकर्ता का सहेजा हुआ नाम दिखाते रहेंगे।';
  }

  @override
  String get supplierMgmtMovedToTrashMessage =>
      'आपूर्तिकर्ता ट्रैश में ले जाया गया।';

  @override
  String get supplierMgmtRestoredMessage =>
      'आपूर्तिकर्ता पुनर्स्थापित किया गया।';

  @override
  String get supplierMgmtAddSupplierButton => 'आपूर्तिकर्ता जोड़ें';

  @override
  String get supplierMgmtTitle => 'आपूर्तिकर्ता';

  @override
  String get supplierMgmtSubtitle =>
      'उन आपूर्तिकर्ताओं को प्रबंधित करें जिनसे आप स्टॉक खरीदते हैं';

  @override
  String get supplierMgmtSearchHint =>
      'नाम, फ़ोन, या GSTIN से आपूर्तिकर्ता खोजें...';

  @override
  String get supplierMgmtColSupplier => 'आपूर्तिकर्ता';

  @override
  String get supplierMgmtColGstin => 'GSTIN';

  @override
  String supplierMgmtTotalCountLabel(int count) {
    return 'कुल: $count';
  }

  @override
  String get supplierMgmtNoSuppliersYetMessage =>
      'अभी तक कोई आपूर्तिकर्ता नहीं';

  @override
  String get supplierMgmtNoSuppliersMatchMessage =>
      'आपकी खोज से कोई आपूर्तिकर्ता मेल नहीं खाता';

  @override
  String get supplierMgmtAddNewTitle => 'नया आपूर्तिकर्ता जोड़ें';

  @override
  String get supplierMgmtEditTitle => 'आपूर्तिकर्ता संपादित करें';

  @override
  String get supplierMgmtSaveChangesButton => 'परिवर्तन सहेजें';

  @override
  String get supplierMgmtTaxVatNumberLabel => 'टैक्स/वैट नंबर (GSTIN)';

  @override
  String purchaseBillMgmtLoadErrorMessage(String error) {
    return 'खरीद बिल लोड करने में विफल: $error';
  }

  @override
  String get purchaseBillMgmtAlreadyFullyPaidMessage =>
      'यह बिल पहले ही पूरी तरह भुगतान किया जा चुका है।';

  @override
  String purchaseBillMgmtMoveToTrashBody(String billNumber) {
    return '\"$billNumber\" बिल को ट्रैश में ले जाएँ? स्टॉक वापस समायोजित हो जाएगा।';
  }

  @override
  String get purchaseBillMgmtMovedToTrashMessage =>
      'खरीद बिल ट्रैश में ले जाया गया।';

  @override
  String get purchaseBillMgmtRestoredMessage =>
      'खरीद बिल पुनर्स्थापित किया गया।';

  @override
  String get purchaseBillMgmtSortByTitle => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get purchaseBillMgmtSortDateNewest => 'तारीख (नवीनतम पहले)';

  @override
  String get purchaseBillMgmtSortDateOldest => 'तारीख (सबसे पुराना पहले)';

  @override
  String get purchaseBillMgmtSortSupplierAZ => 'आपूर्तिकर्ता (A-Z)';

  @override
  String get purchaseBillMgmtSortSupplierZA => 'आपूर्तिकर्ता (Z-A)';

  @override
  String get purchaseBillMgmtSortAmountHighest => 'राशि (सर्वाधिक पहले)';

  @override
  String get purchaseBillMgmtSortAmountLowest => 'राशि (न्यूनतम पहले)';

  @override
  String get purchaseBillMgmtFilterTitle => 'खरीद बिल फ़िल्टर करें';

  @override
  String get purchaseBillMgmtPaymentStatusLabel => 'भुगतान स्थिति';

  @override
  String get purchaseBillMgmtSearchHint =>
      'बिल नंबर या आपूर्तिकर्ता से खोजें...';

  @override
  String get purchaseBillMgmtNewBillButton => 'नया खरीद बिल';

  @override
  String get purchaseBillMgmtColBill => 'बिल';

  @override
  String get purchaseBillMgmtColBalance => 'शेष';

  @override
  String purchaseBillMgmtTotalCountLabel(int count) {
    return 'कुल: $count';
  }

  @override
  String get purchaseBillMgmtNoBillsFoundTitle => 'कोई खरीद बिल नहीं मिला';

  @override
  String get purchaseBillMgmtCreateFirstMessage =>
      'शुरू करने के लिए अपना पहला खरीद बिल बनाएँ';

  @override
  String get purchaseBillMgmtTryAdjustingMessage =>
      'अपनी खोज या फ़िल्टर समायोजित करके देखें';

  @override
  String get purchaseBillMgmtTitle => 'खरीद बिल';

  @override
  String get purchaseBillMgmtUnknownSupplierLabel => 'अज्ञात आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtNotesSectionLabel => 'नोट्स';

  @override
  String get purchaseBillMgmtItemsSectionLabel => 'आइटम';

  @override
  String get purchaseBillMgmtGrandTotalLabel => 'कुल योग';

  @override
  String get purchaseBillMgmtBillDetailsTitle => 'बिल विवरण';

  @override
  String get purchaseBillMgmtExistingSupplierLabel => 'मौजूदा आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtWalkInSupplierLabel => 'वॉक-इन आपूर्तिकर्ता';

  @override
  String get purchaseBillMgmtSupplierRequiredLabel => 'आपूर्तिकर्ता *';

  @override
  String get purchaseBillMgmtBillNumberOptionalLabel => 'बिल नंबर (वैकल्पिक)';

  @override
  String get purchaseBillMgmtAutoGenerateHint => 'स्वतः जनरेट करें';

  @override
  String get purchaseBillMgmtBillDateRequiredLabel => 'बिल तिथि *';

  @override
  String get purchaseBillMgmtPickDateTooltip => 'तारीख चुनें';

  @override
  String get purchaseBillMgmtAddAnyNotesHint => 'कोई नोट जोड़ें';

  @override
  String get purchaseBillMgmtAttachmentOptionalLabel => 'अटैचमेंट (वैकल्पिक)';

  @override
  String get purchaseBillMgmtAttachFileHint => 'फ़ाइल संलग्न करें';

  @override
  String get purchaseBillMgmtBrowseTooltip => 'ब्राउज़ करें';

  @override
  String get purchaseBillMgmtSelectSupplierMessage =>
      'कृपया एक आपूर्तिकर्ता चुनें या वॉक-इन पर स्विच करें।';

  @override
  String get purchaseBillMgmtEnterSupplierNameMessage =>
      'कृपया आपूर्तिकर्ता का नाम दर्ज करें।';

  @override
  String get purchaseBillMgmtAddAtLeastOneItemMessage =>
      'कम से कम एक आइटम जोड़ें।';

  @override
  String get purchaseBillMgmtUpdatedMessage => 'खरीद बिल अपडेट किया गया!';

  @override
  String get purchaseBillMgmtCreatedMessage => 'खरीद बिल बनाया गया!';

  @override
  String get purchaseBillMgmtDraftSavedMessage =>
      'ड्राफ़्ट सहेजा गया — स्टॉक अपडेट नहीं हुआ';

  @override
  String purchaseBillMgmtSaveErrorMessage(String error) {
    return 'खरीद बिल सहेजने में त्रुटि: $error';
  }

  @override
  String get purchaseBillMgmtEnterNameMessage => 'नाम दर्ज करें';

  @override
  String get purchaseBillMgmtAddCustomItemTitle => 'कस्टम आइटम जोड़ें';

  @override
  String get purchaseBillMgmtDescriptionOptionalLabel => 'विवरण (वैकल्पिक)';

  @override
  String get purchaseBillMgmtQuantityLabel => 'मात्रा';

  @override
  String get purchaseBillMgmtCostPerUnitLabel => 'प्रति यूनिट लागत';

  @override
  String get purchaseBillMgmtCostIncludesTaxLabel =>
      'प्रति यूनिट लागत में टैक्स शामिल है';

  @override
  String get purchaseBillMgmtEnterItemNameMessage => 'आइटम का नाम दर्ज करें';

  @override
  String get purchaseBillMgmtInvalidValueMessage => 'अमान्य';

  @override
  String get purchaseBillMgmtEditItemTitle => 'आइटम संपादित करें';

  @override
  String get purchaseBillMgmtEditItemTooltip => 'आइटम संपादित करें';

  @override
  String get purchaseBillMgmtRemoveItemTooltip => 'आइटम हटाएं';

  @override
  String get purchaseBillMgmtNoItemsAddedMessage =>
      'अभी तक कोई आइटम नहीं जोड़ा गया';

  @override
  String purchaseBillMgmtLastCostLabel(String amount) {
    return 'अंतिम लागत: $amount';
  }

  @override
  String get purchaseBillMgmtSearchProductsHint =>
      'जोड़ने के लिए उत्पाद खोजें...';

  @override
  String get purchaseBillMgmtCustomBadgeLabel => 'कस्टम';

  @override
  String get purchaseBillMgmtQtyDetailLabel => 'मात्रा';

  @override
  String get purchaseBillMgmtUnitCostDetailLabel => 'यूनिट लागत';

  @override
  String purchaseBillMgmtTaxInclusiveLabel(String rate) {
    return '$rate% सम्मिलित';
  }

  @override
  String get purchaseBillMgmtNetCostDetailLabel => 'शुद्ध लागत';

  @override
  String get purchaseBillMgmtEditPurchaseBillTitle => 'खरीद बिल संपादित करें';

  @override
  String get purchaseBillMgmtUpdateSubtitle => 'इस खरीद बिल को अपडेट करें';

  @override
  String get purchaseBillMgmtCreateSubtitle =>
      'अपने आपूर्तिकर्ता के लिए नया खरीद बिल बनाएँ';

  @override
  String get purchaseBillMgmtSaveDraftButton => 'ड्राफ्ट सहेजें';

  @override
  String get purchaseBillMgmtSavePurchaseBillButton => 'खरीद बिल सहेजें';

  @override
  String get purchaseBillMgmtSelectSupplierFromListMessage =>
      'सूची से एक आपूर्तिकर्ता चुनें';

  @override
  String get purchaseBillMgmtSearchSupplierHint => 'आपूर्तिकर्ता खोजें';

  @override
  String get purchaseBillMgmtColItem => 'आइटम';

  @override
  String get purchaseBillMgmtColCost => 'लागत';

  @override
  String get purchaseBillMgmtColTaxPercent => 'टैक्स %';

  @override
  String get purchaseBillMgmtPaymentRecordedMessage => 'भुगतान दर्ज किया गया।';

  @override
  String get invoiceSettingsMetadataColumnsGridClassicNote =>
      'Note: Metadata columns print on A4 PDF templates only (not A5/A6 or thermal receipts).';

  @override
  String get invoiceSettingsCustomFieldsPageSupportNote =>
      'Custom fields print on every PDF template except thermal receipts.';

  @override
  String get docTypeCreditNote => 'Credit Note';

  @override
  String get docTypeDebitNote => 'Debit Note';

  @override
  String returnScreenTitleReturnItems(String number) {
    return 'Return Items — $number';
  }

  @override
  String returnScreenTitleSalesReturn(String number) {
    return 'Credit Note (Sales Return) — $number';
  }

  @override
  String returnSelectedCount(int count, String amount) {
    return '$count items · $amount';
  }

  @override
  String get returnSearchHint => 'Search product or HSN';

  @override
  String get returnAllButton => 'Return all';

  @override
  String get returnOnlySelectedChip => 'Only selected';

  @override
  String get returnColProduct => 'Product';

  @override
  String get returnColSold => 'Sold';

  @override
  String get returnColReturned => 'Returned';

  @override
  String get returnColLeft => 'Left';

  @override
  String get returnColToStock => 'To stock';

  @override
  String get returnDetailsSection => 'Totals, reason & settlement';

  @override
  String get returnDiscardTitle => 'Discard this return?';

  @override
  String get returnDiscardBody => 'The quantities you entered will be lost.';

  @override
  String get returnVoidNoteTooltip => 'Void this note';

  @override
  String returnCustomerLabel(String name) {
    return 'Customer: $name';
  }

  @override
  String returnLineSold(String qty) {
    return 'Sold $qty';
  }

  @override
  String returnLineReturned(String qty) {
    return 'returned $qty';
  }

  @override
  String returnLineLeft(String qty) {
    return 'left $qty';
  }

  @override
  String get returnFieldReturn => 'Return';

  @override
  String get returnToStockTooltip => 'Return to stock';

  @override
  String get returnSubtotalLabel => 'Return subtotal';

  @override
  String get returnTotalLabel => 'Credit note total';

  @override
  String get returnReasonLabel => 'Reason';

  @override
  String get returnReasonNoteLabel => 'Reason note (optional)';

  @override
  String get returnReasonDamaged => 'Damaged / defective';

  @override
  String get returnReasonWrongItem => 'Wrong item delivered';

  @override
  String get returnReasonNotRequired => 'Not required';

  @override
  String get returnReasonQualityIssue => 'Quality issue';

  @override
  String get returnReasonOther => 'Other';

  @override
  String get returnReasonPriceRevision => 'Price revision';

  @override
  String get returnReasonGoodsReturned => 'Goods returned';

  @override
  String get returnReasonBillingCorrection => 'Billing correction';

  @override
  String get returnReasonGoodwill => 'Goodwill / discount';

  @override
  String get returnSettlementLabel => 'Settlement';

  @override
  String returnSettlementReduceInvoice(String amount) {
    return 'Reduce invoice balance (owes $amount)';
  }

  @override
  String get returnSettlementRefundNow => 'Refund now';

  @override
  String get returnSettlementRefundCash => 'Refund now (cash)';

  @override
  String get returnSettlementKeepCredit => 'Keep as customer credit';

  @override
  String get returnRefundMethodLabel => 'Refund method';

  @override
  String get returnValidationNoQty => 'Enter a quantity for at least one line.';

  @override
  String returnValidationMaxQty(String product, String qty) {
    return '$product: cannot return more than $qty.';
  }

  @override
  String returnCreatedMessage(String amount) {
    return 'Credit note created for $amount.';
  }

  @override
  String returnCreateError(String error) {
    return 'Could not create credit note: $error';
  }

  @override
  String get returnPrintVoucher => 'Refund voucher';

  @override
  String get returnsBannerTitle => 'New: Product returns';

  @override
  String get returnsBannerSubtitle =>
      'Use “Return Items” in an invoice\'s menu to take goods back, refund the customer or keep it as credit. Advanced Credit / Debit Notes can be turned on in Settings → Accessibility.';

  @override
  String get returnNotePdfTooltip => 'Note PDF';

  @override
  String get actionPrintRefundVoucher => 'Refund vouchers';

  @override
  String get returnNoRefundsMessage =>
      'No refunds recorded for this credit note';

  @override
  String get returnPickRefundTitle => 'Refund vouchers';

  @override
  String get returnCreateButton => 'Create';

  @override
  String get returnAgainstInvoiceLabel => 'Against invoice # (optional)';

  @override
  String get returnAgainstReceiptLabel => 'Against receipt #';

  @override
  String returnApplyCreditAction(String amount) {
    return 'Apply $amount credit';
  }

  @override
  String get returnCreditAppliedMessage => 'Customer credit applied.';

  @override
  String get returnNotesSectionTitle => 'Credit / Debit Notes';

  @override
  String returnCreditFromNote(String note, String amount) {
    return 'From Credit Note #$note: $amount';
  }

  @override
  String returnCreditFromNoteAgainst(
      String note, String invoice, String amount) {
    return 'From Credit Note #$note (against #$invoice): $amount';
  }

  @override
  String returnAgainstInvoiceShort(String number) {
    return 'Against #$number';
  }

  @override
  String returnAgainstInvoiceNotFound(String number) {
    return 'Invoice #$number not found for this customer';
  }

  @override
  String get returnPickInvoiceTitle => 'Select invoice';

  @override
  String get returnPickInvoiceSearchHint => 'Search invoice number';

  @override
  String get returnPickInvoiceEmpty => 'No invoices for this customer';

  @override
  String get returnSelectCustomerFirst => 'Select a customer first';

  @override
  String get productFormDuplicateTitle => 'Product already exists';

  @override
  String productFormDuplicateMessage(String name) {
    return 'A product named \"$name\" already exists. Create another one anyway?';
  }

  @override
  String get productFormCreateAnywayButton => 'Create anyway';

  @override
  String get productFormNewProductButton => 'New product';

  @override
  String get productFormPurchaseStockHelper =>
      'Opening stock. Finalizing this purchase bill adds the purchased quantity on top.';

  @override
  String get invoiceDraftBadge => 'DRAFT';

  @override
  String get createInvoiceStockShortTitle => 'Not enough stock';

  @override
  String get createInvoiceStockShortMessage =>
      'Some items have less stock than this invoice needs:';

  @override
  String createInvoiceStockShortLine(
      String product, String available, String needed, String short) {
    return '$product: in stock $available, on invoice $needed (short by $short)';
  }

  @override
  String get createInvoiceStockShortFooter =>
      'If you save, stock will go below zero.';

  @override
  String get createInvoiceGoBackButton => 'Go back';

  @override
  String get createInvoiceSaveAnywayButton => 'Save anyway';

  @override
  String get createInvoiceSaveDraftButton => 'Save Draft';

  @override
  String get createInvoiceDraftSavedMessage => 'Draft saved';

  @override
  String createInvoiceFinalizeButton(String type) {
    return 'Finalize $type';
  }

  @override
  String createInvoiceFinalizedMessage(String type, String number) {
    return 'Finalized — $type #$number';
  }

  @override
  String get createInvoiceDraftPrintTooltip =>
      'Finalize the draft to get an invoice number before printing';

  @override
  String get createInvoiceLockedByCreditNotes =>
      'This invoice has credit notes, so customer, items, extra costs, discount and tax are locked. Void the credit notes to change them.';

  @override
  String returnNothingLeft(String number) {
    return 'Everything on invoice #$number has already been returned.';
  }

  @override
  String invoiceMgmtDebitNoteRestoreBlocked(String number) {
    return 'Invoice #$number is declined or in trash, so this note can\'t be restored.';
  }

  @override
  String invoiceMgmtHasCreditNotesMessage(String number) {
    return 'Invoice #$number has credit or debit notes. Void its credit notes and trash its debit notes first.';
  }

  @override
  String invoiceMgmtDeclineHasCreditNotesMessage(String number) {
    return 'Invoice #$number has credit or debit notes. Void its credit notes and trash its debit notes before declining.';
  }

  @override
  String invoiceMgmtHasDraftNotesMessage(String number) {
    return 'Invoice #$number has a draft credit or debit note. Finalize or trash it from the Credit Notes / Debit Notes tab first.';
  }

  @override
  String get createInvoiceFinalizeDateTitle => 'Use today\'s date?';

  @override
  String createInvoiceFinalizeDateMessage(String date) {
    return 'This draft is dated $date. Invoice numbers should follow date order, so finalizing usually takes today\'s date.';
  }

  @override
  String createInvoiceFinalizeKeepDateButton(String date) {
    return 'Keep $date';
  }

  @override
  String get createInvoiceFinalizeUseTodayButton => 'Use today';

  @override
  String get returnGstAgainstInvoiceWarning =>
      'GST: a note for a registered customer should reference the original invoice';

  @override
  String returnAgainstInvoiceFull(String number) {
    return 'Against Invoice #$number';
  }

  @override
  String returnAgainstReceiptFull(String number) {
    return 'Against Receipt #$number';
  }

  @override
  String get returnCopyInvoiceNumberTooltip => 'Copy invoice number';

  @override
  String get returnInvoiceNumberCopiedMessage => 'Invoice number copied';

  @override
  String get returnCopyNoteNumberTooltip => 'Copy note number';

  @override
  String get returnNoteNumberCopiedMessage => 'Note number copied';

  @override
  String returnBadgeCreditNote(String amount) {
    return 'CN −$amount';
  }

  @override
  String returnBadgeDebitNote(String amount) {
    return 'DN +$amount';
  }

  @override
  String get returnSettledCustomerCredit => 'Kept as customer credit';

  @override
  String get returnSettledRefund => 'Refunded';

  @override
  String get returnSettledReduceInvoice => 'Reduced this invoice\'s balance';

  @override
  String get returnApplyCreditToInvoiceLabel =>
      'Apply customer credit to this invoice';

  @override
  String returnCreditAvailableLabel(String amount) {
    return 'Credit available: $amount';
  }

  @override
  String get returnApplyCustomerCreditAction => 'Apply customer credit';

  @override
  String get returnNoCustomerCreditMessage =>
      'This customer has no credit available.';

  @override
  String returnApplyCreditConfirmBody(String amount, String number) {
    return 'Apply $amount of this customer\'s credit to $number?';
  }

  @override
  String returnCreditApplyErrorMessage(String error) {
    return 'Could not apply credit: $error';
  }

  @override
  String refundDialogTitle(String number) {
    return 'Refund — $number';
  }

  @override
  String refundAvailableCredit(String amount) {
    return 'Available credit: $amount';
  }

  @override
  String get refundAmountLabel => 'Amount';

  @override
  String get refundMethodLabel => 'Method';

  @override
  String get refundNotesLabel => 'Notes (optional)';

  @override
  String get refundRecordButton => 'Record';

  @override
  String refundValidationRange(String max) {
    return 'Enter an amount between 0 and $max.';
  }

  @override
  String refundRecordedMessage(String amount) {
    return 'Refund of $amount recorded.';
  }

  @override
  String refundRecordError(String error) {
    return 'Could not record refund: $error';
  }

  @override
  String get returnsSettingTitle => 'Credit / Debit Notes (advanced)';

  @override
  String get returnsSettingSubtitle =>
      'Adds Credit Notes and Debit Notes screens, debit notes, standalone notes and number prefixes. Returns are always available from the invoice menu.';

  @override
  String get creditNotePrefixLabel => 'Credit note prefix';

  @override
  String get debitNotePrefixLabel => 'Debit note prefix';

  @override
  String get quotationPrefixLabel => 'Quotation prefix';

  @override
  String get receiptPrefixLabel => 'Receipt prefix';

  @override
  String get prefixSameAsInvoiceHelper =>
      'Leave empty to use the invoice prefix';

  @override
  String get actionReturnItems => 'Return Items';

  @override
  String get actionCreateDebitNote => 'Create Debit Note';

  @override
  String get actionCreateCreditNoteSalesReturn =>
      'Create Credit Note (Sales Return)';

  @override
  String get actionRefund => 'Refund';

  @override
  String get actionCancelVoid => 'Cancel / Void';

  @override
  String get voidCreditNoteTitle => 'Cancel this credit note?';

  @override
  String voidCreditNoteBody(String number) {
    return 'Reverses the restock and settlement for $number and moves it to trash. Blocked if any of its credit was already applied to an invoice or refunded.';
  }

  @override
  String get voidCreditNoteKeep => 'Keep';

  @override
  String get creditNoteCancelledMessage => 'Credit note cancelled.';

  @override
  String creditNoteCancelError(String error) {
    return 'Could not cancel: $error';
  }

  @override
  String get invoiceMgmtCancelVoidAction => 'रद्द / शून्य करें';

  @override
  String get invoiceMgmtDeclineReturnStockLabel =>
      'सभी आइटम स्टॉक में वापस करें';

  @override
  String get invoiceMgmtDeclineReturnStockHint =>
      'अगर सामान वापस नहीं आया (खराब, इस्तेमाल हुआ या रखा गया), तो इसे अनचेक करें।';

  @override
  String get invoiceMgmtDeclinedNoStockMessage =>
      'बिक्री रद्द हुई। स्टॉक में कोई बदलाव नहीं।';

  @override
  String get invoiceMgmtTrashNoStockHint =>
      'ट्रैश स्टॉक वापस नहीं करता। बिक्री रद्द करने के लिए रद्द / शून्य करें का उपयोग करें।';

  @override
  String get amountSeparatorLabel => 'संख्या प्रारूप';

  @override
  String get amountSeparatorNoneLabel => 'बिना विभाजक  (1234567.89)';

  @override
  String get amountSeparatorInternationalLabel =>
      'अंतरराष्ट्रीय  (1,234,567.89)';

  @override
  String get amountSeparatorIndianLabel => 'भारतीय  (12,34,567.89)';

  @override
  String get customizationQuoteBadge => 'कोटेशन पाएं';

  @override
  String contactMailUnavailableMessage(String email) {
    return 'कोई मेल ऐप नहीं मिला। हमें $email पर लिखें।';
  }

  @override
  String get aboutContactTitle => 'संपर्क';

  @override
  String get aboutContactSupportLabel => 'सहायता';

  @override
  String get aboutContactInfoLabel => 'जानकारी';

  @override
  String get aboutContactBusinessLabel => 'व्यापार';

  @override
  String get aboutOpenSourceLicensesTitle => 'ओपन-सोर्स लाइसेंस';

  @override
  String get aboutOpenSourceLicensesSubtitle =>
      'CrizaVoise में इस्तेमाल सॉफ़्टवेयर और फ़ॉन्ट की सूचनाएं';

  @override
  String get aboutPackageLicensesButton => 'Flutter पैकेज लाइसेंस';

  @override
  String aboutRightsReserved(int year, String maker) {
    return '© $year $maker। GNU AGPL-3.0 के तहत ओपन सोर्स।';
  }

  @override
  String get aboutLicensesLoadError =>
      'सूचनाएं लोड नहीं हो सकीं। कृपया CrizaVoise फिर से इंस्टॉल करें।';

  @override
  String get imageImportLogoHint =>
      'कोई भी साइज़ चलेगा — हम इसे अपने-आप ठीक कर देंगे।\nसबसे अच्छा: पारदर्शी बैकग्राउंड वाला चौकोर PNG, कम से कम 600 × 600 px।';

  @override
  String get imageImportSignatureHint =>
      'कोई भी साइज़ चलेगा — हम इसे अपने-आप ठीक कर देंगे। सबसे अच्छा: पारदर्शी बैकग्राउंड और गहरी स्याही वाला PNG, लगभग 600 × 200 px।';

  @override
  String get imageImportWatermarkHint =>
      'कोई भी साइज़ चलेगा — हम इसे अपने-आप ठीक कर देंगे। सबसे अच्छा: पारदर्शी बैकग्राउंड वाला हल्का PNG, कम से कम 1200 px चौड़ा।';

  @override
  String get imageImportAddedMessage => 'इमेज जोड़ दी गई।';

  @override
  String imageImportResizedMessage(String from, String to) {
    return 'इमेज जोड़ दी गई — $from से $to px कर दी गई, ताकि प्रिंट साफ़ आए और ऐप तेज़ चले।';
  }

  @override
  String imageImportTooSmallMessage(String size, String min) {
    return 'इमेज जोड़ दी गई, पर यह सिर्फ़ $size px है और प्रिंट में धुंधली दिख सकती है। अच्छे नतीजे के लिए कम से कम $min px इस्तेमाल करें।';
  }

  @override
  String get imageImportUnreadableMessage =>
      'यह इमेज खुल नहीं सकी। कृपया PNG या JPG फ़ाइल चुनें।';

  @override
  String imageImportFileTooLargeMessage(String max) {
    return 'यह फ़ाइल $max MB से बड़ी है। कृपया छोटी इमेज चुनें।';
  }

  @override
  String get customNumbersSettingTitle => 'अपना इनवॉइस नंबर';

  @override
  String get customNumbersSettingSubtitle =>
      'इनवॉइस नंबर अपने-आप बनते हैं। अपना नंबर लिखने की अनुमति दें, जैसे काग़ज़ की बिल बुक से मिलाने के लिए।';

  @override
  String get customNumbersAccessOff => 'बंद';

  @override
  String get customNumbersAccessAdmins => 'सिर्फ़ एडमिन';

  @override
  String get customNumbersAccessEveryone => 'एडमिन और स्टाफ़';

  @override
  String get customNumbersSafeguards =>
      'सुरक्षा: नंबर अलग-अलग होने चाहिए और इनमें 16 तक अक्षर, अंक, \"-\" या \"/\" हों (GST नियम)। पुराने इनवॉइस का नंबर सिर्फ़ एडमिन बदल सकते हैं, कारण और पासवर्ड के साथ। हर बदलाव दर्ज होता है।';

  @override
  String get invoiceNumberEditTooltip => 'अपना नंबर लिखें';

  @override
  String get invoiceNumberDialogTitle => 'इनवॉइस नंबर';

  @override
  String invoiceNumberAutoLabel(String number) {
    return 'अपने-आप बना नंबर: $number';
  }

  @override
  String get invoiceNumberCustomFieldLabel => 'आपका नंबर';

  @override
  String get invoiceNumberFieldHint => 'अक्षर, अंक, - या /';

  @override
  String get invoiceNumberUseAutoAction => 'अपने-आप वाला लें';

  @override
  String get invoiceNumberUseThisAction => 'यह नंबर लें';

  @override
  String get invoiceNumberManualBadge => 'हाथ से';

  @override
  String get invoiceNumberIssueEmpty => 'नंबर लिखें।';

  @override
  String get invoiceNumberIssueInvalid =>
      'सिर्फ़ अक्षर, अंक, \"-\" या \"/\" इस्तेमाल करें।';

  @override
  String get invoiceNumberIssueTooLong =>
      'बहुत लंबा — प्रीफ़िक्स के साथ 16 अक्षर या कम होना चाहिए (GST नियम)।';

  @override
  String get invoiceNumberIssueDuplicate =>
      'यह नंबर पहले से इस्तेमाल हुआ है। हर नंबर अलग होना चाहिए।';

  @override
  String get invoiceNumberChangeAction => 'इनवॉइस नंबर बदलें';

  @override
  String get invoiceNumberChangeWarning =>
      'नंबर सिर्फ़ ग़लती सुधारने या काग़ज़ के रिकॉर्ड से मिलाने के लिए बदलें। बदलाव आपके नाम और कारण के साथ दर्ज होगा।';

  @override
  String invoiceNumberCurrentLabel(String number) {
    return 'अभी का नंबर: $number';
  }

  @override
  String get invoiceNumberNewLabel => 'नया नंबर';

  @override
  String get invoiceNumberReasonLabel => 'कारण (ज़रूरी)';

  @override
  String get invoiceNumberPasswordLabel => 'आपका पासवर्ड';

  @override
  String get invoiceNumberReasonMissing => 'कृपया छोटा सा कारण लिखें।';

  @override
  String get invoiceNumberPasswordWrong => 'पासवर्ड ग़लत है।';

  @override
  String get invoiceNumberNoPermission =>
      'आपको इनवॉइस नंबर बदलने की अनुमति नहीं है।';

  @override
  String invoiceNumberChangedMessage(String number) {
    return 'इनवॉइस नंबर बदलकर $number कर दिया गया।';
  }

  @override
  String get invoiceNumberHistoryTitle => 'बदलाव का इतिहास';

  @override
  String invoiceNumberHistoryEntry(
      String oldNumber, String newNumber, String user, String date) {
    return '$oldNumber → $newNumber · $user · $date';
  }

  @override
  String get invoiceNumberHistoryNone => 'अभी कोई बदलाव नहीं।';

  @override
  String get termsTitle => 'शुरू करने से पहले';

  @override
  String get termsIntro =>
      'कृपया उपयोग की शर्तें और गोपनीयता नीति पढ़कर स्वीकार करें। मुख्य बातें, आसान शब्दों में:';

  @override
  String get termsPointYourBusiness =>
      'CrizaVoise एक टूल है। आपके इनवॉइस, रकम, टैक्स (GST) और क़ानून का पालन आपकी ज़िम्मेदारी है।';

  @override
  String get termsPointCheckDocuments =>
      'ग्राहक को देने से पहले हर इनवॉइस जाँच लें।';

  @override
  String get termsPointBackups =>
      'आपका डेटा इसी डिवाइस पर रहता है। नियमित बैकअप लें — खोया डेटा हम वापस नहीं ला सकते।';

  @override
  String get termsPointNoWarranty =>
      'सॉफ़्टवेयर \"जैसा है\" दिया जाता है, बिना किसी गारंटी के। आर्थिक नुक़सान, डेटा खोने, टैक्स पेनल्टी या क्रैश के लिए Criza Labs ज़िम्मेदार नहीं है।';

  @override
  String get termsPointPricing =>
      '30 दिन मुफ़्त, फिर नए दस्तावेज़ बनाने के लिए पेड लाइसेंस (6 महीने, 1 साल या लाइफ़टाइम)। भुगतान वापस नहीं किया जाता। आपका डेटा कभी लॉक नहीं होता: देखना, प्रिंट और एक्सपोर्ट हमेशा चलते हैं।';

  @override
  String get termsPointPrivacy =>
      'हम आपका व्यापार डेटा न इकट्ठा करते हैं, न देखते हैं, न बेचते हैं। कोई ट्रैकिंग नहीं, कोई विज्ञापन नहीं।';

  @override
  String get termsPointTalkFirst =>
      'कुछ ग़लत हो तो पहले info@criza.dev पर लिखें और हमें इसे ठीक करने के लिए 30 दिन दें।';

  @override
  String get termsReadTerms => 'उपयोग की शर्तें पढ़ें';

  @override
  String get termsReadPrivacy => 'गोपनीयता नीति पढ़ें';

  @override
  String get termsAgreeCheckbox =>
      'मैंने उपयोग की शर्तें और गोपनीयता नीति पढ़ ली हैं और मैं सहमत हूँ';

  @override
  String get termsContinueButton => 'सहमत होकर आगे बढ़ें';

  @override
  String get termsOfUseTitle => 'उपयोग की शर्तें';

  @override
  String get privacyPolicyTitle => 'गोपनीयता नीति';

  @override
  String get productQuickCodeLabel => 'क्विक कोड';

  @override
  String get productQuickCodeHelper =>
      'बिल बनाते समय इस आइटम को जल्दी ढूँढने का छोटा कोड — जैसे R5 या 101';

  @override
  String get productQuickCodeSuggest => 'कोड सुझाएँ';

  @override
  String get productQuickCodeInvalid =>
      '12 तक अक्षर, अंक या \"-\" इस्तेमाल करें।';

  @override
  String get productQuickCodeTaken =>
      'यह कोड किसी दूसरे आइटम में इस्तेमाल हो चुका है।';

  @override
  String get productMgmtCsvDescQuickCode =>
      'जल्दी खोजने का वैकल्पिक छोटा कोड (अक्षर, अंक, -; अलग-अलग)। दूसरे आइटम में इस्तेमाल हो चुके कोड छोड़ दिए जाते हैं।';

  @override
  String get productSearchByCodeHint => 'नाम, क्विक कोड या HSN';

  @override
  String get navMore => 'और';

  @override
  String get reduceMotionTitle => 'एनिमेशन कम करें';

  @override
  String get reduceMotionSubtitle =>
      'एनिमेशन को साधारण फ़ेड तक कम करें। आपके कंप्यूटर की सेटिंग भी मानी जाती है।';

  @override
  String get whatsAppShareAction => 'WhatsApp पर भेजें';

  @override
  String whatsAppMessage(
      String customer, String number, String amount, String company) {
    return 'नमस्ते $customer, $company की ओर से आपका इनवॉइस $number, रकम $amount। आपके व्यापार के लिए धन्यवाद!';
  }

  @override
  String whatsAppMessageUpi(String upiId) {
    return 'UPI से भुगतान करें: $upiId';
  }

  @override
  String get whatsAppGuideTitle => 'इनवॉइस WhatsApp पर भेजें';

  @override
  String get whatsAppStepSaved =>
      'PDF सेव हो गई है और उसका फ़ोल्डर खुल गया है।';

  @override
  String get whatsAppStepChatOpened =>
      'WhatsApp में ग्राहक की चैट तैयार संदेश के साथ खुल गई है।';

  @override
  String get whatsAppStepPickChat =>
      'WhatsApp खुल गया — ग्राहक चुनें (फ़ोन नंबर सेव नहीं था)।';

  @override
  String get whatsAppStepDrag => 'फ़ोल्डर से PDF खींचकर चैट में डालें।';

  @override
  String get whatsAppStepSend => 'भेजें दबाएँ।';

  @override
  String get whatsAppShowFile => 'PDF फिर दिखाएँ';

  @override
  String get whatsAppDone => 'हो गया';

  @override
  String get whatsAppShareFailed =>
      'इनवॉइस भेजने के लिए तैयार नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String get speakReadAloud => 'पढ़कर सुनाएँ';

  @override
  String get speakStop => 'सुनाना बंद करें';

  @override
  String get speakRupees => 'रुपये';

  @override
  String speakInvoiceIntro(String number, String customer) {
    return '$customer का इनवॉइस $number।';
  }

  @override
  String speakInvoiceTotal(String amount, String currency) {
    return 'कुल $amount $currency।';
  }

  @override
  String get speakInvoicePaid => 'पूरा भुगतान हो गया है।';

  @override
  String speakInvoicePartlyPaid(String amount) {
    return 'अभी $amount बाक़ी है।';
  }

  @override
  String speakInvoiceDue(String date) {
    return 'भुगतान की तारीख़ $date।';
  }

  @override
  String get rupeeSymbolLabel => 'नए दस्तावेज़ों पर रुपये का चिह्न';

  @override
  String get rupeeSymbolHelp =>
      'पुराने इनवॉइस का चिह्न नहीं बदलता। थर्मल रसीदों पर हमेशा \"Rs.\" छपता है क्योंकि रसीद प्रिंटर में ₹ चिह्न नहीं होता।';

  @override
  String get actionCopy => 'कॉपी करें';

  @override
  String get actionContinue => 'आगे बढ़ें';

  @override
  String get authShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get authHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get authPasswordTooShort => 'पासवर्ड में कम से कम 8 अक्षर रखें।';

  @override
  String get authPasswordIsUsername =>
      'पासवर्ड और यूज़रनेम एक जैसे नहीं हो सकते।';

  @override
  String get authPasswordsDontMatch => 'दोनों पासवर्ड मेल नहीं खाते।';

  @override
  String get authUsernameLabel => 'यूज़रनेम';

  @override
  String get authUsernameHelp =>
      'साइन इन के लिए आप यही लिखेंगे। अक्षर, अंक और . _ - @ (3–32 अक्षर)।';

  @override
  String get authUsernameRule =>
      'यूज़रनेम में 3–32 अक्षर, अंक या . _ - @ इस्तेमाल करें (स्पेस नहीं)।';

  @override
  String get authUsernameTaken =>
      'यह यूज़रनेम इस कंपनी में पहले से इस्तेमाल हो रहा है।';

  @override
  String get authPasswordLabel => 'पासवर्ड';

  @override
  String get authPasswordHelp =>
      'कम से कम 8 अक्षर। एक छोटा वाक्य याद रखना आसान और अंदाज़ा लगाना मुश्किल होता है।';

  @override
  String get authConfirmPasswordLabel => 'पासवर्ड दोबारा लिखें';

  @override
  String get authNewPasswordLabel => 'नया पासवर्ड';

  @override
  String get authSomethingWentWrong =>
      'कुछ गड़बड़ हो गई। कृपया फिर से कोशिश करें।';

  @override
  String get createAccountTitle => 'अपना अकाउंट बनाएँ';

  @override
  String get createAccountIntro =>
      'CrizaVoise खोलने के लिए यूज़रनेम और पासवर्ड चुनें। आप इस कंपनी के एडमिन होंगे।';

  @override
  String get createAccountButton => 'अकाउंट बनाएँ';

  @override
  String get createAccountPrivacyNote =>
      'आपका अकाउंट इसी कंप्यूटर पर रहता है। कुछ भी ऑनलाइन नहीं भेजा जाता।';

  @override
  String get recoveryCodeTitle => 'रिकवरी कोड';

  @override
  String get recoveryCodeIntro =>
      'अगर आप कभी पासवर्ड भूल जाएँ, तो इस कोड से नया पासवर्ड बना सकते हैं। यह सिर्फ़ अभी दिखेगा, इसलिए इसे सुरक्षित रखें।';

  @override
  String get recoveryCodeCopied => 'रिकवरी कोड कॉपी हो गया।';

  @override
  String get recoveryCodeSave => 'फ़ाइल में सेव करें';

  @override
  String recoveryCodeSavedTo(String path) {
    return '$path में सेव हुआ';
  }

  @override
  String get recoveryCodeFileHelp =>
      'यह फ़ाइल किसी को न दिखाएँ। साइन-इन स्क्रीन पर \"पासवर्ड भूल गए?\" चुनें और नया पासवर्ड बनाने के लिए यह कोड डालें। हर कोड एक बार चलता है; इस्तेमाल के बाद नया कोड मिलता है।';

  @override
  String get recoveryCodeTipWrite =>
      'इसे लिख लें, या फ़ाइल को पेन ड्राइव या फ़ोन में सेव करें।';

  @override
  String get recoveryCodeTipPrivate =>
      'जिसके पास यह कोड होगा वह आपका पासवर्ड बदल सकता है, इसलिए इसे किसी को न दें।';

  @override
  String get recoveryCodeTipOnce =>
      'हर कोड एक बार चलता है। इस्तेमाल के बाद आपको नया कोड मिलेगा।';

  @override
  String get recoveryCodeConfirm => 'मैंने अपना रिकवरी कोड सेव कर लिया है';

  @override
  String get recoveryCodeLater => 'बाद में';

  @override
  String get forgotTitle => 'पासवर्ड भूल गए?';

  @override
  String get forgotIntro => 'कोई बात नहीं। वापस आने का तरीका चुनें।';

  @override
  String forgotIntroCompany(String company) {
    return 'कोई बात नहीं। $company में वापस आने का तरीका चुनें।';
  }

  @override
  String get forgotUseRecoveryCode => 'मेरा रिकवरी कोड इस्तेमाल करें';

  @override
  String get forgotUseRecoveryCodeHelp =>
      'अकाउंट बनाते समय जो कोड आपने सेव किया था।';

  @override
  String get forgotAskSupport => 'Criza Labs से कोड लें';

  @override
  String get forgotAskSupportHelp =>
      'अगर रिकवरी कोड खो गया है। पहले हम पक्का करेंगे कि यह आप ही हैं।';

  @override
  String get forgotAskAdmin =>
      'एडमिन नहीं हैं? अपने एडमिन से सेटिंग्स → यूज़र्स में पासवर्ड रीसेट करवाएँ।';

  @override
  String get forgotBackToLogin => 'साइन इन पर वापस जाएँ';

  @override
  String get forgotRecoveryCodeIntro =>
      'अपना यूज़रनेम और रिकवरी कोड डालें। स्पेस, डैश और बड़े-छोटे अक्षर से फ़र्क नहीं पड़ता।';

  @override
  String get forgotSupportIntro =>
      'यह इंस्टॉलेशन ID हमें ईमेल करें। यह पक्का होने के बाद कि बिज़नेस आपका है, हम एक बार चलने वाला कोड भेजेंगे जो लगभग 3 दिन तक सिर्फ़ इसी कंप्यूटर पर चलेगा।';

  @override
  String get forgotEmailSupport => 'सपोर्ट को ईमेल करें';

  @override
  String get forgotSupportCodeLabel => 'Criza Labs से मिला कोड';

  @override
  String get forgotVerify => 'कोड जाँचें';

  @override
  String get forgotEnterUsernameAndCode => 'अपना यूज़रनेम और कोड डालें।';

  @override
  String get forgotCodeInvalid =>
      'यूज़रनेम और कोड मेल नहीं खाते, या कोड की समय-सीमा ख़त्म हो गई है।';

  @override
  String get forgotNewPasswordTitle => 'नया पासवर्ड चुनें';

  @override
  String forgotNewPasswordFor(String username) {
    return '$username के लिए';
  }

  @override
  String get forgotSetPassword => 'नया पासवर्ड सेव करें';

  @override
  String get forgotPasswordDone =>
      'पासवर्ड बदल गया। नए पासवर्ड से साइन इन करें।';

  @override
  String get forgotInstallationIdLabel => 'इंस्टॉलेशन ID';

  @override
  String get forgotInstallationIdCopied => 'इंस्टॉलेशन ID कॉपी हो गया।';

  @override
  String get loginSetupTitle => 'CrizaVoise में आपका स्वागत है';

  @override
  String get loginSetupBody =>
      'सबसे पहले, साइन इन के लिए अपना अकाउंट बनाएँ। इसमें एक मिनट लगता है।';

  @override
  String get loginForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get loginInvalidCredentials => 'यूज़रनेम या पासवर्ड गलत है।';

  @override
  String get licenseTitle => 'लाइसेंस';

  @override
  String get licensePlanSixMonths => '6 महीने';

  @override
  String get licensePlanOneYear => '1 साल';

  @override
  String get licensePlanLifetime => 'लाइफ़टाइम';

  @override
  String get licensePlanSixMonthsHelp => 'एक सीज़न के लिए आज़माएँ।';

  @override
  String get licensePlanOneYearHelp => 'ज़्यादातर दुकानों के लिए सबसे अच्छा।';

  @override
  String get licensePlanLifetimeHelp => 'एक बार भुगतान, हमेशा इस्तेमाल।';

  @override
  String get licenseActivated =>
      'लाइसेंस चालू हो गया। CrizaVoise का साथ देने के लिए धन्यवाद!';

  @override
  String get licenseErrorInvalid =>
      'यह की सही नहीं है। जाँचें कि आपने CV1 से शुरू होने वाली पूरी की कॉपी की है।';

  @override
  String get licenseErrorOtherDevice =>
      'यह की किसी दूसरे कंप्यूटर के लिए है। ऊपर दिखाया गया डिवाइस कोड हमें भेजें।';

  @override
  String get licenseErrorExpired =>
      'इस की की समय-सीमा पहले ही ख़त्म हो चुकी है। रिन्यू करने के लिए हमसे संपर्क करें।';

  @override
  String get licenseRemove => 'इस कंप्यूटर से लाइसेंस हटाएँ';

  @override
  String get licenseRemoveConfirm =>
      'इस कंप्यूटर से लाइसेंस हटाएँ? आपका डेटा नहीं बदलेगा, और बाद में यही की फिर से डाल सकते हैं।';

  @override
  String get licenseClockWrong =>
      'आपके कंप्यूटर की तारीख पहले से पीछे लग रही है। कृपया सही तारीख और समय सेट करें।';

  @override
  String get licenseDeviceCodeLabel => 'इस कंप्यूटर का डिवाइस कोड';

  @override
  String get licenseDeviceCodeHelp =>
      'खरीदते या रिन्यू करते समय यह कोड भेजें। लाइसेंस इसी कंप्यूटर पर चलता है।';

  @override
  String get licenseDeviceCodeCopied => 'डिवाइस कोड कॉपी हो गया।';

  @override
  String get licensePlansTitle => 'प्लान';

  @override
  String get licensePlansHelp =>
      'हर प्लान में CrizaVoise की सारी सुविधाएँ शामिल हैं।';

  @override
  String get licenseEnterKeyTitle => 'लाइसेंस की डालें';

  @override
  String get licenseEnterKeyLabel => 'लाइसेंस की';

  @override
  String get licenseEnterKeyHint =>
      'मिली हुई की पेस्ट करें (यह CV1. से शुरू होती है)';

  @override
  String get licenseActivate => 'चालू करें';

  @override
  String get licenseBuy => 'खरीदें या रिन्यू करें';

  @override
  String licenseNoMailApp(String email) {
    return 'कोई ईमेल ऐप नहीं मिला। अपने डिवाइस कोड के साथ $email पर लिखें।';
  }

  @override
  String licenseStatusTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'मुफ़्त ट्रायल: $days दिन बाकी',
      one: 'मुफ़्त ट्रायल: 1 दिन बाकी',
    );
    return '$_temp0';
  }

  @override
  String get licenseTrialBody =>
      '30 दिन के ट्रायल में सब कुछ खुला है। इसके ख़त्म होने पर आपका डेटा सुरक्षित रहता है: आप देख, प्रिंट, एक्सपोर्ट और बैकअप कर सकते हैं। नए दस्तावेज़ बनाने के लिए तब लाइसेंस चाहिए होगा।';

  @override
  String get licenseStatusTrialEnded => 'आपका मुफ़्त ट्रायल ख़त्म हो गया है';

  @override
  String get licenseEndedBody =>
      'आपका डेटा सुरक्षित है। आप सब कुछ देख, प्रिंट, शेयर, एक्सपोर्ट और बैकअप कर सकते हैं। दस्तावेज़ बनाने और सेव करने के लिए लाइसेंस चालू करें।';

  @override
  String get licenseStatusLicensed => 'लाइसेंस चालू है';

  @override
  String get licenseNeverExpires =>
      'लाइफ़टाइम लाइसेंस: यह कभी ख़त्म नहीं होता।';

  @override
  String licenseValidUntil(String date) {
    return '$date तक मान्य।';
  }

  @override
  String get licenseStatusExpired => 'आपके लाइसेंस की समय-सीमा ख़त्म हो गई है';

  @override
  String get licenseLicensedTo => 'लाइसेंसधारी';

  @override
  String get licensePlanLabel => 'प्लान';

  @override
  String get licenseNumberLabel => 'लाइसेंस नंबर';

  @override
  String get licenseIssuedLabel => 'जारी किया';

  @override
  String licenseBannerTrial(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'आपके मुफ़्त ट्रायल में $days दिन बाकी हैं।',
      one: 'आपके मुफ़्त ट्रायल में 1 दिन बाकी है।',
    );
    return '$_temp0';
  }

  @override
  String licenseBannerExpiring(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'आपका लाइसेंस $days दिन में ख़त्म होगा।',
      one: 'आपका लाइसेंस कल ख़त्म होगा।',
    );
    return '$_temp0';
  }

  @override
  String get licenseBannerEnded =>
      'सिर्फ़ देखने के लिए: आप देख, प्रिंट और एक्सपोर्ट कर सकते हैं। नए दस्तावेज़ बनाने के लिए लाइसेंस चालू करें।';

  @override
  String get licenseGateTitle => 'सेव करने के लिए CrizaVoise चालू करें';

  @override
  String get licenseGateBody =>
      'आपका मुफ़्त ट्रायल या लाइसेंस ख़त्म हो गया है। आपका डेटा सुरक्षित है, और आप देख, प्रिंट, एक्सपोर्ट और बैकअप कर सकते हैं। दस्तावेज़ सेव करने के लिए लाइसेंस चालू करें।';

  @override
  String get licenseGateAction => 'लाइसेंस चालू करें';

  @override
  String get quickActionNewInvoice => 'नया इनवॉइस';

  @override
  String get quickActionNewQuotation => 'नया कोटेशन';

  @override
  String get quickActionNewReceipt => 'नई रसीद';

  @override
  String get quickActionInvoices => 'इनवॉइस खोजें';

  @override
  String get quickActionCustomers => 'ग्राहक';

  @override
  String get quickActionProducts => 'उत्पाद और स्टॉक';

  @override
  String get paymentReminderAction => 'भुगतान रिमाइंडर भेजें';

  @override
  String get paymentReminderTitle => 'भुगतान रिमाइंडर';

  @override
  String get paymentReminderHelp =>
      'संदेश जाँचें, फिर WhatsApp पर भेजें या SMS के लिए कॉपी करें।';

  @override
  String paymentReminderMessage(
      String customer, String company, String number, String amount) {
    return 'नमस्ते $customer, $company की ओर से याद दिलाना: इनवॉइस $number के $amount अभी बाकी हैं।';
  }

  @override
  String paymentReminderDue(String date) {
    return 'भुगतान की तारीख $date थी।';
  }

  @override
  String get paymentReminderThanks =>
      'अगर आप भुगतान कर चुके हैं तो कृपया इसे अनदेखा करें। धन्यवाद!';

  @override
  String get paymentReminderSendWhatsApp => 'WhatsApp पर भेजें';

  @override
  String get paymentReminderCopy => 'SMS के लिए कॉपी करें';

  @override
  String get paymentReminderCopied =>
      'संदेश कॉपी हो गया। इसे SMS में पेस्ट करें।';

  @override
  String get numberPadDelete => 'मिटाएँ';

  @override
  String get pinTitle => 'क्विक साइन-इन PIN';

  @override
  String get pinOnHelp =>
      'चालू: साइन-इन स्क्रीन पर अपनी फ़ोटो पर टैप करें और PIN डालें।';

  @override
  String get pinOffHelp =>
      'पासवर्ड लिखने की जगह 4–6 अंकों के PIN से जल्दी साइन इन करें।';

  @override
  String get pinSet => 'PIN सेट करें';

  @override
  String get pinChange => 'बदलें';

  @override
  String get pinRemove => 'हटाएँ';

  @override
  String get pinSaved =>
      'PIN सेव हो गया। अगली बार साइन-इन स्क्रीन पर अपनी फ़ोटो पर टैप करें।';

  @override
  String get pinRemoved => 'PIN हटा दिया गया।';

  @override
  String get pinSetTitle => 'अपना PIN सेट करें';

  @override
  String get pinSetPasswordPrompt =>
      'पहले, यह पक्का करने के लिए अपना पासवर्ड लिखें कि यह आप ही हैं।';

  @override
  String get pinSetChoose => '4–6 अंकों का PIN चुनें।';

  @override
  String get pinSetConfirm => 'वही PIN दोबारा डालें।';

  @override
  String get pinTooSimple =>
      'यह PIN बहुत आसान है। 1111 या 1234 जैसे PIN न रखें।';

  @override
  String get pinMismatch => 'PIN मेल नहीं खाए। कृपया फिर से चुनें।';

  @override
  String get pinPasswordWrong => 'यह पासवर्ड सही नहीं है।';

  @override
  String get pinEnterPrompt => 'अपना PIN डालें';

  @override
  String pinWrong(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: 'गलत PIN। $left कोशिशें बाकी।',
      one: 'गलत PIN। 1 कोशिश बाकी।',
    );
    return '$_temp0';
  }

  @override
  String get pinLocked =>
      'बहुत बार गलत PIN डाला गया। PIN दोबारा चालू करने के लिए एक बार पासवर्ड से साइन इन करें।';

  @override
  String get pinUsePassword => 'पासवर्ड से साइन इन करें';

  @override
  String get pinQuickSignIn => 'क्विक साइन-इन';

  @override
  String pinSignInAs(String name) {
    return '$name के रूप में PIN से साइन इन करें';
  }

  @override
  String get pinOrPassword => 'या अपना पासवर्ड इस्तेमाल करें';

  @override
  String get myAccountTitle => 'मेरा अकाउंट';

  @override
  String get myAccountChangePassword => 'पासवर्ड बदलें';

  @override
  String get myAccountNewRecoveryCode => 'नया रिकवरी कोड';

  @override
  String get myAccountNewRecoveryCodeHelp =>
      'कोड खो गया? नया बनाएँ; पुराना काम करना बंद कर देगा।';

  @override
  String get myAccountConfirmPassword => 'अपना पासवर्ड पक्का करें';

  @override
  String get productPhotoLabel => 'उत्पाद फ़ोटो';

  @override
  String get productPhotoAdd => 'फ़ोटो जोड़ें';

  @override
  String get productPhotoChange => 'फ़ोटो बदलें';

  @override
  String get productPhotoRemove => 'हटाएँ';

  @override
  String get productPhotoHint =>
      'ज़रूरी नहीं। इससे स्टाफ़ सही सामान चुन पाता है। कोई भी फ़ोटो चलेगी; साइज़ अपने आप ठीक हो जाता है (सबसे अच्छा: चौकोर, 400 × 400 px या बड़ी)।';

  @override
  String get licenseStatusRevoked =>
      'यह लाइसेंस अब इस कंप्यूटर पर चालू नहीं है';

  @override
  String get licenseRevokedBody =>
      'Criza Labs के रिकॉर्ड के अनुसार यह लाइसेंस दूसरे कंप्यूटर पर ले जाया गया है या रद्द कर दिया गया है। आपका डेटा सुरक्षित है और आप देख, प्रिंट, एक्सपोर्ट और बैकअप कर सकते हैं। अगर यह गलती है तो हमसे संपर्क करें।';

  @override
  String get quickActionQuickBill => 'झटपट बिल';

  @override
  String get quickBillCustomerName => 'वॉक-इन ग्राहक';

  @override
  String get successSoundTitle => 'सेव होने पर आवाज़';

  @override
  String get successSoundSubtitle =>
      'इनवॉइस या कोई दस्तावेज़ सेव होने पर छोटी आवाज़ बजाएँ, ताकि बिना देखे पता चल जाए।';

  @override
  String get voiceTypingTooltip => 'लिखने की जगह बोलें (Windows वॉइस टाइपिंग)';

  @override
  String get a11yShowHidePassword => 'पासवर्ड दिखाएँ या छिपाएँ';

  @override
  String get a11yDecrease => 'घटाएँ';

  @override
  String get a11yIncrease => 'बढ़ाएँ';

  @override
  String get a11yFavourite => 'पसंदीदा बनाएँ';

  @override
  String get a11yPickColour => 'रंग चुनें';

  @override
  String get a11ySend => 'भेजें';

  @override
  String get appInfoAutoUpdateLabel => 'अपडेट अपने-आप जाँचें';

  @override
  String get appInfoAutoUpdateHelp =>
      'दिन में एक बार ऐप GitHub से नया वर्ज़न नंबर पूछता है। आपकी या आपके व्यापार की कोई जानकारी नहीं भेजी जाती। अपडेट डाउनलोड पेज से इंस्टॉल करें; आपका डेटा सुरक्षित रहता है।';

  @override
  String get pdfTemplateCrizaName => 'क्रिज़ा';

  @override
  String get pdfTemplateCrizaDescription =>
      'साफ़ और आधुनिक शैली: सादा लेटरहेड, देय राशि कार्ड, हल्की तालिका और सीधे अंक।';

  @override
  String get aboutSupportCoffeeLabel =>
      'मुफ़्त और ओपन सोर्स। पसंद आया? एक कॉफ़ी पिलाइए';

  @override
  String get settingsNavAddonsLabel => 'ऐड-ऑन';

  @override
  String get addonsIntro =>
      'ऐड-ऑन CrizaVoise में अतिरिक्त सुविधाएँ जोड़ते हैं, जैसे WhatsApp पर बिल भेजना या बारकोड लेबल प्रिंट करना। इन्हें यहीं से इंस्टॉल करें; इंस्टॉल से पहले हर ऐड-ऑन को Criza Labs की साइन की हुई सूची से जाँचा जाता है। इनके बिना भी CrizaVoise वैसे ही चलता है।';

  @override
  String get addonsOpenFolder => 'ऐड-ऑन फ़ोल्डर खोलें';

  @override
  String get addonsReload => 'फिर से लोड करें';

  @override
  String get addonsNone => 'अभी कोई ऐड-ऑन इंस्टॉल नहीं है।';

  @override
  String get addonsLicenseKey => 'लाइसेंस की';

  @override
  String get addonsAutoStart => 'CrizaVoise के साथ शुरू करें';

  @override
  String get addonsStart => 'शुरू करें';

  @override
  String get addonsStop => 'बंद करें';

  @override
  String get addonsUnlink => 'अनलिंक करें';

  @override
  String get addonsStartFailed =>
      'ऐड-ऑन शुरू नहीं हो सका। उसका फ़ोल्डर और लाइसेंस की जाँचें।';

  @override
  String get addonsStateStopped => 'बंद';

  @override
  String get addonsStateLocked => 'मान्य लाइसेंस की चाहिए';

  @override
  String get addonsStateStarting => 'शुरू हो रहा है…';

  @override
  String get addonsStateQr => 'QR कोड स्कैन करें';

  @override
  String get addonsScanHelp =>
      'फ़ोन पर WhatsApp खोलें → Settings → Linked devices → Link a device, और यह कोड स्कैन करें। यह सिर्फ़ एक बार करना है।';

  @override
  String get whatsAppDirectFailed =>
      'सीधे नहीं भेज सके, इसलिए WhatsApp खुल रहा है।';

  @override
  String get whatsAppDirectNotOnWhatsApp => 'यह नंबर WhatsApp पर नहीं है।';

  @override
  String addonsGet(String email) {
    return 'ऐड-ऑन पाएँ: $email';
  }

  @override
  String addonsStateReady(String number) {
    return 'लिंक है $number';
  }

  @override
  String addonsStateError(String code) {
    return 'त्रुटि ($code)';
  }

  @override
  String whatsAppSentDirect(String name) {
    return '$name को WhatsApp पर भेजा गया।';
  }

  @override
  String get productBarcodeLabel => 'बारकोड';

  @override
  String get productBarcodeHelper => 'स्कैन करें या पैक पर छपा नंबर लिखें।';

  @override
  String get productBarcodeTaken =>
      'यह बारकोड किसी दूसरे प्रोडक्ट में पहले से है।';

  @override
  String get addonsSearchProducts => 'प्रोडक्ट खोजें';

  @override
  String get addonsCreate => 'बनाएँ';

  @override
  String addonsSelectAll(int count) {
    return 'सभी चुनें ($count चुने गए)';
  }

  @override
  String addonsActionFailed(String code) {
    return 'ऐड-ऑन यह नहीं कर सका ($code)।';
  }

  @override
  String get addonsStoreUntrusted =>
      'यह डाउनलोड जाँचा नहीं जा सका, इसलिए इंस्टॉल नहीं हुआ। बाद में फिर कोशिश करें।';

  @override
  String get addonsNotForThisComputer => 'इस कंप्यूटर के लिए अभी उपलब्ध नहीं';

  @override
  String get addonsStoreOffline =>
      'ऐड-ऑन स्टोर तक नहीं पहुँच सके। इंटरनेट कनेक्शन जाँचें।';

  @override
  String get addonsInstallFailed => 'कुछ गलत हुआ। कृपया फिर कोशिश करें।';

  @override
  String get addonsKeySaved => 'ऐड-ऑन की सेव हो गई।';

  @override
  String get addonsRemoveBody =>
      'ऐड-ऑन और उसका अपना डेटा (जैसे लिंक किया WhatsApp) इस कंप्यूटर से हट जाएगा। आपके बिल और प्रोडक्ट वैसे ही रहेंगे।';

  @override
  String get addonsRemove => 'हटाएँ';

  @override
  String get addonsRetry => 'फिर कोशिश करें';

  @override
  String get addonsKeyAll => 'सभी ऐड-ऑन';

  @override
  String get addonsKeyNoExpiry => 'कोई समाप्ति तिथि नहीं';

  @override
  String get addonsKeyInvalid =>
      'यह की मान्य नहीं है। जाँचें कि पूरी पेस्ट हुई है।';

  @override
  String get addonsKeyTitle => 'ऐड-ऑन की';

  @override
  String get addonsKeyHelp =>
      'मिली हुई की एक बार पेस्ट करें। एक की से एक या कई ऐड-ऑन खुल सकते हैं; जिनके लिए की है वे इंस्टॉल होने पर अपने-आप शुरू हो जाते हैं।';

  @override
  String get addonsGetKey => 'की पाएँ';

  @override
  String get addonsStateOn => 'चालू';

  @override
  String get addonsNeedsKey => 'की चाहिए';

  @override
  String get addonsInstall => 'इंस्टॉल करें';

  @override
  String addonsInstalledName(String name, String version) {
    return '$name $version इंस्टॉल हो गया।';
  }

  @override
  String addonsRemoveTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String addonsUpdateAll(int count) {
    return 'सब अपडेट करें ($count)';
  }

  @override
  String addonsKeyValid(String name, String addons, String until) {
    return '$name के लिए लाइसेंस: $addons, $until तक।';
  }

  @override
  String addonsKeyExpired(String date) {
    return 'यह की $date को समाप्त हो गई।';
  }

  @override
  String addonsInstalledVersion(String version) {
    return 'इंस्टॉल $version';
  }

  @override
  String addonsUpdateTo(String version) {
    return '$version पर अपडेट करें';
  }

  @override
  String get addonsKeyOtherDevice =>
      'यह की किसी दूसरे कंप्यूटर के लिए है। इस कंप्यूटर के कोड (नीचे) के साथ की माँगें।';

  @override
  String get addonsDeviceCodeCopied => 'कंप्यूटर कोड कॉपी हो गया।';

  @override
  String addonsDeviceCode(String code) {
    return 'इस कंप्यूटर का कोड: $code';
  }

  @override
  String get reportsNavGstReturnsLabel => 'GST रिटर्न';

  @override
  String get gstReturnsTitle => 'GST रिटर्न';

  @override
  String get gstReturnsIntro =>
      'आपके बिलों से GSTR-1 और GSTR-3B के लिए तैयार। एक्सपोर्ट अपने अकाउंटेंट को दें और फाइल करने से पहले जाँच लें; CrizaVoise रिटर्न फाइल नहीं करता।';

  @override
  String get gstPrevMonth => 'पिछला महीना';

  @override
  String get gstNextMonth => 'अगला महीना';

  @override
  String get gstExportButton => 'अकाउंटेंट के लिए एक्सपोर्ट';

  @override
  String get gstExportPickFolder => 'GST फ़ाइलें कहाँ सेव करें चुनें';

  @override
  String get gstTaxableValue => 'कर योग्य मूल्य';

  @override
  String get gstTotalTax => 'कुल टैक्स';

  @override
  String get gstPurchaseTax => 'खरीद पर टैक्स';

  @override
  String get gstColCustomer => 'ग्राहक';

  @override
  String get gstColInvoice => 'बिल';

  @override
  String get gstColTax => 'टैक्स';

  @override
  String get gstB2csTitle => 'बिना GSTIN ग्राहकों को बिक्री (B2C स्मॉल)';

  @override
  String get gstColPlace => 'आपूर्ति का स्थान';

  @override
  String get gstColRate => 'दर';

  @override
  String get gstB2clTitle => 'बिना GSTIN बड़ी अंतर-राज्य बिक्री (B2C लार्ज)';

  @override
  String get gstNotesTitle => 'क्रेडिट और डेबिट नोट';

  @override
  String get gstHsnTitle => 'HSN सारांश';

  @override
  String get gstColQty => 'मात्रा';

  @override
  String get gstDocsTitle => 'जारी दस्तावेज़';

  @override
  String get gstColType => 'प्रकार';

  @override
  String get gstColFrom => 'से';

  @override
  String get gstColTo => 'तक';

  @override
  String get gstColCount => 'संख्या';

  @override
  String get gstNothing => 'इस महीने कुछ नहीं।';

  @override
  String gstB2bTitle(int count) {
    return 'पंजीकृत ग्राहकों को बिक्री (B2B): $count';
  }

  @override
  String gstExportDone(String path) {
    return 'GST फ़ाइलें $path में सेव हुईं';
  }

  @override
  String get keyNavKeysTitle => 'कीबोर्ड कुंजियाँ';

  @override
  String get keyNavHelpNote =>
      'टाइप न करते समय एक कुंजी से काम होता है। Esc पहले बॉक्स छोड़ता है, फिर पीछे जाता है।';

  @override
  String get keyNavBack => 'बॉक्स छोड़ें, फिर पीछे जाएँ';

  @override
  String get keyNavShowKeys => 'यह सूची दिखाएँ';

  @override
  String get keyNavToggleHints => 'कुंजी संकेत दिखाएँ या छिपाएँ';

  @override
  String get keyNavShowHints => 'कुंजी संकेत दिखाएँ';

  @override
  String get keyNavHideHints => 'कुंजी संकेत छिपाएँ';

  @override
  String get itemInfoShortcut => 'आइटम जानकारी: कीमत, स्टॉक और पिछली बिक्री';

  @override
  String get itemInfoSell => 'बिक्री कीमत';

  @override
  String get itemInfoBuy => 'खरीद कीमत';

  @override
  String get itemInfoMargin => 'मार्जिन';

  @override
  String get itemInfoStock => 'स्टॉक';

  @override
  String get itemInfoLowest => 'सबसे कम बिका';

  @override
  String get itemInfoHighest => 'सबसे ज़्यादा बिका';

  @override
  String get itemInfoAverage => 'औसत बिक्री';

  @override
  String itemInfoCustomer(String name) {
    return '$name को पिछली कीमतें';
  }

  @override
  String itemInfoRecent(int count, String units) {
    return 'हाल की बिक्री ($count बिल, $units बिके)';
  }

  @override
  String get itemInfoPurchases => 'हाल की खरीद';

  @override
  String get itemInfoNoSales => 'अभी तक नहीं बिका।';

  @override
  String get itemInfoTaxIncl => 'टैक्स सहित';

  @override
  String get itemInfoTaxExcl => 'टैक्स अलग';

  @override
  String get itemInfoCloseHint => 'Esc से बंद';

  @override
  String get itemInfoPickFirst => 'पहले एक आइटम चुनें (तीर कुंजी या माउस)।';

  @override
  String get addonsKeyNeededToInstall =>
      'इंस्टॉल करने के लिए ऊपर इस ऐड-ऑन की की डालें।';

  @override
  String get addonsMoreDetails => 'और जानकारी';

  @override
  String get globalSearchHint => 'आइटम, ग्राहक, बिल खोजें';

  @override
  String get globalSearchItems => 'आइटम';

  @override
  String get globalSearchCustomers => 'ग्राहक';

  @override
  String get globalSearchBills => 'बिल';

  @override
  String globalSearchStock(String n) {
    return 'स्टॉक $n';
  }

  @override
  String get globalSearchNothing => 'कुछ नहीं मिला।';

  @override
  String get settingsGroupBusiness => 'व्यवसाय';

  @override
  String get settingsGroupBilling => 'बिल और आइटम';

  @override
  String get settingsGroupApp => 'डेटा और ऐप';

  @override
  String get addonsFreeTrial => '7 दिन का मुफ़्त ट्रायल';

  @override
  String gstExportDonePortal(String path) {
    return '$path में सहेजा: GST पोर्टल पर अपलोड के लिए GSTR-1 फ़ाइल, CSV फ़ाइलें और HOW-TO-UPLOAD.txt।';
  }

  @override
  String gstExportDoneNoGstin(String path) {
    return 'CSV फ़ाइलें $path में सहेजीं। पोर्टल के लिए GSTR-1 फ़ाइल पाने के लिए सेटिंग्स, कंपनी जानकारी में अपना GSTIN डालें।';
  }

  @override
  String get driveTitle => 'Google Drive बैकअप';

  @override
  String get driveIntro =>
      'हर दिन इस कंपनी की एन्क्रिप्टेड कॉपी आपकी अपनी Google Drive में जाती है (नई 30 रखी जाती हैं)। इसे सिर्फ़ आपका बैकअप पासवर्ड खोल सकता है।';

  @override
  String get driveConnect => 'Google Drive जोड़ें';

  @override
  String get driveBackupNow => 'अभी बैकअप लें';

  @override
  String get driveRestoreButton => 'वापस लाएँ';

  @override
  String get driveDisconnect => 'हटाएँ';

  @override
  String get driveNoBackupYet => 'अभी कोई बैकअप नहीं';

  @override
  String driveLastBackup(String when) {
    return 'पिछला बैकअप $when';
  }

  @override
  String get drivePasswordNewTitle => 'बैकअप पासवर्ड चुनें';

  @override
  String get drivePasswordNewHelp =>
      'बैकअप इस कंप्यूटर से जाने से पहले इस पासवर्ड से लॉक होते हैं। इसे लिख लें: इसके बिना कोई भी, Criza Labs भी, इन्हें नहीं खोल सकता।';

  @override
  String get drivePasswordTitle => 'बैकअप पासवर्ड';

  @override
  String get drivePasswordHelp =>
      'वह पासवर्ड जो आपने Google Drive जोड़ते समय चुना था।';

  @override
  String get drivePasswordLabel => 'पासवर्ड';

  @override
  String get drivePasswordAgain => 'पासवर्ड फिर से';

  @override
  String get drivePasswordShort => 'कम से कम 8 अक्षर रखें।';

  @override
  String get drivePasswordMismatch => 'दोनों पासवर्ड एक जैसे नहीं हैं।';

  @override
  String get driveRestoreTitle => 'Google Drive से वापस लाएँ';

  @override
  String get driveRestoreWarning =>
      'इससे इस कंपनी का डेटा बैकअप से बदल जाएगा। पहले मौजूदा डेटा की सुरक्षा कॉपी रखी जाती है। आगे बढ़ें?';

  @override
  String get driveNoBackups => 'आपकी Google Drive में कोई बैकअप नहीं मिला।';

  @override
  String get driveErrorOffline =>
      'इंटरनेट नहीं है। ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get driveErrorCancelled => 'Google साइन-इन रद्द किया गया।';

  @override
  String get driveErrorSignedOut =>
      'Google Drive अब जुड़ी नहीं है। फिर से जोड़ें।';

  @override
  String get driveErrorPassword => 'गलत बैकअप पासवर्ड।';

  @override
  String get driveErrorFailed =>
      'Google Drive में कुछ गड़बड़ हुई। फिर कोशिश करें।';

  @override
  String get addonsScanQr => 'QR स्कैन करें';

  @override
  String get addonsWaSettings => 'WhatsApp सेटिंग्स';

  @override
  String get addonsMoreActions => 'और विकल्प';

  @override
  String get addonsRestart => 'फिर से शुरू करें';

  @override
  String get addonsWaLinkAgain => 'फिर से लिंक करें';

  @override
  String get addonsWaLinkAgainConfirm =>
      'इससे लिंक किया हुआ फ़ोन हट जाएगा। फिर से लिंक करने के लिए नया QR कोड स्कैन करें।';

  @override
  String get addonsWaHelp =>
      'भेज नहीं रहा या अटका है? पहले \"फिर से शुरू करें\" आज़माएँ। फिर भी न चले तो \"फिर से लिंक करें\" चुनें और नया कोड स्कैन करें।';

  @override
  String get addonsWaLog => 'लॉग खोलें';

  @override
  String get itemInfoAddToBill => 'बिल में जोड़ें';

  @override
  String get itemInfoChangeQty => 'मात्रा बदलें';

  @override
  String get shortcutBillLines => 'बिल: लाइन चुनें';

  @override
  String get shortcutLineQty => 'बिल: मात्रा बदलें';

  @override
  String get shortcutLineQtyEdit => 'बिल: मात्रा लिखें';

  @override
  String get shortcutLineRemove => 'बिल: लाइन हटाएँ';

  @override
  String get shortcutPickCustomer => 'बिल: ग्राहक चुनें (Alt + C भी)';

  @override
  String get shortcutListsMove => 'सूचियाँ: चलें, पंक्ति खोलें';

  @override
  String get shortcutListsPages => 'सूचियाँ: पिछला / अगला पेज';

  @override
  String get keyStripMove => 'चलें';

  @override
  String get keyStripOpen => 'खोलें';

  @override
  String get keyStripPage => 'पेज';

  @override
  String get keyStripSearch => 'खोजें';

  @override
  String get keyStripNew => 'नया';

  @override
  String get keyStripClear => 'हटाएँ';

  @override
  String get keyStripPickLine => 'लाइन चुनें';

  @override
  String get keyStripQuantity => 'मात्रा';

  @override
  String get keyStripTypeQuantity => 'मात्रा लिखें';

  @override
  String get keyStripRemove => 'लाइन हटाएँ';

  @override
  String get keyStripEdit => 'लाइन बदलें';

  @override
  String get keyStripItemInfo => 'आइटम जानकारी';

  @override
  String get shortcutSaveDraft => 'बिल: ड्राफ़्ट सेव करें';

  @override
  String get shortcutNewRecord => 'सूचियाँ: नया ग्राहक, प्रोडक्ट, बिल…';

  @override
  String get addonsNotInstalled => 'इंस्टॉल नहीं है';

  @override
  String get addonsSwitchOn => 'चालू करें (CrizaVoise के साथ शुरू होगा)';

  @override
  String get addonsSwitchOff => 'बंद करें';

  @override
  String get shortcutWhatsApp => 'बिल: WhatsApp पर भेजें';

  @override
  String get customWorkOnlineTitle => 'ऑनलाइन बिलिंग सॉफ़्टवेयर';

  @override
  String get customWorkOnlineDescription =>
      'वेब पर आपकी बिलिंग: किसी भी ब्राउज़र, फ़ोन या ऑफ़िस PC से, अपने लॉगिन और डोमेन के साथ।';

  @override
  String get customWorkCloudTitle => 'क्लाउड सेटअप और सिंक';

  @override
  String get customWorkCloudDescription =>
      'आपका डेटा ऑनलाइन बैकअप और सिंक, ताकि नया या खराब PC कुछ मिनटों में फिर से काम करे।';

  @override
  String get customWorkMultiPcTitle => 'कई कंप्यूटर और ब्रांच';

  @override
  String get customWorkMultiPcDescription =>
      'कई काउंटर या दुकानें एक ही प्रोडक्ट, स्टॉक और ग्राहकों पर बिल बनाएँ।';

  @override
  String get customWorkMigrationTitle => 'अपना डेटा लाएँ';

  @override
  String get customWorkMigrationDescription =>
      'हम Excel, Tally, Vyapar या दूसरे ऐप से आपके प्रोडक्ट, ग्राहक और शुरुआती बैलेंस लाते हैं।';

  @override
  String get createInvoiceSavePaidButton => 'भुगतान हुआ, सेव करें';
}
