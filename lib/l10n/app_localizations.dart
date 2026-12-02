import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bo.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ne.dart';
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
    Locale('bo'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('gu'),
    Locale('hi'),
    Locale('ne'),
    Locale('zh')
  ];

  /// The application title
  ///
  /// In en, this message translates to:
  /// **'CrizaVoise'**
  String get appTitle;

  /// No description provided for @actionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get actionSave;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get actionSkip;

  /// No description provided for @actionNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get actionNext;

  /// No description provided for @actionBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;

  /// No description provided for @actionGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get actionGetStarted;

  /// No description provided for @commonLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get commonLanguage;

  /// No description provided for @commonBeta.
  ///
  /// In en, this message translates to:
  /// **'Beta'**
  String get commonBeta;

  /// No description provided for @commonSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get commonSystemDefault;

  /// No description provided for @commonTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get commonTheme;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @onboardingStepCompanyTitle.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get onboardingStepCompanyTitle;

  /// No description provided for @onboardingStepCompanySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your business'**
  String get onboardingStepCompanySubtitle;

  /// No description provided for @onboardingStepInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice Settings'**
  String get onboardingStepInvoiceTitle;

  /// No description provided for @onboardingStepInvoiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Set up how your invoices work'**
  String get onboardingStepInvoiceSubtitle;

  /// No description provided for @onboardingStepPurchaseBillsTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Bills & Suppliers'**
  String get onboardingStepPurchaseBillsTitle;

  /// No description provided for @onboardingStepPurchaseBillsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track supplier bills and stock purchases (optional)'**
  String get onboardingStepPurchaseBillsSubtitle;

  /// No description provided for @onboardingStepAppearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice Appearance'**
  String get onboardingStepAppearanceTitle;

  /// No description provided for @onboardingStepAppearanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a page size and template'**
  String get onboardingStepAppearanceSubtitle;

  /// No description provided for @onboardingStepDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'All Set'**
  String get onboardingStepDoneTitle;

  /// No description provided for @onboardingCompanyNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get onboardingCompanyNameLabel;

  /// No description provided for @onboardingCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get onboardingCountryLabel;

  /// No description provided for @onboardingLogoLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Logo'**
  String get onboardingLogoLabel;

  /// No description provided for @onboardingCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get onboardingCurrencyLabel;

  /// No description provided for @onboardingDateFormatLabel.
  ///
  /// In en, this message translates to:
  /// **'Date Format'**
  String get onboardingDateFormatLabel;

  /// No description provided for @onboardingInvoiceStartingNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Starting Number'**
  String get onboardingInvoiceStartingNumberLabel;

  /// No description provided for @onboardingLeadingZerosLabel.
  ///
  /// In en, this message translates to:
  /// **'Leading Zeros'**
  String get onboardingLeadingZerosLabel;

  /// No description provided for @onboardingLeadingZerosSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pad invoice numbers to 8 digits (e.g. 00000007)'**
  String get onboardingLeadingZerosSubtitle;

  /// No description provided for @onboardingDefaultTaxRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Tax Rate (%)'**
  String get onboardingDefaultTaxRateLabel;

  /// No description provided for @onboardingEnablePurchaseBillsSuppliersLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable Purchase Bills & Suppliers'**
  String get onboardingEnablePurchaseBillsSuppliersLabel;

  /// No description provided for @onboardingEnablePurchaseBillsSuppliersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds Purchase Bills and Suppliers to the dashboard menu. You can change this anytime in Settings.'**
  String get onboardingEnablePurchaseBillsSuppliersSubtitle;

  /// No description provided for @onboardingPageSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Page Size'**
  String get onboardingPageSizeLabel;

  /// No description provided for @onboardingTemplateLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Template'**
  String get onboardingTemplateLabel;

  /// No description provided for @onboardingDoneHeadline.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set!'**
  String get onboardingDoneHeadline;

  /// No description provided for @onboardingDoneBody.
  ///
  /// In en, this message translates to:
  /// **'Your company, invoice and template details are saved. You can update any of these later from Settings.'**
  String get onboardingDoneBody;

  /// No description provided for @splashInitErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Initialization Error'**
  String get splashInitErrorTitle;

  /// No description provided for @splashInitErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize the database.\n\n{error}'**
  String splashInitErrorMessage(String error);

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @splashInitializingMessage.
  ///
  /// In en, this message translates to:
  /// **'Initializing App...'**
  String get splashInitializingMessage;

  /// No description provided for @testGateNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'Test installer needs internet access to verify.'**
  String get testGateNoInternetTitle;

  /// No description provided for @testGateExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'This test build has expired.'**
  String get testGateExpiredTitle;

  /// No description provided for @testGateNoInternetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet and retry.'**
  String get testGateNoInternetSubtitle;

  /// No description provided for @testGateExpiredSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Contact support: {email}'**
  String testGateExpiredSubtitle(String email);

  /// No description provided for @dashboardSessionExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Session expired due to inactivity.'**
  String get dashboardSessionExpiredMessage;

  /// No description provided for @dashboardUnknownTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Unknown tab'**
  String get dashboardUnknownTabLabel;

  /// No description provided for @dashboardInvoiceLayoutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Invoice layout: {layout} — tap for info'**
  String dashboardInvoiceLayoutTooltip(String layout);

  /// No description provided for @dashboardLayoutNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get dashboardLayoutNew;

  /// No description provided for @dashboardLayoutClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get dashboardLayoutClassic;

  /// No description provided for @dashboardInvoiceLayoutDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice layout'**
  String get dashboardInvoiceLayoutDialogTitle;

  /// No description provided for @dashboardInvoiceLayoutDialogBody.
  ///
  /// In en, this message translates to:
  /// **'You\'re using the {layout} \"New Invoice\" layout. You can switch it from Settings > Accessibility. Note: switching mid-edit discards any unsaved changes on this form.'**
  String dashboardInvoiceLayoutDialogBody(String layout);

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @dashboardOpenSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get dashboardOpenSettingsAction;

  /// No description provided for @dashboardCollapseSidebarTooltip.
  ///
  /// In en, this message translates to:
  /// **'Collapse sidebar'**
  String get dashboardCollapseSidebarTooltip;

  /// No description provided for @dashboardExpandSidebarTooltip.
  ///
  /// In en, this message translates to:
  /// **'Expand sidebar'**
  String get dashboardExpandSidebarTooltip;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'New Invoice'**
  String get navNewInvoice;

  /// No description provided for @navInvoices.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get navInvoices;

  /// No description provided for @navServices.
  ///
  /// In en, this message translates to:
  /// **'Cash Exchange Services'**
  String get navServices;

  /// No description provided for @navQuotations.
  ///
  /// In en, this message translates to:
  /// **'Quotations'**
  String get navQuotations;

  /// No description provided for @navReceipts.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get navReceipts;

  /// No description provided for @navCreditNotes.
  ///
  /// In en, this message translates to:
  /// **'Credit Notes'**
  String get navCreditNotes;

  /// No description provided for @navDebitNotes.
  ///
  /// In en, this message translates to:
  /// **'Debit Notes'**
  String get navDebitNotes;

  /// No description provided for @navCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get navCustomers;

  /// No description provided for @navProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get navProducts;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navPurchaseBills.
  ///
  /// In en, this message translates to:
  /// **'Purchase Bills'**
  String get navPurchaseBills;

  /// No description provided for @navSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get navSuppliers;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @dashboardRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get dashboardRoleAdmin;

  /// No description provided for @dashboardRoleUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get dashboardRoleUser;

  /// No description provided for @dashboardSupportTooltip.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get dashboardSupportTooltip;

  /// No description provided for @dashboardLogoutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get dashboardLogoutTooltip;

  /// No description provided for @dashboardTestBuildBadge.
  ///
  /// In en, this message translates to:
  /// **'TEST BUILD'**
  String get dashboardTestBuildBadge;

  /// No description provided for @dashboardTestBadgeShort.
  ///
  /// In en, this message translates to:
  /// **'TEST'**
  String get dashboardTestBadgeShort;

  /// No description provided for @dashboardKeyboardShortcutsTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Shortcuts'**
  String get dashboardKeyboardShortcutsTitle;

  /// No description provided for @dashboardShortcutsBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'New: Keyboard shortcuts'**
  String get dashboardShortcutsBannerTitle;

  /// No description provided for @dashboardShortcutsBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ctrl+Q for a new invoice, Ctrl+S to save, and more.'**
  String get dashboardShortcutsBannerSubtitle;

  /// No description provided for @dashboardPurchaseBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'New: Purchase Bills & Suppliers'**
  String get dashboardPurchaseBannerTitle;

  /// No description provided for @dashboardPurchaseBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record supplier bills, update stock automatically, and track what you owe each supplier.'**
  String get dashboardPurchaseBannerSubtitle;

  /// No description provided for @dashboardPurchaseBannerAction.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get dashboardPurchaseBannerAction;

  /// No description provided for @dashboardViewAllAction.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get dashboardViewAllAction;

  /// No description provided for @dashboardLayoutBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'New: Multiple dashboard layouts'**
  String get dashboardLayoutBannerTitle;

  /// No description provided for @dashboardLayoutBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch between Default, Classic, Bento, and Simple Feed using the grid icon in the top-right.'**
  String get dashboardLayoutBannerSubtitle;

  /// No description provided for @actionGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get actionGotIt;

  /// No description provided for @dashboardThemeBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'New: Dark mode'**
  String get dashboardThemeBannerTitle;

  /// No description provided for @dashboardThemeBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'re still polishing it — switch it on from Settings > Company Info and let us know what looks off.'**
  String get dashboardThemeBannerSubtitle;

  /// No description provided for @dashboardSupportBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve created {count} invoices!'**
  String dashboardSupportBannerTitle(String count);

  /// No description provided for @dashboardSupportBannerReviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enjoying CrizaVoise? Tell us what\'s working and what isn\'t.'**
  String get dashboardSupportBannerReviewSubtitle;

  /// No description provided for @dashboardSupportBannerSupportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Looks like CrizaVoise is part of your workflow. Questions or ideas? We\'d love to hear from you.'**
  String get dashboardSupportBannerSupportSubtitle;

  /// No description provided for @dashboardReviewAction.
  ///
  /// In en, this message translates to:
  /// **'Share feedback'**
  String get dashboardReviewAction;

  /// No description provided for @dashboardSupportAction.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get dashboardSupportAction;

  /// No description provided for @dashboardOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Overview'**
  String get dashboardOverviewTitle;

  /// No description provided for @actionRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get actionRefresh;

  /// No description provided for @helpSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search Help & Settings'**
  String get helpSearchTooltip;

  /// No description provided for @dashboardOutOfStockCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} out of stock'**
  String dashboardOutOfStockCountLabel(int count);

  /// No description provided for @dashboardRevenueCollectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Revenue Collected'**
  String get dashboardRevenueCollectedLabel;

  /// No description provided for @dashboardOutstandingLabel.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get dashboardOutstandingLabel;

  /// No description provided for @dashboardOverdueCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} overdue'**
  String dashboardOverdueCountLabel(int count);

  /// No description provided for @dashboardRecentInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Documents'**
  String get dashboardRecentInvoicesTitle;

  /// No description provided for @dashboardLastFiveInvoicesLabel.
  ///
  /// In en, this message translates to:
  /// **'Last 5 documents'**
  String get dashboardLastFiveInvoicesLabel;

  /// No description provided for @dashboardColDocumentNo.
  ///
  /// In en, this message translates to:
  /// **'Document no.'**
  String get dashboardColDocumentNo;

  /// No description provided for @dashboardColType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get dashboardColType;

  /// No description provided for @dashboardNoInvoicesYetTitle.
  ///
  /// In en, this message translates to:
  /// **'No invoices yet'**
  String get dashboardNoInvoicesYetTitle;

  /// No description provided for @dashboardNoInvoicesYetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your first invoice to see it here'**
  String get dashboardNoInvoicesYetSubtitle;

  /// No description provided for @actionView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get actionView;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionDuplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get actionDuplicate;

  /// No description provided for @actionPdfPreview.
  ///
  /// In en, this message translates to:
  /// **'PDF Preview'**
  String get actionPdfPreview;

  /// No description provided for @actionDownloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get actionDownloadPdf;

  /// No description provided for @actionPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get actionPrint;

  /// No description provided for @actionPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get actionPayment;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionRecordPayment.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get actionRecordPayment;

  /// No description provided for @dashboardDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due: {date}'**
  String dashboardDueDateLabel(String date);

  /// No description provided for @labelInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get labelInvoice;

  /// No description provided for @labelQuotation.
  ///
  /// In en, this message translates to:
  /// **'Quotation'**
  String get labelQuotation;

  /// No description provided for @labelReceipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get labelReceipt;

  /// No description provided for @dashboardWelcomeBackMessage.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {username}'**
  String dashboardWelcomeBackMessage(String username);

  /// No description provided for @dashboardBusinessGlanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here\'s your business at a glance'**
  String get dashboardBusinessGlanceSubtitle;

  /// No description provided for @dashboardDueSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Due Soon'**
  String get dashboardDueSoonTitle;

  /// No description provided for @dashboardInvoiceCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice} other{{count} invoices}}'**
  String dashboardInvoiceCountLabel(int count);

  /// No description provided for @dashboardTodayTomorrowLabel.
  ///
  /// In en, this message translates to:
  /// **'Today & Tomorrow'**
  String get dashboardTodayTomorrowLabel;

  /// No description provided for @dashboardDueTodayBadge.
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get dashboardDueTodayBadge;

  /// No description provided for @dashboardDueTomorrowBadge.
  ///
  /// In en, this message translates to:
  /// **'Due Tomorrow'**
  String get dashboardDueTomorrowBadge;

  /// No description provided for @dashboardOverdueSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get dashboardOverdueSectionTitle;

  /// No description provided for @dashboardOldestFirstLabel.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get dashboardOldestFirstLabel;

  /// No description provided for @dashboardDaysOverdueLabel.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day overdue} other{{days} days overdue}}'**
  String dashboardDaysOverdueLabel(int days);

  /// No description provided for @dashboardNewStockQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'New Stock Quantity'**
  String get dashboardNewStockQuantityLabel;

  /// No description provided for @actionUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get actionUpdate;

  /// No description provided for @labelService.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get labelService;

  /// No description provided for @labelProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get labelProduct;

  /// No description provided for @dashboardStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock: {count}'**
  String dashboardStockLabel(int count);

  /// No description provided for @actionUpdateStock.
  ///
  /// In en, this message translates to:
  /// **'Update Stock'**
  String get actionUpdateStock;

  /// No description provided for @paymentStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paymentStatusPaid;

  /// No description provided for @paymentStatusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get paymentStatusPartial;

  /// No description provided for @paymentStatusUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get paymentStatusUnpaid;

  /// No description provided for @dashboardDuplicateInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Duplicate Invoice'**
  String get dashboardDuplicateInvoiceTitle;

  /// No description provided for @dashboardDuplicateInvoiceBody.
  ///
  /// In en, this message translates to:
  /// **'Create a copy of Invoice #{number}\n({customerName}) as:'**
  String dashboardDuplicateInvoiceBody(String number, String customerName);

  /// No description provided for @dashboardDeleteInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Invoice'**
  String get dashboardDeleteInvoiceTitle;

  /// No description provided for @dashboardDeleteInvoiceBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete Invoice #{number}? This action cannot be undone.'**
  String dashboardDeleteInvoiceBody(String number);

  /// No description provided for @dashboardLayoutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Layout'**
  String get dashboardLayoutTooltip;

  /// No description provided for @dashboardLayoutDefaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get dashboardLayoutDefaultTitle;

  /// No description provided for @dashboardLayoutDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Original layout'**
  String get dashboardLayoutDefaultSubtitle;

  /// No description provided for @dashboardLayoutClassicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Charts + KPI grid'**
  String get dashboardLayoutClassicSubtitle;

  /// No description provided for @dashboardLayoutBentoTitle.
  ///
  /// In en, this message translates to:
  /// **'Bento'**
  String get dashboardLayoutBentoTitle;

  /// No description provided for @dashboardLayoutBentoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hero chart + card grid'**
  String get dashboardLayoutBentoSubtitle;

  /// No description provided for @dashboardLayoutSimpleTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Feed'**
  String get dashboardLayoutSimpleTitle;

  /// No description provided for @dashboardLayoutSimpleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clean list view'**
  String get dashboardLayoutSimpleSubtitle;

  /// No description provided for @dashboardTotalInvoicesLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Invoices'**
  String get dashboardTotalInvoicesLabel;

  /// No description provided for @dashboardRevenueLast6MonthsTitle.
  ///
  /// In en, this message translates to:
  /// **'Revenue — Last 6 Months'**
  String get dashboardRevenueLast6MonthsTitle;

  /// No description provided for @dashboardNoPaymentDataYetLabel.
  ///
  /// In en, this message translates to:
  /// **'No payment data yet'**
  String get dashboardNoPaymentDataYetLabel;

  /// No description provided for @dashboardFinancialOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Overview'**
  String get dashboardFinancialOverviewTitle;

  /// No description provided for @dashboardCollectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get dashboardCollectedLabel;

  /// No description provided for @dashboardInvoiceCountOverdueLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice overdue} other{{count} invoices overdue}}'**
  String dashboardInvoiceCountOverdueLabel(int count);

  /// No description provided for @dashboardLastNLabel.
  ///
  /// In en, this message translates to:
  /// **'Last {n}'**
  String dashboardLastNLabel(int n);

  /// No description provided for @labelCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get labelCustomer;

  /// No description provided for @labelAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get labelAmount;

  /// No description provided for @dashboardZeroLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'0 left'**
  String get dashboardZeroLeftLabel;

  /// No description provided for @labelStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get labelStock;

  /// No description provided for @actionPay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get actionPay;

  /// No description provided for @dashboardQuickActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get dashboardQuickActionsTitle;

  /// No description provided for @dashboardPdfActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'PDF Actions'**
  String get dashboardPdfActionsTooltip;

  /// No description provided for @dashboardActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get dashboardActionsTooltip;

  /// No description provided for @dashboardTopCustomersTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Customers'**
  String get dashboardTopCustomersTitle;

  /// No description provided for @dashboardTopProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Products'**
  String get dashboardTopProductsTitle;

  /// No description provided for @dashboardUnitsLabel.
  ///
  /// In en, this message translates to:
  /// **'{qty} units'**
  String dashboardUnitsLabel(String qty);

  /// No description provided for @dashboardBetaBadge.
  ///
  /// In en, this message translates to:
  /// **'BETA'**
  String get dashboardBetaBadge;

  /// No description provided for @dashboardOutOfStockSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get dashboardOutOfStockSectionTitle;

  /// No description provided for @dashboardItemCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String dashboardItemCountLabel(int count);

  /// No description provided for @dashboardTapToRestockLabel.
  ///
  /// In en, this message translates to:
  /// **'Tap to restock'**
  String get dashboardTapToRestockLabel;

  /// No description provided for @createInvoiceUnsavedChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'Unsaved changes'**
  String get createInvoiceUnsavedChangesTitle;

  /// No description provided for @createInvoiceUnsavedChangesMessage.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved changes in this invoice. Save them before leaving?'**
  String get createInvoiceUnsavedChangesMessage;

  /// No description provided for @createInvoiceKeepEditingButton.
  ///
  /// In en, this message translates to:
  /// **'Keep Editing'**
  String get createInvoiceKeepEditingButton;

  /// No description provided for @actionDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get actionDiscard;

  /// No description provided for @createInvoiceErrorLoadingDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Error loading data: {e}'**
  String createInvoiceErrorLoadingDataMessage(String e);

  /// No description provided for @createInvoiceInsufficientStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Insufficient Stock'**
  String get createInvoiceInsufficientStockTitle;

  /// No description provided for @createInvoiceInsufficientStockMessage.
  ///
  /// In en, this message translates to:
  /// **'Only {stock} unit(s) available. Add {qty} anyway?'**
  String createInvoiceInsufficientStockMessage(int stock, double qty);

  /// No description provided for @createInvoiceAddAnywayButton.
  ///
  /// In en, this message translates to:
  /// **'Add Anyway'**
  String get createInvoiceAddAnywayButton;

  /// No description provided for @createInvoiceOutOfStockTitle.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get createInvoiceOutOfStockTitle;

  /// No description provided for @createInvoiceOutOfStockMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} is out of stock. Add anyway?'**
  String createInvoiceOutOfStockMessage(String name);

  /// No description provided for @createInvoiceUnlimitedStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Stock'**
  String get createInvoiceUnlimitedStockLabel;

  /// No description provided for @createInvoiceAvailableStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Available Stock: {stock}'**
  String createInvoiceAvailableStockLabel(int stock);

  /// No description provided for @fieldDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get fieldDiscountLabel;

  /// No description provided for @fieldUnitPriceOverrideLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit Price (override)'**
  String get fieldUnitPriceOverrideLabel;

  /// No description provided for @fieldExtraCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Extra Cost (optional)'**
  String get fieldExtraCostLabel;

  /// No description provided for @fieldInsertAtPositionLabel.
  ///
  /// In en, this message translates to:
  /// **'Insert at position'**
  String get fieldInsertAtPositionLabel;

  /// No description provided for @actionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get actionAdd;

  /// No description provided for @createInvoiceProductAlreadyAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'This product has already been added'**
  String get createInvoiceProductAlreadyAddedMessage;

  /// No description provided for @createInvoiceCustomerNameRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please provide customer name'**
  String get createInvoiceCustomerNameRequiredMessage;

  /// No description provided for @createInvoiceAtLeastOneItemRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please add at least one item'**
  String get createInvoiceAtLeastOneItemRequiredMessage;

  /// No description provided for @createInvoiceCreatedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'{invoiceTypeLabel} created successfully!'**
  String createInvoiceCreatedSuccessMessage(String invoiceTypeLabel);

  /// No description provided for @createInvoiceErrorCreatingMessage.
  ///
  /// In en, this message translates to:
  /// **'Error creating invoice: {e}'**
  String createInvoiceErrorCreatingMessage(String e);

  /// No description provided for @createInvoiceEditItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get createInvoiceEditItemTitle;

  /// No description provided for @createInvoiceCustomItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Item'**
  String get createInvoiceCustomItemTitle;

  /// No description provided for @fieldItemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Name'**
  String get fieldItemNameLabel;

  /// No description provided for @fieldAliasForPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Alias (for PDF)'**
  String get fieldAliasForPdfLabel;

  /// No description provided for @fieldUnitPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get fieldUnitPriceLabel;

  /// No description provided for @fieldRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get fieldRateLabel;

  /// No description provided for @fieldTaxRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Rate (%)'**
  String get fieldTaxRateLabel;

  /// No description provided for @fieldPriceIncludesTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Price includes tax'**
  String get fieldPriceIncludesTaxLabel;

  /// No description provided for @createInvoicePhoneAlreadyInUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone Number Already In Use'**
  String get createInvoicePhoneAlreadyInUseTitle;

  /// No description provided for @createInvoicePhoneAlreadyInUseMessage.
  ///
  /// In en, this message translates to:
  /// **'This phone number belongs to \"{ownerName}\".\n\nCannot save this customer with a phone number that already belongs to someone else.'**
  String createInvoicePhoneAlreadyInUseMessage(String ownerName);

  /// No description provided for @actionOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get actionOk;

  /// No description provided for @createInvoiceCustomerNameRequiredBeforeSavingMessage.
  ///
  /// In en, this message translates to:
  /// **'Please enter a customer name before saving'**
  String get createInvoiceCustomerNameRequiredBeforeSavingMessage;

  /// No description provided for @createInvoicePhoneChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'Phone Number Changed'**
  String get createInvoicePhoneChangedTitle;

  /// No description provided for @createInvoicePhoneChangedMessage.
  ///
  /// In en, this message translates to:
  /// **'The phone number for \"{name}\" was changed.\n\nUpdate their existing record, or save these details as a new customer?'**
  String createInvoicePhoneChangedMessage(String name);

  /// No description provided for @createInvoiceSaveAsNewButton.
  ///
  /// In en, this message translates to:
  /// **'Save as New'**
  String get createInvoiceSaveAsNewButton;

  /// No description provided for @createInvoiceUpdateExistingButton.
  ///
  /// In en, this message translates to:
  /// **'Update Existing'**
  String get createInvoiceUpdateExistingButton;

  /// No description provided for @createInvoiceCustomerUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} updated in customer list'**
  String createInvoiceCustomerUpdatedMessage(String name);

  /// No description provided for @createInvoiceCustomerAlreadyExistsTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Already Exists'**
  String get createInvoiceCustomerAlreadyExistsTitle;

  /// No description provided for @createInvoiceCustomerAlreadyExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is already saved with this phone number.\n\nUse their existing details, or update their record with the current information?'**
  String createInvoiceCustomerAlreadyExistsMessage(String name);

  /// No description provided for @createInvoiceUseExistingButton.
  ///
  /// In en, this message translates to:
  /// **'Use Existing'**
  String get createInvoiceUseExistingButton;

  /// No description provided for @createInvoiceUsingExistingCustomerMessage.
  ///
  /// In en, this message translates to:
  /// **'Using existing customer \"{name}\"'**
  String createInvoiceUsingExistingCustomerMessage(String name);

  /// No description provided for @createInvoiceCustomerSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} saved to customer list'**
  String createInvoiceCustomerSavedMessage(String name);

  /// No description provided for @createInvoiceCustomerRecordGoneMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer record no longer exists'**
  String get createInvoiceCustomerRecordGoneMessage;

  /// No description provided for @createInvoiceCustomerRefreshedMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer details refreshed'**
  String get createInvoiceCustomerRefreshedMessage;

  /// No description provided for @fieldLabelLabel.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get fieldLabelLabel;

  /// No description provided for @hintLabelExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. Shipping'**
  String get hintLabelExample;

  /// No description provided for @tooltipRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get tooltipRemove;

  /// No description provided for @createInvoiceAddRowButton.
  ///
  /// In en, this message translates to:
  /// **'Add Row'**
  String get createInvoiceAddRowButton;

  /// No description provided for @fieldDiscountPerUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount per unit'**
  String get fieldDiscountPerUnitLabel;

  /// No description provided for @createInvoiceDiscountPerUnitFormulaOn.
  ///
  /// In en, this message translates to:
  /// **'(price − discount) × qty'**
  String get createInvoiceDiscountPerUnitFormulaOn;

  /// No description provided for @createInvoiceDiscountPerUnitFormulaOff.
  ///
  /// In en, this message translates to:
  /// **'(price × qty) − discount'**
  String get createInvoiceDiscountPerUnitFormulaOff;

  /// No description provided for @createInvoicePrevBalanceShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Prev. Balance'**
  String get createInvoicePrevBalanceShortLabel;

  /// No description provided for @createInvoicePreviousBalanceDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous Balance Due'**
  String get createInvoicePreviousBalanceDueLabel;

  /// No description provided for @createInvoicePaymentSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get createInvoicePaymentSectionLabel;

  /// No description provided for @createInvoiceBalanceDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance Due'**
  String get createInvoiceBalanceDueLabel;

  /// No description provided for @createInvoicePaymentNotRecordedMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice saved, but the payment was not recorded: {error}. Add it from the Invoices list.'**
  String createInvoicePaymentNotRecordedMessage(String error);

  /// No description provided for @createInvoiceDueShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get createInvoiceDueShortLabel;

  /// No description provided for @createInvoiceTotalDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Due'**
  String get createInvoiceTotalDueLabel;

  /// No description provided for @createInvoiceUpdatedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'{invoiceTypeLabel} updated successfully!'**
  String createInvoiceUpdatedSuccessMessage(String invoiceTypeLabel);

  /// No description provided for @createInvoiceTotalBelowPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'The new total is less than the {paid} already paid. Delete payments in Apply Payment first, or keep the total at or above that amount.'**
  String createInvoiceTotalBelowPaidMessage(String paid);

  /// No description provided for @createInvoiceErrorUpdatingMessage.
  ///
  /// In en, this message translates to:
  /// **'Error updating invoice: {e}'**
  String createInvoiceErrorUpdatingMessage(String e);

  /// No description provided for @createInvoiceCreatedHeadline.
  ///
  /// In en, this message translates to:
  /// **'{invoiceTypeLabel} Created Successfully!'**
  String createInvoiceCreatedHeadline(String invoiceTypeLabel);

  /// No description provided for @createInvoiceIdLabel.
  ///
  /// In en, this message translates to:
  /// **'{invoiceTypeLabel} ID: {invoiceNumber}'**
  String createInvoiceIdLabel(String invoiceTypeLabel, String invoiceNumber);

  /// No description provided for @createInvoiceViewDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get createInvoiceViewDetailsLabel;

  /// No description provided for @createInvoicePreviewPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview PDF'**
  String get createInvoicePreviewPdfLabel;

  /// No description provided for @createInvoicePreviewPdfTooltip.
  ///
  /// In en, this message translates to:
  /// **'Preview PDF (Ctrl+O)'**
  String get createInvoicePreviewPdfTooltip;

  /// No description provided for @createInvoicePrintPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Print PDF'**
  String get createInvoicePrintPdfLabel;

  /// No description provided for @createInvoicePrintPdfTooltip.
  ///
  /// In en, this message translates to:
  /// **'Print PDF (Ctrl+P)'**
  String get createInvoicePrintPdfTooltip;

  /// No description provided for @actionDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get actionDismiss;

  /// No description provided for @createInvoiceCreateNewInvoiceButton.
  ///
  /// In en, this message translates to:
  /// **'Create New Invoice'**
  String get createInvoiceCreateNewInvoiceButton;

  /// No description provided for @createInvoiceAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Create New {invoiceTypeLabel}'**
  String createInvoiceAppBarTitle(String invoiceTypeLabel);

  /// No description provided for @commonLoadingDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading data...'**
  String get commonLoadingDataMessage;

  /// No description provided for @createInvoiceAddItemBeforeCreatingMessage.
  ///
  /// In en, this message translates to:
  /// **'Add at least one item before creating the invoice.'**
  String get createInvoiceAddItemBeforeCreatingMessage;

  /// No description provided for @createInvoiceCreatedTitleShort.
  ///
  /// In en, this message translates to:
  /// **'{invoiceTypeLabel} Created'**
  String createInvoiceCreatedTitleShort(String invoiceTypeLabel);

  /// No description provided for @createInvoiceEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit {invoiceTypeLabel}'**
  String createInvoiceEditTitle(String invoiceTypeLabel);

  /// No description provided for @createInvoiceDuplicateAsTitle.
  ///
  /// In en, this message translates to:
  /// **'Duplicate as {invoiceTypeLabel}'**
  String createInvoiceDuplicateAsTitle(String invoiceTypeLabel);

  /// No description provided for @createInvoiceNewShortLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get createInvoiceNewShortLabel;

  /// No description provided for @createInvoiceNewInvoiceShortcutLabel.
  ///
  /// In en, this message translates to:
  /// **'New Invoice'**
  String get createInvoiceNewInvoiceShortcutLabel;

  /// No description provided for @createInvoiceSavingEllipsisLabel.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get createInvoiceSavingEllipsisLabel;

  /// No description provided for @createInvoiceSaveCustomerLabel.
  ///
  /// In en, this message translates to:
  /// **'Save customer'**
  String get createInvoiceSaveCustomerLabel;

  /// No description provided for @createInvoiceSelectExistingCustomerButton.
  ///
  /// In en, this message translates to:
  /// **'Select from existing'**
  String get createInvoiceSelectExistingCustomerButton;

  /// No description provided for @createInvoiceRefreshCustomerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh from saved customer'**
  String get createInvoiceRefreshCustomerTooltip;

  /// No description provided for @createInvoiceClearCustomerTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear customer selection'**
  String get createInvoiceClearCustomerTooltip;

  /// No description provided for @fieldCustomerNameRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer Name *'**
  String get fieldCustomerNameRequiredLabel;

  /// No description provided for @fieldBusinessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business Name'**
  String get fieldBusinessNameLabel;

  /// No description provided for @fieldPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get fieldPhoneLabel;

  /// No description provided for @fieldGstinVatLabel.
  ///
  /// In en, this message translates to:
  /// **'GSTIN / VAT'**
  String get fieldGstinVatLabel;

  /// No description provided for @fieldEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fieldEmailLabel;

  /// No description provided for @fieldAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get fieldAddressLabel;

  /// No description provided for @tooltipEditInLargerView.
  ///
  /// In en, this message translates to:
  /// **'Edit in larger view'**
  String get tooltipEditInLargerView;

  /// No description provided for @createInvoiceChooseCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a customer'**
  String get createInvoiceChooseCustomerTitle;

  /// No description provided for @createInvoiceSearchCustomerLabel.
  ///
  /// In en, this message translates to:
  /// **'Search customer'**
  String get createInvoiceSearchCustomerLabel;

  /// No description provided for @createInvoiceNoCustomersFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No customers found'**
  String get createInvoiceNoCustomersFoundMessage;

  /// No description provided for @createInvoiceDetailsHeading.
  ///
  /// In en, this message translates to:
  /// **'{invoiceTypeLabel} DETAILS'**
  String createInvoiceDetailsHeading(String invoiceTypeLabel);

  /// No description provided for @createInvoiceTypeFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice type'**
  String get createInvoiceTypeFieldLabel;

  /// No description provided for @createInvoiceTypeLockedHelperText.
  ///
  /// In en, this message translates to:
  /// **'Type can\'t be changed after creation'**
  String get createInvoiceTypeLockedHelperText;

  /// No description provided for @createInvoiceOrderDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Order date'**
  String get createInvoiceOrderDateLabel;

  /// No description provided for @createInvoiceOrderTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Order time'**
  String get createInvoiceOrderTimeLabel;

  /// No description provided for @createInvoiceDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get createInvoiceDueDateLabel;

  /// No description provided for @createInvoiceGstTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'GST title'**
  String get createInvoiceGstTitleLabel;

  /// No description provided for @createInvoiceTaxTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax title'**
  String get createInvoiceTaxTitleLabel;

  /// No description provided for @gstTitleTaxInvoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Invoice'**
  String get gstTitleTaxInvoiceLabel;

  /// No description provided for @gstTitleBillOfSupplyLabel.
  ///
  /// In en, this message translates to:
  /// **'Bill of Supply'**
  String get gstTitleBillOfSupplyLabel;

  /// No description provided for @gstTitleInvoiceCumBillLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice-cum-Bill of Supply'**
  String get gstTitleInvoiceCumBillLabel;

  /// No description provided for @gstTitleCashBillLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash Bill'**
  String get gstTitleCashBillLabel;

  /// No description provided for @gstTitleCreditNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit Note'**
  String get gstTitleCreditNoteLabel;

  /// No description provided for @gstTitleDebitNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Debit Note'**
  String get gstTitleDebitNoteLabel;

  /// No description provided for @gstTitleRevisedInvoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Revised Invoice'**
  String get gstTitleRevisedInvoiceLabel;

  /// No description provided for @createInvoiceSearchProductLabel.
  ///
  /// In en, this message translates to:
  /// **'Search by name or quick code & add'**
  String get createInvoiceSearchProductLabel;

  /// No description provided for @createInvoiceCustomItemButton.
  ///
  /// In en, this message translates to:
  /// **'Custom item'**
  String get createInvoiceCustomItemButton;

  /// No description provided for @createInvoiceNoProductsFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No products found'**
  String get createInvoiceNoProductsFoundMessage;

  /// No description provided for @createInvoiceItemAlreadyInProductListMessage.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" already exists in product list'**
  String createInvoiceItemAlreadyInProductListMessage(String name);

  /// No description provided for @createInvoiceProductSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} saved to product list'**
  String createInvoiceProductSavedMessage(String name);

  /// No description provided for @createInvoiceSaveToProductListTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save to product list'**
  String get createInvoiceSaveToProductListTooltip;

  /// No description provided for @tooltipEditItem.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get tooltipEditItem;

  /// No description provided for @tooltipRemoveItem.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get tooltipRemoveItem;

  /// No description provided for @createInvoiceNoItemsAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'No items added yet'**
  String get createInvoiceNoItemsAddedMessage;

  /// No description provided for @createInvoiceSearchHintMessage.
  ///
  /// In en, this message translates to:
  /// **'Search below or press Ctrl+F'**
  String get createInvoiceSearchHintMessage;

  /// No description provided for @createInvoiceDiscountFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Discount'**
  String get createInvoiceDiscountFieldLabel;

  /// No description provided for @discountTypeAmountShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Amt'**
  String get discountTypeAmountShortLabel;

  /// No description provided for @createInvoiceNotesOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get createInvoiceNotesOptionalLabel;

  /// No description provided for @createInvoiceNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Payment terms, thank-you note…'**
  String get createInvoiceNotesHint;

  /// No description provided for @createInvoiceNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get createInvoiceNotesTitle;

  /// No description provided for @createInvoiceHideNumberInPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Hide invoice number in PDF'**
  String get createInvoiceHideNumberInPdfLabel;

  /// No description provided for @createInvoiceCustomNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom number (optional)'**
  String get createInvoiceCustomNumberLabel;

  /// No description provided for @createInvoiceCustomNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. QUO-2026-014 — shown in PDF instead'**
  String get createInvoiceCustomNumberHint;

  /// No description provided for @createInvoiceEnableTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable tax'**
  String get createInvoiceEnableTaxLabel;

  /// No description provided for @createInvoiceGlobalRateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Global rate'**
  String get createInvoiceGlobalRateTooltip;

  /// No description provided for @createInvoicePerItemRateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Per item rate'**
  String get createInvoicePerItemRateTooltip;

  /// No description provided for @createInvoiceDefaultTaxRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Default tax rate'**
  String get createInvoiceDefaultTaxRateLabel;

  /// No description provided for @createInvoiceTaxRateFromProductMessage.
  ///
  /// In en, this message translates to:
  /// **'Tax rate from each product'**
  String get createInvoiceTaxRateFromProductMessage;

  /// No description provided for @createInvoiceInterStateLabel.
  ///
  /// In en, this message translates to:
  /// **'Interstate supply (IGST)'**
  String get createInvoiceInterStateLabel;

  /// No description provided for @createInvoicePaymentUpiAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment UPI account'**
  String get createInvoicePaymentUpiAccountLabel;

  /// No description provided for @commonNoneLabel.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get commonNoneLabel;

  /// No description provided for @createInvoiceBankAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get createInvoiceBankAccountLabel;

  /// No description provided for @fieldSubtotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get fieldSubtotalLabel;

  /// No description provided for @createInvoiceDiscountColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount:'**
  String get createInvoiceDiscountColonLabel;

  /// No description provided for @fieldTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get fieldTaxLabel;

  /// No description provided for @createInvoiceExtraCostFallbackLabel.
  ///
  /// In en, this message translates to:
  /// **'Extra Cost'**
  String get createInvoiceExtraCostFallbackLabel;

  /// No description provided for @createInvoiceDiscountPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Discount ({toStringAsFixed}%):'**
  String createInvoiceDiscountPercentLabel(String toStringAsFixed);

  /// No description provided for @createInvoiceInvoiceDiscountColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Discount:'**
  String get createInvoiceInvoiceDiscountColonLabel;

  /// No description provided for @fieldTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get fieldTotalLabel;

  /// No description provided for @createInvoicePreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get createInvoicePreviewLabel;

  /// No description provided for @createInvoicePreviewTooltip.
  ///
  /// In en, this message translates to:
  /// **'Preview (Ctrl+O)'**
  String get createInvoicePreviewTooltip;

  /// No description provided for @createInvoiceDownloadLabel.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get createInvoiceDownloadLabel;

  /// No description provided for @createInvoicePrintTooltip.
  ///
  /// In en, this message translates to:
  /// **'Print (Ctrl+P)'**
  String get createInvoicePrintTooltip;

  /// No description provided for @fieldUnitOverrideLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit (override)'**
  String get fieldUnitOverrideLabel;

  /// No description provided for @commonCustomEllipsisLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom…'**
  String get commonCustomEllipsisLabel;

  /// No description provided for @fieldCustomUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom unit'**
  String get fieldCustomUnitLabel;

  /// No description provided for @invoiceMgmtMoveToTrashTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to Trash'**
  String get invoiceMgmtMoveToTrashTitle;

  /// No description provided for @invoiceMgmtMoveToTrashBody.
  ///
  /// In en, this message translates to:
  /// **'Move Invoice #{number} to trash?'**
  String invoiceMgmtMoveToTrashBody(String number);

  /// No description provided for @invoiceMgmtMovedToTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice moved to trash.'**
  String get invoiceMgmtMovedToTrashMessage;

  /// No description provided for @invoiceMgmtFailedToLoadMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load invoices: {error}'**
  String invoiceMgmtFailedToLoadMessage(String error);

  /// No description provided for @invoiceMgmtExportToCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'Export {type} to CSV'**
  String invoiceMgmtExportToCsvTitle(String type);

  /// No description provided for @invoiceMgmtExportAllRecordsLabel.
  ///
  /// In en, this message translates to:
  /// **'Export All Records'**
  String get invoiceMgmtExportAllRecordsLabel;

  /// No description provided for @invoiceMgmtFilterByDateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Or filter by date range:'**
  String get invoiceMgmtFilterByDateRangeLabel;

  /// No description provided for @invoiceMgmtFromDateLabel.
  ///
  /// In en, this message translates to:
  /// **'From Date'**
  String get invoiceMgmtFromDateLabel;

  /// No description provided for @invoiceMgmtToDateLabel.
  ///
  /// In en, this message translates to:
  /// **'To Date'**
  String get invoiceMgmtToDateLabel;

  /// No description provided for @invoiceMgmtDateRangeInvalidMessage.
  ///
  /// In en, this message translates to:
  /// **'To date must be after From date.'**
  String get invoiceMgmtDateRangeInvalidMessage;

  /// No description provided for @actionExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get actionExport;

  /// No description provided for @invoiceMgmtExportedRecordsMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Exported 1 record to: {path}} other{Exported {count} records to: {path}}}'**
  String invoiceMgmtExportedRecordsMessage(int count, String path);

  /// No description provided for @invoiceMgmtExportFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String invoiceMgmtExportFailedMessage(String error);

  /// No description provided for @invoiceMgmtBulkMoveToTrashBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Move 1 invoice to trash?} other{Move {count} invoices to trash?}}'**
  String invoiceMgmtBulkMoveToTrashBody(int count);

  /// No description provided for @invoiceMgmtBulkMovedToTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice moved to trash.} other{{count} invoices moved to trash.}}'**
  String invoiceMgmtBulkMovedToTrashMessage(int count);

  /// No description provided for @invoiceMgmtBulkDeleteFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Bulk delete failed: {error}'**
  String invoiceMgmtBulkDeleteFailedMessage(String error);

  /// No description provided for @invoiceMgmtBulkExportedCsvMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Exported 1 invoice to CSV} other{Exported {count} invoices to CSV}}'**
  String invoiceMgmtBulkExportedCsvMessage(int count);

  /// No description provided for @invoiceMgmtCsvExportFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'CSV export failed: {error}'**
  String invoiceMgmtCsvExportFailedMessage(String error);

  /// No description provided for @invoiceMgmtDownloadPdfsTitle.
  ///
  /// In en, this message translates to:
  /// **'Download PDFs'**
  String get invoiceMgmtDownloadPdfsTitle;

  /// No description provided for @invoiceMgmtSavePdfsPromptMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{How would you like to save 1 PDF?} other{How would you like to save {count} PDFs?}}'**
  String invoiceMgmtSavePdfsPromptMessage(int count);

  /// No description provided for @invoiceMgmtSaveToFolderLabel.
  ///
  /// In en, this message translates to:
  /// **'Save to Folder'**
  String get invoiceMgmtSaveToFolderLabel;

  /// No description provided for @invoiceMgmtSaveAsZipLabel.
  ///
  /// In en, this message translates to:
  /// **'Save as ZIP'**
  String get invoiceMgmtSaveAsZipLabel;

  /// No description provided for @invoiceMgmtChooseFolderDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose folder to save PDFs'**
  String get invoiceMgmtChooseFolderDialogTitle;

  /// No description provided for @invoiceMgmtSaveZipDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save ZIP file'**
  String get invoiceMgmtSaveZipDialogTitle;

  /// No description provided for @invoiceMgmtCreatingZipLabel.
  ///
  /// In en, this message translates to:
  /// **'Creating ZIP'**
  String get invoiceMgmtCreatingZipLabel;

  /// No description provided for @invoiceMgmtGeneratingPdfsLabel.
  ///
  /// In en, this message translates to:
  /// **'Generating PDFs'**
  String get invoiceMgmtGeneratingPdfsLabel;

  /// No description provided for @invoiceMgmtProcessingPdfsMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Processing 1 PDF...} other{Processing {count} PDFs...}}'**
  String invoiceMgmtProcessingPdfsMessage(int count);

  /// No description provided for @invoiceMgmtSavedToMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved to: {path}'**
  String invoiceMgmtSavedToMessage(String path);

  /// No description provided for @invoiceMgmtPdfExportFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'PDF export failed: {error}'**
  String invoiceMgmtPdfExportFailedMessage(String error);

  /// No description provided for @invoiceMgmtDownloadByFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Download PDFs by Filter'**
  String get invoiceMgmtDownloadByFilterTitle;

  /// No description provided for @invoiceMgmtByDateLabel.
  ///
  /// In en, this message translates to:
  /// **'By Date'**
  String get invoiceMgmtByDateLabel;

  /// No description provided for @invoiceMgmtByInvoiceNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'By Invoice Number'**
  String get invoiceMgmtByInvoiceNumberLabel;

  /// No description provided for @invoiceMgmtFromInvoiceNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'From invoice #'**
  String get invoiceMgmtFromInvoiceNumberLabel;

  /// No description provided for @invoiceMgmtToInvoiceNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'To invoice #'**
  String get invoiceMgmtToInvoiceNumberLabel;

  /// No description provided for @invoiceMgmtCheckCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Check count'**
  String get invoiceMgmtCheckCountLabel;

  /// No description provided for @invoiceMgmtInvoicesExceedLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'{count} invoices — exceeds limit of {limit}'**
  String invoiceMgmtInvoicesExceedLimitMessage(int count, int limit);

  /// No description provided for @invoiceMgmtInvoicesMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice match} other{{count} invoices match}}'**
  String invoiceMgmtInvoicesMatchMessage(int count);

  /// No description provided for @invoiceMgmtMaxPdfsPerDownloadMessage.
  ///
  /// In en, this message translates to:
  /// **'Max {limit} PDFs per download. Narrow your filter.'**
  String invoiceMgmtMaxPdfsPerDownloadMessage(int limit);

  /// No description provided for @invoiceMgmtNoInvoicesForFilterMessage.
  ///
  /// In en, this message translates to:
  /// **'No invoices found for the selected filter.'**
  String get invoiceMgmtNoInvoicesForFilterMessage;

  /// No description provided for @invoiceMgmtFilterExceedsLimitMessage.
  ///
  /// In en, this message translates to:
  /// **'Filter returned {count} invoices — max is {limit}.'**
  String invoiceMgmtFilterExceedsLimitMessage(int count, int limit);

  /// No description provided for @invoiceMgmtFilterInvoicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter Invoices'**
  String get invoiceMgmtFilterInvoicesTitle;

  /// No description provided for @invoiceMgmtHideFullyPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Hide fully paid invoices'**
  String get invoiceMgmtHideFullyPaidLabel;

  /// No description provided for @invoiceMgmtHideDeclinedLabel.
  ///
  /// In en, this message translates to:
  /// **'Hide declined invoices'**
  String get invoiceMgmtHideDeclinedLabel;

  /// No description provided for @invoiceMgmtPaymentStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment status'**
  String get invoiceMgmtPaymentStatusLabel;

  /// No description provided for @invoiceMgmtDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get invoiceMgmtDueDateLabel;

  /// No description provided for @invoiceMgmtInvoiceDateRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice date range'**
  String get invoiceMgmtInvoiceDateRangeLabel;

  /// No description provided for @invoiceMgmtInvoiceNumberRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice # range'**
  String get invoiceMgmtInvoiceNumberRangeLabel;

  /// No description provided for @invoiceMgmtFromHashLabel.
  ///
  /// In en, this message translates to:
  /// **'From #'**
  String get invoiceMgmtFromHashLabel;

  /// No description provided for @invoiceMgmtToHashLabel.
  ///
  /// In en, this message translates to:
  /// **'To #'**
  String get invoiceMgmtToHashLabel;

  /// No description provided for @actionReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get actionReset;

  /// No description provided for @actionApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get actionApply;

  /// No description provided for @invoiceMgmtSortByTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get invoiceMgmtSortByTitle;

  /// No description provided for @invoiceMgmtSearchHintMessage.
  ///
  /// In en, this message translates to:
  /// **'Search by Invoice ID or Customer Name…'**
  String get invoiceMgmtSearchHintMessage;

  /// No description provided for @invoiceMgmtFilterLabel.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get invoiceMgmtFilterLabel;

  /// No description provided for @invoiceMgmtSortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get invoiceMgmtSortLabel;

  /// No description provided for @invoiceMgmtTotalPageStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {total}   ·   Page {page}/{totalPages}'**
  String invoiceMgmtTotalPageStatusLabel(int total, int page, int totalPages);

  /// No description provided for @invoiceMgmtSelectedCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String invoiceMgmtSelectedCountLabel(int count);

  /// No description provided for @invoiceMgmtDeselectLabel.
  ///
  /// In en, this message translates to:
  /// **'Deselect'**
  String get invoiceMgmtDeselectLabel;

  /// No description provided for @invoiceMgmtSelectPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Page'**
  String get invoiceMgmtSelectPageLabel;

  /// No description provided for @invoiceMgmtMarkPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Mark Paid'**
  String get invoiceMgmtMarkPaidLabel;

  /// No description provided for @invoiceMgmtCsvLabel.
  ///
  /// In en, this message translates to:
  /// **'CSV'**
  String get invoiceMgmtCsvLabel;

  /// No description provided for @invoiceMgmtPdfsLabel.
  ///
  /// In en, this message translates to:
  /// **'PDFs'**
  String get invoiceMgmtPdfsLabel;

  /// No description provided for @invoiceMgmtTrashLabel.
  ///
  /// In en, this message translates to:
  /// **'Trash'**
  String get invoiceMgmtTrashLabel;

  /// No description provided for @actionApplyPayment.
  ///
  /// In en, this message translates to:
  /// **'Apply Payment'**
  String get actionApplyPayment;

  /// No description provided for @invoiceMgmtMoreActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get invoiceMgmtMoreActionsTooltip;

  /// No description provided for @invoiceMgmtColSlNo.
  ///
  /// In en, this message translates to:
  /// **'Sl No'**
  String get invoiceMgmtColSlNo;

  /// No description provided for @invoiceMgmtColInvoiceCustomer.
  ///
  /// In en, this message translates to:
  /// **'Invoice / Customer'**
  String get invoiceMgmtColInvoiceCustomer;

  /// No description provided for @invoiceMgmtColTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get invoiceMgmtColTitle;

  /// No description provided for @invoiceMgmtColDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get invoiceMgmtColDate;

  /// No description provided for @invoiceMgmtColItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get invoiceMgmtColItems;

  /// No description provided for @invoiceMgmtColStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get invoiceMgmtColStatus;

  /// No description provided for @invoiceMgmtColOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get invoiceMgmtColOutstanding;

  /// No description provided for @invoiceMgmtColActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get invoiceMgmtColActions;

  /// No description provided for @invoiceMgmtRowsPerPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Rows per page:'**
  String get invoiceMgmtRowsPerPageLabel;

  /// No description provided for @actionPrevious.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get actionPrevious;

  /// No description provided for @invoiceMgmtPageOfLabel.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {totalPages}'**
  String invoiceMgmtPageOfLabel(int page, int totalPages);

  /// No description provided for @invoiceMgmtNoResultsForQueryMessage.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String invoiceMgmtNoResultsForQueryMessage(String query);

  /// No description provided for @invoiceMgmtNoFilteredTypeFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No {type} found'**
  String invoiceMgmtNoFilteredTypeFoundMessage(String type);

  /// No description provided for @invoiceMgmtCreateFirstTypeMessage.
  ///
  /// In en, this message translates to:
  /// **'Create your first {type} to see it here'**
  String invoiceMgmtCreateFirstTypeMessage(String type);

  /// No description provided for @invoiceMgmtTryAdjustingFiltersMessage.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or filters'**
  String get invoiceMgmtTryAdjustingFiltersMessage;

  /// No description provided for @invoiceMgmtDownloadByRangeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Download PDFs by date or invoice range'**
  String get invoiceMgmtDownloadByRangeTooltip;

  /// No description provided for @invoiceMgmtExportAllCsvTooltip.
  ///
  /// In en, this message translates to:
  /// **'Export all to CSV'**
  String get invoiceMgmtExportAllCsvTooltip;

  /// No description provided for @invoiceMgmtDownloadByRangeMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Download PDFs by range'**
  String get invoiceMgmtDownloadByRangeMenuLabel;

  /// No description provided for @invoiceMgmtManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'{type} Management'**
  String invoiceMgmtManagementTitle(String type);

  /// No description provided for @invoiceMgmtNewDocumentButton.
  ///
  /// In en, this message translates to:
  /// **'New {type}'**
  String invoiceMgmtNewDocumentButton(String type);

  /// No description provided for @invoiceMgmtConvertToInvoiceAction.
  ///
  /// In en, this message translates to:
  /// **'Convert to Invoice'**
  String get invoiceMgmtConvertToInvoiceAction;

  /// No description provided for @invoiceMgmtConvertAgainTitle.
  ///
  /// In en, this message translates to:
  /// **'Convert again?'**
  String get invoiceMgmtConvertAgainTitle;

  /// No description provided for @invoiceMgmtConvertAgainBody.
  ///
  /// In en, this message translates to:
  /// **'Quotation {number} was already converted to an invoice. Create another invoice from it?'**
  String invoiceMgmtConvertAgainBody(String number);

  /// No description provided for @invoiceMgmtMarkAsSent.
  ///
  /// In en, this message translates to:
  /// **'Mark as sent'**
  String get invoiceMgmtMarkAsSent;

  /// No description provided for @invoiceMgmtMarkAsAccepted.
  ///
  /// In en, this message translates to:
  /// **'Mark as accepted'**
  String get invoiceMgmtMarkAsAccepted;

  /// No description provided for @invoiceMgmtMarkAsDeclined.
  ///
  /// In en, this message translates to:
  /// **'Mark as declined'**
  String get invoiceMgmtMarkAsDeclined;

  /// No description provided for @quotationStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get quotationStatusDraft;

  /// No description provided for @quotationStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get quotationStatusSent;

  /// No description provided for @quotationStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get quotationStatusAccepted;

  /// No description provided for @quotationStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get quotationStatusDeclined;

  /// No description provided for @quotationStatusConverted.
  ///
  /// In en, this message translates to:
  /// **'Converted'**
  String get quotationStatusConverted;

  /// No description provided for @invoiceMgmtDeclineInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel / void this sale?'**
  String get invoiceMgmtDeclineInvoiceTitle;

  /// No description provided for @invoiceMgmtDeclineInvoiceBody.
  ///
  /// In en, this message translates to:
  /// **'#{number} will be marked as declined. It stays in the list but no longer counts in reports or balances. This can\'t be undone.'**
  String invoiceMgmtDeclineInvoiceBody(String number);

  /// No description provided for @invoiceMgmtDeclineHasPaymentsMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{number} has payments recorded. Delete them in Apply Payment before declining.'**
  String invoiceMgmtDeclineHasPaymentsMessage(String number);

  /// No description provided for @invoiceMgmtDeclinedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Sale cancelled (void), stock returned.'**
  String get invoiceMgmtDeclinedSuccessMessage;

  /// No description provided for @invoiceStatusDeclinedBadge.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get invoiceStatusDeclinedBadge;

  /// No description provided for @createInvoiceConvertTitle.
  ///
  /// In en, this message translates to:
  /// **'Convert to Invoice'**
  String get createInvoiceConvertTitle;

  /// No description provided for @createInvoiceConvertedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Converted to Invoice #{invoiceNumber}'**
  String createInvoiceConvertedSuccessMessage(String invoiceNumber);

  /// No description provided for @createInvoiceTrashQuotationAction.
  ///
  /// In en, this message translates to:
  /// **'Trash quote'**
  String get createInvoiceTrashQuotationAction;

  /// No description provided for @createInvoiceQuotationTrashedMessage.
  ///
  /// In en, this message translates to:
  /// **'Quotation moved to trash'**
  String get createInvoiceQuotationTrashedMessage;

  /// No description provided for @invoiceMgmtOverdueBadge.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get invoiceMgmtOverdueBadge;

  /// No description provided for @invoiceMgmtTodayBadge.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get invoiceMgmtTodayBadge;

  /// No description provided for @invoiceMgmtTrashIsEmptyLabel.
  ///
  /// In en, this message translates to:
  /// **'Trash is empty'**
  String get invoiceMgmtTrashIsEmptyLabel;

  /// No description provided for @actionRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get actionRestore;

  /// No description provided for @invoiceMgmtPermanentlyDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete'**
  String get invoiceMgmtPermanentlyDeleteTitle;

  /// No description provided for @invoiceMgmtPermanentlyDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete Invoice #{number}? This cannot be undone.'**
  String invoiceMgmtPermanentlyDeleteBody(String number);

  /// No description provided for @invoiceMgmtInvoiceRestoredMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice restored.'**
  String get invoiceMgmtInvoiceRestoredMessage;

  /// No description provided for @invoiceMgmtAnyDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get invoiceMgmtAnyDateLabel;

  /// No description provided for @invoiceMgmtStatusAllLabel.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get invoiceMgmtStatusAllLabel;

  /// No description provided for @invoiceMgmtDueAllLabel.
  ///
  /// In en, this message translates to:
  /// **'All Dues'**
  String get invoiceMgmtDueAllLabel;

  /// No description provided for @invoiceMgmtDueTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Today'**
  String get invoiceMgmtDueTodayLabel;

  /// No description provided for @invoiceMgmtDueWeekLabel.
  ///
  /// In en, this message translates to:
  /// **'Due This Week'**
  String get invoiceMgmtDueWeekLabel;

  /// No description provided for @invoiceMgmtDueMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'Due This Month'**
  String get invoiceMgmtDueMonthLabel;

  /// No description provided for @invoiceMgmtSortRecentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get invoiceMgmtSortRecentlyAdded;

  /// No description provided for @invoiceMgmtSortOldestAdded.
  ///
  /// In en, this message translates to:
  /// **'Oldest Added'**
  String get invoiceMgmtSortOldestAdded;

  /// No description provided for @invoiceMgmtSortDateNewest.
  ///
  /// In en, this message translates to:
  /// **'Invoice Date (Newest First)'**
  String get invoiceMgmtSortDateNewest;

  /// No description provided for @invoiceMgmtSortDateOldest.
  ///
  /// In en, this message translates to:
  /// **'Invoice Date (Oldest First)'**
  String get invoiceMgmtSortDateOldest;

  /// No description provided for @invoiceMgmtSortCustomerAZ.
  ///
  /// In en, this message translates to:
  /// **'Customer Name (A–Z)'**
  String get invoiceMgmtSortCustomerAZ;

  /// No description provided for @invoiceMgmtSortCustomerZA.
  ///
  /// In en, this message translates to:
  /// **'Customer Name (Z–A)'**
  String get invoiceMgmtSortCustomerZA;

  /// No description provided for @invoiceMgmtMarkAsPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark as Paid'**
  String get invoiceMgmtMarkAsPaidTitle;

  /// No description provided for @invoiceMgmtMarkAsPaidBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Mark 1 invoice as fully paid?} other{Mark {count} invoices as fully paid?}}'**
  String invoiceMgmtMarkAsPaidBody(int count);

  /// No description provided for @invoiceMgmtAlreadyPaidNoteMessage.
  ///
  /// In en, this message translates to:
  /// **'\n({count} already paid — will be skipped)'**
  String invoiceMgmtAlreadyPaidNoteMessage(int count);

  /// No description provided for @invoiceMgmtAllAlreadyPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'All selected invoices are already fully paid.'**
  String get invoiceMgmtAllAlreadyPaidMessage;

  /// No description provided for @invoiceMgmtMarkedAsPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice marked as paid.} other{{count} invoices marked as paid.}}'**
  String invoiceMgmtMarkedAsPaidMessage(int count);

  /// No description provided for @invoiceMgmtMarkAsPaidFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to mark as paid: {error}'**
  String invoiceMgmtMarkAsPaidFailedMessage(String error);

  /// No description provided for @fieldNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldNameLabel;

  /// No description provided for @customerMgmtEditCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Customer'**
  String get customerMgmtEditCustomerTitle;

  /// No description provided for @customerMgmtViewCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'View Customer'**
  String get customerMgmtViewCustomerTitle;

  /// No description provided for @fieldTaxVatNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'{taxWord} / VAT Number'**
  String fieldTaxVatNumberLabel(String taxWord);

  /// No description provided for @customerMgmtUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer updated successfully!'**
  String get customerMgmtUpdatedMessage;

  /// No description provided for @fieldRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please enter {field}'**
  String fieldRequiredMessage(String field);

  /// No description provided for @customerMgmtConfirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get customerMgmtConfirmDeleteTitle;

  /// No description provided for @customerMgmtDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String customerMgmtDeleteConfirmBody(String name);

  /// No description provided for @customerMgmtDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer deleted successfully!'**
  String get customerMgmtDeletedMessage;

  /// No description provided for @customerMgmtSaveSampleCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Sample CSV'**
  String get customerMgmtSaveSampleCsvDialogTitle;

  /// No description provided for @customerMgmtSampleSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Sample CSV saved successfully!'**
  String get customerMgmtSampleSavedMessage;

  /// No description provided for @customerMgmtErrorSavingSampleMessage.
  ///
  /// In en, this message translates to:
  /// **'Error saving sample: {error}'**
  String customerMgmtErrorSavingSampleMessage(String error);

  /// No description provided for @customerMgmtImportCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Customers from CSV'**
  String get customerMgmtImportCsvDialogTitle;

  /// No description provided for @customerMgmtCsvFormatInstructionMessage.
  ///
  /// In en, this message translates to:
  /// **'Your CSV file must use the following column headers (exact spelling, any order):'**
  String get customerMgmtCsvFormatInstructionMessage;

  /// No description provided for @customerMgmtCsvColColumnHeader.
  ///
  /// In en, this message translates to:
  /// **'Column'**
  String get customerMgmtCsvColColumnHeader;

  /// No description provided for @customerMgmtCsvColRequiredHeader.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get customerMgmtCsvColRequiredHeader;

  /// No description provided for @customerMgmtCsvColDescriptionHeader.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get customerMgmtCsvColDescriptionHeader;

  /// No description provided for @commonYesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get commonYesLabel;

  /// No description provided for @commonNoLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get commonNoLabel;

  /// No description provided for @customerMgmtCsvDescName.
  ///
  /// In en, this message translates to:
  /// **'Customer full name'**
  String get customerMgmtCsvDescName;

  /// No description provided for @customerMgmtCsvDescEmail.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get customerMgmtCsvDescEmail;

  /// No description provided for @customerMgmtCsvDescPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get customerMgmtCsvDescPhone;

  /// No description provided for @customerMgmtCsvDescAddress.
  ///
  /// In en, this message translates to:
  /// **'Full address'**
  String get customerMgmtCsvDescAddress;

  /// No description provided for @customerMgmtCsvDescBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Company / business name'**
  String get customerMgmtCsvDescBusinessName;

  /// No description provided for @customerMgmtCsvDescTaxNumber.
  ///
  /// In en, this message translates to:
  /// **'Tax / VAT / GSTIN number'**
  String get customerMgmtCsvDescTaxNumber;

  /// No description provided for @customerMgmtCsvMaxRowsNote.
  ///
  /// In en, this message translates to:
  /// **'Maximum {max} rows per import.'**
  String customerMgmtCsvMaxRowsNote(int max);

  /// No description provided for @customerMgmtCsvDuplicatesNote.
  ///
  /// In en, this message translates to:
  /// **'Duplicates are detected by email or phone. You will be asked to overwrite or skip each one.'**
  String get customerMgmtCsvDuplicatesNote;

  /// No description provided for @customerMgmtCsvMissingNameNote.
  ///
  /// In en, this message translates to:
  /// **'Rows missing a name are skipped and reported at the end.'**
  String get customerMgmtCsvMissingNameNote;

  /// No description provided for @customerMgmtCsvEncodingNote.
  ///
  /// In en, this message translates to:
  /// **'UTF-8 encoding recommended. Excel BOM is handled automatically.'**
  String get customerMgmtCsvEncodingNote;

  /// No description provided for @customerMgmtDownloadSampleCsvButton.
  ///
  /// In en, this message translates to:
  /// **'Download Sample CSV'**
  String get customerMgmtDownloadSampleCsvButton;

  /// No description provided for @customerMgmtChooseFileButton.
  ///
  /// In en, this message translates to:
  /// **'Choose File'**
  String get customerMgmtChooseFileButton;

  /// No description provided for @customerMgmtSelectCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Customer CSV'**
  String get customerMgmtSelectCsvDialogTitle;

  /// No description provided for @customerMgmtCsvEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'CSV file is empty.'**
  String get customerMgmtCsvEmptyMessage;

  /// No description provided for @customerMgmtCsvMissingNameColumnMessage.
  ///
  /// In en, this message translates to:
  /// **'CSV missing required column: \"name\"'**
  String get customerMgmtCsvMissingNameColumnMessage;

  /// No description provided for @customerMgmtUnknownColumnMessage.
  ///
  /// In en, this message translates to:
  /// **'Unknown column \"{col}\". Expected: {expected}'**
  String customerMgmtUnknownColumnMessage(String col, String expected);

  /// No description provided for @customerMgmtCsvTooManyRowsMessage.
  ///
  /// In en, this message translates to:
  /// **'CSV has {count} rows. Maximum is {max}. Please split the file.'**
  String customerMgmtCsvTooManyRowsMessage(int count, int max);

  /// No description provided for @customerMgmtImportingTitle.
  ///
  /// In en, this message translates to:
  /// **'Importing Customers'**
  String get customerMgmtImportingTitle;

  /// No description provided for @customerMgmtValidatingRowsMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Checking for duplicates and validating 1 row...} other{Checking for duplicates and validating {count} rows...}}'**
  String customerMgmtValidatingRowsMessage(int count);

  /// No description provided for @customerMgmtRowMissingNameMessage.
  ///
  /// In en, this message translates to:
  /// **'Row {n}: missing name — skipped'**
  String customerMgmtRowMissingNameMessage(int n);

  /// No description provided for @customerMgmtCsvReadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error reading CSV: {error}'**
  String customerMgmtCsvReadErrorMessage(String error);

  /// No description provided for @customerMgmtImportPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Preview'**
  String get customerMgmtImportPreviewTitle;

  /// No description provided for @customerMgmtNewCountChip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new} other{{count} new}}'**
  String customerMgmtNewCountChip(int count);

  /// No description provided for @customerMgmtDuplicatesCountChip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 duplicate} other{{count} duplicates}}'**
  String customerMgmtDuplicatesCountChip(int count);

  /// No description provided for @customerMgmtErrorsCountChip.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 error} other{{count} errors}}'**
  String customerMgmtErrorsCountChip(int count);

  /// No description provided for @customerMgmtDuplicatesMatchedLabel.
  ///
  /// In en, this message translates to:
  /// **'Duplicates (matched by email or phone):'**
  String get customerMgmtDuplicatesMatchedLabel;

  /// No description provided for @customerMgmtOverwriteAllButton.
  ///
  /// In en, this message translates to:
  /// **'Overwrite All'**
  String get customerMgmtOverwriteAllButton;

  /// No description provided for @customerMgmtSkipAllButton.
  ///
  /// In en, this message translates to:
  /// **'Skip All'**
  String get customerMgmtSkipAllButton;

  /// No description provided for @customerMgmtOverwriteLabel.
  ///
  /// In en, this message translates to:
  /// **'Overwrite'**
  String get customerMgmtOverwriteLabel;

  /// No description provided for @customerMgmtSkippedRowsLabel.
  ///
  /// In en, this message translates to:
  /// **'Skipped rows (errors):'**
  String get customerMgmtSkippedRowsLabel;

  /// No description provided for @customerMgmtErrorBulletLabel.
  ///
  /// In en, this message translates to:
  /// **'• {error}'**
  String customerMgmtErrorBulletLabel(String error);

  /// No description provided for @customerMgmtWillImportMessage.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{Will import 1 customer.} other{Will import {total} customers.}}'**
  String customerMgmtWillImportMessage(int total);

  /// No description provided for @customerMgmtImportCountButton.
  ///
  /// In en, this message translates to:
  /// **'Import {total}'**
  String customerMgmtImportCountButton(int total);

  /// No description provided for @customerMgmtDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All Customers'**
  String get customerMgmtDeleteAllTitle;

  /// No description provided for @customerMgmtNoCustomersToDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'No customers to delete.'**
  String get customerMgmtNoCustomersToDeleteMessage;

  /// No description provided for @customerMgmtDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This will permanently delete all 1 customer. Existing invoices are not affected. This cannot be undone.} other{This will permanently delete all {count} customers. Existing invoices are not affected. This cannot be undone.}}'**
  String customerMgmtDeleteAllBody(int count);

  /// No description provided for @customerMgmtDeleteAllButton.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get customerMgmtDeleteAllButton;

  /// No description provided for @customerMgmtAllDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'All customers deleted.'**
  String get customerMgmtAllDeletedMessage;

  /// No description provided for @customerMgmtDeleteAllErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error deleting customers: {error}'**
  String customerMgmtDeleteAllErrorMessage(String error);

  /// No description provided for @customerMgmtSaveCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Customer CSV'**
  String get customerMgmtSaveCsvDialogTitle;

  /// No description provided for @customerMgmtCsvExportedMessage.
  ///
  /// In en, this message translates to:
  /// **'CSV exported successfully!'**
  String get customerMgmtCsvExportedMessage;

  /// No description provided for @customerMgmtCsvExportErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error exporting CSV: {error}'**
  String customerMgmtCsvExportErrorMessage(String error);

  /// No description provided for @customerMgmtSavePdfDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Customer PDF'**
  String get customerMgmtSavePdfDialogTitle;

  /// No description provided for @customerMgmtPdfExportedMessage.
  ///
  /// In en, this message translates to:
  /// **'PDF exported successfully!'**
  String get customerMgmtPdfExportedMessage;

  /// No description provided for @customerMgmtPdfExportErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error exporting PDF: {error}'**
  String customerMgmtPdfExportErrorMessage(String error);

  /// No description provided for @customerMgmtTotalCustomersLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Customers'**
  String get customerMgmtTotalCustomersLabel;

  /// No description provided for @customerMgmtAllCustomersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All customers'**
  String get customerMgmtAllCustomersSubtitle;

  /// No description provided for @customerMgmtBusinessesLabel.
  ///
  /// In en, this message translates to:
  /// **'Businesses'**
  String get customerMgmtBusinessesLabel;

  /// No description provided for @customerMgmtRegisteredBusinessesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Registered businesses'**
  String get customerMgmtRegisteredBusinessesSubtitle;

  /// No description provided for @customerMgmtIndividualsLabel.
  ///
  /// In en, this message translates to:
  /// **'Individuals'**
  String get customerMgmtIndividualsLabel;

  /// No description provided for @customerMgmtIndividualCustomersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Individual customers'**
  String get customerMgmtIndividualCustomersSubtitle;

  /// No description provided for @customerMgmtTaxRegisteredLabel.
  ///
  /// In en, this message translates to:
  /// **'{taxWord} Registered'**
  String customerMgmtTaxRegisteredLabel(String taxWord);

  /// No description provided for @customerMgmtWithTaxNumberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'With {taxWord} number'**
  String customerMgmtWithTaxNumberSubtitle(String taxWord);

  /// No description provided for @customerMgmtWithoutTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Without {taxWord}'**
  String customerMgmtWithoutTaxLabel(String taxWord);

  /// No description provided for @customerMgmtTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Management'**
  String get customerMgmtTitle;

  /// No description provided for @customerMgmtSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your customers and contact details'**
  String get customerMgmtSubtitle;

  /// No description provided for @actionImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get actionImport;

  /// No description provided for @customerMgmtExportPdfMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get customerMgmtExportPdfMenuLabel;

  /// No description provided for @customerMgmtNewCustomerButton.
  ///
  /// In en, this message translates to:
  /// **'New Customer'**
  String get customerMgmtNewCustomerButton;

  /// No description provided for @customerMgmtSortNameAZ.
  ///
  /// In en, this message translates to:
  /// **'Name A-Z'**
  String get customerMgmtSortNameAZ;

  /// No description provided for @customerMgmtSortNameZA.
  ///
  /// In en, this message translates to:
  /// **'Name Z-A'**
  String get customerMgmtSortNameZA;

  /// No description provided for @customerMgmtSortIdOldest.
  ///
  /// In en, this message translates to:
  /// **'ID (oldest first)'**
  String get customerMgmtSortIdOldest;

  /// No description provided for @customerMgmtSortIdNewest.
  ///
  /// In en, this message translates to:
  /// **'ID (newest first)'**
  String get customerMgmtSortIdNewest;

  /// No description provided for @customerMgmtSortOutstandingHighLow.
  ///
  /// In en, this message translates to:
  /// **'Outstanding (high-low)'**
  String get customerMgmtSortOutstandingHighLow;

  /// No description provided for @customerMgmtSortOutstandingLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Outstanding (low-high)'**
  String get customerMgmtSortOutstandingLowHigh;

  /// No description provided for @customerMgmtWithOutstandingLabel.
  ///
  /// In en, this message translates to:
  /// **'With Outstanding'**
  String get customerMgmtWithOutstandingLabel;

  /// No description provided for @customerMgmtSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search customers by name, business, phone, {taxWord}, email…'**
  String customerMgmtSearchHint(String taxWord);

  /// No description provided for @customerMgmtAllTaxStatusesLabel.
  ///
  /// In en, this message translates to:
  /// **'All {taxWord} statuses'**
  String customerMgmtAllTaxStatusesLabel(String taxWord);

  /// No description provided for @customerMgmtTaxRegisteredLowerLabel.
  ///
  /// In en, this message translates to:
  /// **'{taxWord} registered'**
  String customerMgmtTaxRegisteredLowerLabel(String taxWord);

  /// No description provided for @customerMgmtSortWithLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort: {label}'**
  String customerMgmtSortWithLabel(String label);

  /// No description provided for @customerMgmtColumnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Columns'**
  String get customerMgmtColumnsLabel;

  /// No description provided for @customerMgmtTaxVatNoColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'{taxWord} / VAT No'**
  String customerMgmtTaxVatNoColumnLabel(String taxWord);

  /// No description provided for @customerMgmtHideStatCardsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Hide stat cards'**
  String get customerMgmtHideStatCardsTooltip;

  /// No description provided for @customerMgmtShowStatCardsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Show stat cards'**
  String get customerMgmtShowStatCardsTooltip;

  /// No description provided for @customerMgmtTabChipLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String customerMgmtTabChipLabel(String label, int count);

  /// No description provided for @customerMgmtColSlNo.
  ///
  /// In en, this message translates to:
  /// **'SL. NO.'**
  String get customerMgmtColSlNo;

  /// No description provided for @customerMgmtColNameBusiness.
  ///
  /// In en, this message translates to:
  /// **'NAME / BUSINESS'**
  String get customerMgmtColNameBusiness;

  /// No description provided for @customerMgmtColPhone.
  ///
  /// In en, this message translates to:
  /// **'PHONE'**
  String get customerMgmtColPhone;

  /// No description provided for @customerMgmtColEmail.
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get customerMgmtColEmail;

  /// No description provided for @customerMgmtColTaxVatNo.
  ///
  /// In en, this message translates to:
  /// **'{taxWord} / VAT NO'**
  String customerMgmtColTaxVatNo(String taxWord);

  /// No description provided for @customerMgmtColAddress.
  ///
  /// In en, this message translates to:
  /// **'ADDRESS'**
  String get customerMgmtColAddress;

  /// No description provided for @customerMgmtColActions.
  ///
  /// In en, this message translates to:
  /// **'ACTIONS'**
  String get customerMgmtColActions;

  /// No description provided for @customerMgmtViewStatementTooltip.
  ///
  /// In en, this message translates to:
  /// **'View Statement (in Reports)'**
  String get customerMgmtViewStatementTooltip;

  /// No description provided for @customerMgmtShowingRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Showing {from} to {to} of {total} customers'**
  String customerMgmtShowingRangeLabel(int from, int to, int total);

  /// No description provided for @customerMgmtRowsPerPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Rows per page'**
  String get customerMgmtRowsPerPageLabel;

  /// No description provided for @customerMgmtOfTotalPagesLabel.
  ///
  /// In en, this message translates to:
  /// **'of {totalPages}'**
  String customerMgmtOfTotalPagesLabel(int totalPages);

  /// No description provided for @customerMgmtAddAnotherLabel.
  ///
  /// In en, this message translates to:
  /// **'Add another after saving'**
  String get customerMgmtAddAnotherLabel;

  /// No description provided for @customerMgmtSaveCustomerButton.
  ///
  /// In en, this message translates to:
  /// **'Save Customer'**
  String get customerMgmtSaveCustomerButton;

  /// No description provided for @customerMgmtAddFirstCustomerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first customer to get started'**
  String get customerMgmtAddFirstCustomerSubtitle;

  /// No description provided for @customerMgmtTryAdjustingSearchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search'**
  String get customerMgmtTryAdjustingSearchSubtitle;

  /// No description provided for @customerMgmtLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error loading customers: {error}'**
  String customerMgmtLoadErrorMessage(String error);

  /// No description provided for @customerMgmtAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer added successfully!'**
  String get customerMgmtAddedMessage;

  /// No description provided for @customerMgmtSaveErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error saving customer: {error}'**
  String customerMgmtSaveErrorMessage(String error);

  /// No description provided for @customerMgmtImportedMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Imported 1 customer successfully!} other{Imported {count} customers successfully!}}'**
  String customerMgmtImportedMessage(int count);

  /// No description provided for @customerMgmtImportErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Import error: {error}'**
  String customerMgmtImportErrorMessage(String error);

  /// No description provided for @taxWordGst.
  ///
  /// In en, this message translates to:
  /// **'GST'**
  String get taxWordGst;

  /// No description provided for @taxWordTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get taxWordTax;

  /// No description provided for @commonMoreLabel.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get commonMoreLabel;

  /// No description provided for @productMgmtSellingAtLossTitle.
  ///
  /// In en, this message translates to:
  /// **'Selling at a loss'**
  String get productMgmtSellingAtLossTitle;

  /// No description provided for @productMgmtSellingAtLossMessage.
  ///
  /// In en, this message translates to:
  /// **'Purchase price ({purchase}) is higher than sale price ({sale}). Save anyway?'**
  String productMgmtSellingAtLossMessage(String purchase, String sale);

  /// No description provided for @actionSaveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save Anyway'**
  String get actionSaveAnyway;

  /// No description provided for @productMgmtAdvancedInformationLabel.
  ///
  /// In en, this message translates to:
  /// **'Advanced Information'**
  String get productMgmtAdvancedInformationLabel;

  /// No description provided for @productMgmtStorageLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Storage Location'**
  String get productMgmtStorageLocationLabel;

  /// No description provided for @productMgmtContainerNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Container Number'**
  String get productMgmtContainerNumberLabel;

  /// No description provided for @productMgmtBatchNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch Number'**
  String get productMgmtBatchNumberLabel;

  /// No description provided for @productMgmtExpiryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get productMgmtExpiryDateLabel;

  /// No description provided for @productMgmtManufactureDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacture Date'**
  String get productMgmtManufactureDateLabel;

  /// No description provided for @productMgmtManufactureNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer Name'**
  String get productMgmtManufactureNameLabel;

  /// No description provided for @productMgmtSupplierNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier Name'**
  String get productMgmtSupplierNameLabel;

  /// No description provided for @productMgmtSkuCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'SKU Code'**
  String get productMgmtSkuCodeLabel;

  /// No description provided for @productMgmtNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get productMgmtNotesLabel;

  /// No description provided for @fieldEnterValidPriceMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter valid price'**
  String get fieldEnterValidPriceMessage;

  /// No description provided for @fieldEnterValidStockMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter valid stock'**
  String get fieldEnterValidStockMessage;

  /// No description provided for @fieldTaxRangeMessage.
  ///
  /// In en, this message translates to:
  /// **'Tax must be between 0-100'**
  String get fieldTaxRangeMessage;

  /// No description provided for @productMgmtImportProductsCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'Import Products from CSV'**
  String get productMgmtImportProductsCsvTitle;

  /// No description provided for @productMgmtCsvDescName.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get productMgmtCsvDescName;

  /// No description provided for @productMgmtCsvDescPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price (numeric)'**
  String get productMgmtCsvDescPrice;

  /// No description provided for @productMgmtCsvDescHsnCode.
  ///
  /// In en, this message translates to:
  /// **'HSN / SAC code'**
  String get productMgmtCsvDescHsnCode;

  /// No description provided for @productMgmtCsvDescDescription.
  ///
  /// In en, this message translates to:
  /// **'Short description'**
  String get productMgmtCsvDescDescription;

  /// No description provided for @productMgmtCsvDescTaxRate.
  ///
  /// In en, this message translates to:
  /// **'Tax % (0–100), default 0'**
  String get productMgmtCsvDescTaxRate;

  /// No description provided for @productMgmtCsvDescStock.
  ///
  /// In en, this message translates to:
  /// **'Stock quantity, default 0'**
  String get productMgmtCsvDescStock;

  /// No description provided for @productMgmtCsvDescType.
  ///
  /// In en, this message translates to:
  /// **'\"product\" or \"service\", default product'**
  String get productMgmtCsvDescType;

  /// No description provided for @productMgmtCsvDescDefaultDiscount.
  ///
  /// In en, this message translates to:
  /// **'Flat discount amount (currency), default 0'**
  String get productMgmtCsvDescDefaultDiscount;

  /// No description provided for @productMgmtCsvDescPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Cost price (numeric), default 0'**
  String get productMgmtCsvDescPurchasePrice;

  /// No description provided for @productMgmtCsvDescAliasName.
  ///
  /// In en, this message translates to:
  /// **'Local-language display name for PDFs'**
  String get productMgmtCsvDescAliasName;

  /// No description provided for @productMgmtCsvDescUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit of measure (e.g. kg, bag, pcs), default pcs'**
  String get productMgmtCsvDescUnit;

  /// No description provided for @productMgmtCsvDescUnlimitedStock.
  ///
  /// In en, this message translates to:
  /// **'1/true for unlimited stock, default 0'**
  String get productMgmtCsvDescUnlimitedStock;

  /// No description provided for @productMgmtCsvDescPriceIncludesTax.
  ///
  /// In en, this message translates to:
  /// **'1/true if price already includes tax, default 0'**
  String get productMgmtCsvDescPriceIncludesTax;

  /// No description provided for @productMgmtCsvDescLowStockLimit.
  ///
  /// In en, this message translates to:
  /// **'Low-stock threshold for this product, blank = default 10'**
  String get productMgmtCsvDescLowStockLimit;

  /// No description provided for @productMgmtCsvDescStorageLocation.
  ///
  /// In en, this message translates to:
  /// **'Warehouse/shelf location'**
  String get productMgmtCsvDescStorageLocation;

  /// No description provided for @productMgmtCsvDescContainerNumber.
  ///
  /// In en, this message translates to:
  /// **'Container/box number'**
  String get productMgmtCsvDescContainerNumber;

  /// No description provided for @productMgmtCsvDescBatchNumber.
  ///
  /// In en, this message translates to:
  /// **'Batch/lot number'**
  String get productMgmtCsvDescBatchNumber;

  /// No description provided for @productMgmtCsvDescExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get productMgmtCsvDescExpiryDate;

  /// No description provided for @productMgmtCsvDescManufactureDate.
  ///
  /// In en, this message translates to:
  /// **'Manufacture date'**
  String get productMgmtCsvDescManufactureDate;

  /// No description provided for @productMgmtCsvDescManufactureName.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer name'**
  String get productMgmtCsvDescManufactureName;

  /// No description provided for @productMgmtCsvDescSupplierName.
  ///
  /// In en, this message translates to:
  /// **'Supplier name'**
  String get productMgmtCsvDescSupplierName;

  /// No description provided for @productMgmtCsvDescSkuCode.
  ///
  /// In en, this message translates to:
  /// **'SKU code'**
  String get productMgmtCsvDescSkuCode;

  /// No description provided for @productMgmtCsvDescNotes.
  ///
  /// In en, this message translates to:
  /// **'Free-text notes'**
  String get productMgmtCsvDescNotes;

  /// No description provided for @productMgmtCsvDuplicateNote.
  ///
  /// In en, this message translates to:
  /// **'Duplicates are detected by product name (case-insensitive). You will be asked to overwrite or skip each one.'**
  String get productMgmtCsvDuplicateNote;

  /// No description provided for @productMgmtCsvMissingRequiredNote.
  ///
  /// In en, this message translates to:
  /// **'Rows missing name or price are skipped and reported.'**
  String get productMgmtCsvMissingRequiredNote;

  /// No description provided for @productMgmtSelectCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Product CSV'**
  String get productMgmtSelectCsvDialogTitle;

  /// No description provided for @productMgmtCsvMissingPriceColumnMessage.
  ///
  /// In en, this message translates to:
  /// **'CSV missing required column: \"price\"'**
  String get productMgmtCsvMissingPriceColumnMessage;

  /// No description provided for @productMgmtRowInvalidPriceMessage.
  ///
  /// In en, this message translates to:
  /// **'Row {n}: invalid price \"{price}\" — skipped'**
  String productMgmtRowInvalidPriceMessage(int n, String price);

  /// No description provided for @productMgmtImportingTitle.
  ///
  /// In en, this message translates to:
  /// **'Importing Products'**
  String get productMgmtImportingTitle;

  /// No description provided for @productMgmtDuplicatesMatchedByNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Duplicates (matched by name):'**
  String get productMgmtDuplicatesMatchedByNameLabel;

  /// No description provided for @productMgmtWillImportMessage.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{Will import 1 product.} other{Will import {total} products.}}'**
  String productMgmtWillImportMessage(int total);

  /// No description provided for @productMgmtNoProductsToDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'No products to delete.'**
  String get productMgmtNoProductsToDeleteMessage;

  /// No description provided for @productMgmtDeleteAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All Products'**
  String get productMgmtDeleteAllTitle;

  /// No description provided for @productMgmtDeleteAllBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This will permanently delete all 1 product. Existing invoices are not affected. This cannot be undone.} other{This will permanently delete all {count} products. Existing invoices are not affected. This cannot be undone.}}'**
  String productMgmtDeleteAllBody(int count);

  /// No description provided for @productMgmtAllDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'All products deleted.'**
  String get productMgmtAllDeletedMessage;

  /// No description provided for @productMgmtDeleteAllErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error deleting products: {error}'**
  String productMgmtDeleteAllErrorMessage(String error);

  /// No description provided for @productMgmtSaveProductsCsvDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Products CSV'**
  String get productMgmtSaveProductsCsvDialogTitle;

  /// No description provided for @productMgmtExportToPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Export to PDF'**
  String get productMgmtExportToPdfTitle;

  /// No description provided for @productMgmtExportPdfChoiceMessage.
  ///
  /// In en, this message translates to:
  /// **'Export the current page ({pageSize} products) or all {allCount} products?'**
  String productMgmtExportPdfChoiceMessage(int pageSize, int allCount);

  /// No description provided for @productMgmtCurrentPageLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Page'**
  String get productMgmtCurrentPageLabel;

  /// No description provided for @productMgmtAllProductsLabel.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get productMgmtAllProductsLabel;

  /// No description provided for @productMgmtSaveProductsPdfDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Save Products PDF'**
  String get productMgmtSaveProductsPdfDialogTitle;

  /// No description provided for @productMgmtTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Management'**
  String get productMgmtTitle;

  /// No description provided for @productMgmtSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your products and services'**
  String get productMgmtSubtitle;

  /// No description provided for @productMgmtNewProductButton.
  ///
  /// In en, this message translates to:
  /// **'New Product'**
  String get productMgmtNewProductButton;

  /// No description provided for @productMgmtSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, quick code, alias, HSN/SAC…'**
  String get productMgmtSearchHint;

  /// No description provided for @productMgmtFilterByStockStatusTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter by stock status'**
  String get productMgmtFilterByStockStatusTooltip;

  /// No description provided for @productMgmtAllStockLevelsLabel.
  ///
  /// In en, this message translates to:
  /// **'All stock levels'**
  String get productMgmtAllStockLevelsLabel;

  /// No description provided for @productMgmtLowStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get productMgmtLowStockLabel;

  /// No description provided for @productMgmtLowStockTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get productMgmtLowStockTabLabel;

  /// No description provided for @productMgmtOutOfStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get productMgmtOutOfStockLabel;

  /// No description provided for @productMgmtOutOfStockTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock'**
  String get productMgmtOutOfStockTabLabel;

  /// No description provided for @productMgmtExpiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get productMgmtExpiredLabel;

  /// No description provided for @productMgmtSortPriceLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Price Low-High'**
  String get productMgmtSortPriceLowHigh;

  /// No description provided for @productMgmtSortPriceHighLow.
  ///
  /// In en, this message translates to:
  /// **'Price High-Low'**
  String get productMgmtSortPriceHighLow;

  /// No description provided for @productMgmtSortStockLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Stock Low-High'**
  String get productMgmtSortStockLowHigh;

  /// No description provided for @productMgmtSortStockHighLow.
  ///
  /// In en, this message translates to:
  /// **'Stock High-Low'**
  String get productMgmtSortStockHighLow;

  /// No description provided for @productMgmtServicesTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Services'**
  String get productMgmtServicesTabLabel;

  /// No description provided for @productMgmtColSlNo.
  ///
  /// In en, this message translates to:
  /// **'SL. NO.'**
  String get productMgmtColSlNo;

  /// No description provided for @productMgmtColNameAlias.
  ///
  /// In en, this message translates to:
  /// **'NAME / ALIAS'**
  String get productMgmtColNameAlias;

  /// No description provided for @productMgmtColHsnSac.
  ///
  /// In en, this message translates to:
  /// **'HSN / SAC'**
  String get productMgmtColHsnSac;

  /// No description provided for @productMgmtColPrice.
  ///
  /// In en, this message translates to:
  /// **'PRICE'**
  String get productMgmtColPrice;

  /// No description provided for @productMgmtColPurchase.
  ///
  /// In en, this message translates to:
  /// **'PURCHASE'**
  String get productMgmtColPurchase;

  /// No description provided for @productMgmtColStock.
  ///
  /// In en, this message translates to:
  /// **'STOCK'**
  String get productMgmtColStock;

  /// No description provided for @productMgmtColTaxPercent.
  ///
  /// In en, this message translates to:
  /// **'TAX %'**
  String get productMgmtColTaxPercent;

  /// No description provided for @productMgmtColExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'EXPIRY DATE'**
  String get productMgmtColExpiryDate;

  /// No description provided for @productMgmtCustomizeColumnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Customize Product Columns'**
  String get productMgmtCustomizeColumnsLabel;

  /// No description provided for @productMgmtShowColumnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Columns'**
  String get productMgmtShowColumnsLabel;

  /// No description provided for @productMgmtShowColumnsMaxHint.
  ///
  /// In en, this message translates to:
  /// **'Show up to {max} columns'**
  String productMgmtShowColumnsMaxHint(int max);

  /// No description provided for @productMgmtShowingRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Showing {from} to {to} of {total} products'**
  String productMgmtShowingRangeLabel(int from, int to, int total);

  /// No description provided for @productMgmtAddFirstProductSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your first product to get started'**
  String get productMgmtAddFirstProductSubtitle;

  /// No description provided for @productMgmtColumnsBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'New: Customize product fields'**
  String get productMgmtColumnsBannerTitle;

  /// No description provided for @productMgmtColumnsBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which fields show for a simpler catalog. Settings > Customize Product Details.'**
  String get productMgmtColumnsBannerSubtitle;

  /// No description provided for @productMgmtConfigureAction.
  ///
  /// In en, this message translates to:
  /// **'Configure'**
  String get productMgmtConfigureAction;

  /// No description provided for @productMgmtAddNewItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New {type}'**
  String productMgmtAddNewItemTitle(String type);

  /// No description provided for @productMgmtEnterProductDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter product details'**
  String get productMgmtEnterProductDetailsSubtitle;

  /// No description provided for @productMgmtSaveProductButton.
  ///
  /// In en, this message translates to:
  /// **'Save Product'**
  String get productMgmtSaveProductButton;

  /// No description provided for @productMgmtAliasNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Alias Name (for invoice PDF)'**
  String get productMgmtAliasNameLabel;

  /// No description provided for @productMgmtAliasHelperText.
  ///
  /// In en, this message translates to:
  /// **'Optional local-language display name used only on PDF invoices.'**
  String get productMgmtAliasHelperText;

  /// No description provided for @productMgmtDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get productMgmtDescriptionLabel;

  /// No description provided for @productMgmtHsnSacLabel.
  ///
  /// In en, this message translates to:
  /// **'HSN/SAC'**
  String get productMgmtHsnSacLabel;

  /// No description provided for @productMgmtSalePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Sale Price'**
  String get productMgmtSalePriceLabel;

  /// No description provided for @productMgmtPurchasePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Price'**
  String get productMgmtPurchasePriceLabel;

  /// No description provided for @productMgmtDefaultDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Discount'**
  String get productMgmtDefaultDiscountLabel;

  /// No description provided for @productMgmtTaxPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax (%)'**
  String get productMgmtTaxPercentLabel;

  /// No description provided for @productMgmtPerItemTaxModeOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Per-item tax mode only'**
  String get productMgmtPerItemTaxModeOnlyLabel;

  /// No description provided for @productMgmtSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get productMgmtSectionGeneral;

  /// No description provided for @productMgmtSectionPricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get productMgmtSectionPricing;

  /// No description provided for @productMgmtSectionInventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get productMgmtSectionInventory;

  /// No description provided for @productMgmtUnlimitedStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Unlimited stock'**
  String get productMgmtUnlimitedStockLabel;

  /// No description provided for @productMgmtTrackInfiniteStockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track infinite stock for this product'**
  String get productMgmtTrackInfiniteStockSubtitle;

  /// No description provided for @productMgmtLowStockLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Low-stock limit'**
  String get productMgmtLowStockLimitLabel;

  /// No description provided for @productMgmtLowStockLimitHelper.
  ///
  /// In en, this message translates to:
  /// **'Shown in Low Stock when stock is at or below this number. Leave blank for the default (10).'**
  String get productMgmtLowStockLimitHelper;

  /// No description provided for @productMgmtTipEnableCustomFieldsMessage.
  ///
  /// In en, this message translates to:
  /// **'Tip: Enable custom fields from Columns to add more details.'**
  String get productMgmtTipEnableCustomFieldsMessage;

  /// No description provided for @productMgmtEditProductTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get productMgmtEditProductTitle;

  /// No description provided for @productMgmtViewProductTitle.
  ///
  /// In en, this message translates to:
  /// **'View Product'**
  String get productMgmtViewProductTitle;

  /// No description provided for @productMgmtUpdateProductDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update product details'**
  String get productMgmtUpdateProductDetailsSubtitle;

  /// No description provided for @productMgmtProductDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get productMgmtProductDetailsSubtitle;

  /// No description provided for @productMgmtUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Product/Service updated successfully!'**
  String get productMgmtUpdatedMessage;

  /// No description provided for @productMgmtDeleteProductButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Product'**
  String get productMgmtDeleteProductButton;

  /// No description provided for @productMgmtSaveChangesButton.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get productMgmtSaveChangesButton;

  /// No description provided for @fieldUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get fieldUnitLabel;

  /// No description provided for @productMgmtAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'Product added successfully!'**
  String get productMgmtAddedMessage;

  /// No description provided for @productMgmtAddErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error adding product: {error}'**
  String productMgmtAddErrorMessage(String error);

  /// No description provided for @productMgmtLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error loading products: {error}'**
  String productMgmtLoadErrorMessage(String error);

  /// No description provided for @productMgmtDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Product deleted successfully!'**
  String get productMgmtDeletedMessage;

  /// No description provided for @productMgmtImportedMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Imported 1 product successfully!} other{Imported {count} products successfully!}}'**
  String productMgmtImportedMessage(int count);

  /// No description provided for @productMgmtTotalItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Total items'**
  String get productMgmtTotalItemsSubtitle;

  /// No description provided for @productMgmtTangibleProductsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tangible products'**
  String get productMgmtTangibleProductsSubtitle;

  /// No description provided for @productMgmtNonTangibleServicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Non-tangible services'**
  String get productMgmtNonTangibleServicesSubtitle;

  /// No description provided for @productMgmtNeedAttentionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Need attention'**
  String get productMgmtNeedAttentionSubtitle;

  /// No description provided for @productMgmtProductNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productMgmtProductNameLabel;

  /// No description provided for @productMgmtPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get productMgmtPriceLabel;

  /// No description provided for @actionClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get actionClear;

  /// No description provided for @reportsAboutConversionRateTitle.
  ///
  /// In en, this message translates to:
  /// **'About Conversion Rate'**
  String get reportsAboutConversionRateTitle;

  /// No description provided for @reportsAgedReceivablesTitle.
  ///
  /// In en, this message translates to:
  /// **'Aged Receivables ({count})'**
  String reportsAgedReceivablesTitle(int count);

  /// No description provided for @reportsAllCurrenciesLabel.
  ///
  /// In en, this message translates to:
  /// **'All currencies'**
  String get reportsAllCurrenciesLabel;

  /// No description provided for @reportsArAgingSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'A/R Aging Summary'**
  String get reportsArAgingSummaryTitle;

  /// No description provided for @reportsAvgInvoiceValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Avg Invoice Value'**
  String get reportsAvgInvoiceValueLabel;

  /// No description provided for @reportsBalanceColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get reportsBalanceColumnLabel;

  /// No description provided for @reportsBilledLabel.
  ///
  /// In en, this message translates to:
  /// **'Billed'**
  String get reportsBilledLabel;

  /// No description provided for @reportsBucket0to30Label.
  ///
  /// In en, this message translates to:
  /// **'0–30 days'**
  String get reportsBucket0to30Label;

  /// No description provided for @reportsBucket31to60Label.
  ///
  /// In en, this message translates to:
  /// **'31–60 days'**
  String get reportsBucket31to60Label;

  /// No description provided for @reportsBucket61to90Label.
  ///
  /// In en, this message translates to:
  /// **'61–90 days'**
  String get reportsBucket61to90Label;

  /// No description provided for @reportsBucket90PlusLabel.
  ///
  /// In en, this message translates to:
  /// **'90+ days'**
  String get reportsBucket90PlusLabel;

  /// No description provided for @reportsBucketLabel.
  ///
  /// In en, this message translates to:
  /// **'Bucket'**
  String get reportsBucketLabel;

  /// No description provided for @reportsClosingLabel.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get reportsClosingLabel;

  /// No description provided for @reportsCogsColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'COGS'**
  String get reportsCogsColumnLabel;

  /// No description provided for @reportsConversionRateExplanationBody.
  ///
  /// In en, this message translates to:
  /// **'Conversion rate = Invoices created ÷ Quotations issued × 100.\nA rate above 100% means more invoices were raised than quotations in the selected period (common when invoices are created directly without a prior quotation).\n\nNote: this is a period-level ratio, not individual quote-to-invoice tracking.'**
  String get reportsConversionRateExplanationBody;

  /// No description provided for @reportsConversionRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Conversion Rate'**
  String get reportsConversionRateLabel;

  /// No description provided for @reportsCreditColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get reportsCreditColumnLabel;

  /// No description provided for @reportsCurrencySectionLabel.
  ///
  /// In en, this message translates to:
  /// **'CURRENCY'**
  String get reportsCurrencySectionLabel;

  /// No description provided for @reportsCurrentBucketLabel.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get reportsCurrentBucketLabel;

  /// No description provided for @reportsCurrentSelectedCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Current selected currency ({currency})'**
  String reportsCurrentSelectedCurrencyLabel(String currency);

  /// No description provided for @reportsCustomRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom Range'**
  String get reportsCustomRangeLabel;

  /// No description provided for @reportsDailySalesProfitTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily Sales & Profit'**
  String get reportsDailySalesProfitTitle;

  /// No description provided for @reportsDaysCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{d} days'**
  String reportsDaysCountLabel(int d);

  /// No description provided for @reportsDaysOverdueLabel.
  ///
  /// In en, this message translates to:
  /// **'Days Overdue'**
  String get reportsDaysOverdueLabel;

  /// No description provided for @reportsDebitColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get reportsDebitColumnLabel;

  /// No description provided for @reportsDiscountGivenColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount Given'**
  String get reportsDiscountGivenColumnLabel;

  /// No description provided for @reportsExportCsvLabel.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get reportsExportCsvLabel;

  /// No description provided for @reportsFilteredToDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Filtered to {date}'**
  String reportsFilteredToDateLabel(String date);

  /// No description provided for @reportsInvoiceCountInPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invoice in period · {scope}} other{{count} invoices in period · {scope}}}'**
  String reportsInvoiceCountInPeriodLabel(int count, String scope);

  /// No description provided for @reportsInvoiceIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice ID'**
  String get reportsInvoiceIdLabel;

  /// No description provided for @reportsInvoicedLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoiced'**
  String get reportsInvoicedLabel;

  /// No description provided for @reportsInvoicesColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get reportsInvoicesColumnLabel;

  /// No description provided for @reportsInvoicesInPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoices in Period'**
  String get reportsInvoicesInPeriodLabel;

  /// No description provided for @reportsLabelWithCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String reportsLabelWithCountLabel(String label, int count);

  /// No description provided for @reportsMarginColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Margin'**
  String get reportsMarginColumnLabel;

  /// No description provided for @reportsMaxRangeOneYearMessage.
  ///
  /// In en, this message translates to:
  /// **'Maximum range is 1 year. End date clamped.'**
  String get reportsMaxRangeOneYearMessage;

  /// No description provided for @reportsMaxRangeThirtyOneDaysMessage.
  ///
  /// In en, this message translates to:
  /// **'Maximum range is 31 days. End date clamped.'**
  String get reportsMaxRangeThirtyOneDaysMessage;

  /// No description provided for @reportsMissingCostBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item sold in this period has no purchase price set — profit/margin is understated for that item until a purchase price is added to the product.} other{{count} items sold in this period have no purchase price set — profit/margin is understated for those items until a purchase price is added to the product.}}'**
  String reportsMissingCostBannerMessage(int count);

  /// No description provided for @reportsMonthYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Month & Year'**
  String get reportsMonthYearLabel;

  /// No description provided for @reportsMonthlyRevenueTrendTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Revenue Trend'**
  String get reportsMonthlyRevenueTrendTitle;

  /// No description provided for @reportsMonthlyBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Breakdown'**
  String get reportsMonthlyBreakdownTitle;

  /// No description provided for @reportsMonthColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get reportsMonthColumnLabel;

  /// No description provided for @reportsTotalRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get reportsTotalRowLabel;

  /// No description provided for @reportsNavDailyReportLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Report'**
  String get reportsNavDailyReportLabel;

  /// No description provided for @reportsNavInventoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get reportsNavInventoryLabel;

  /// No description provided for @reportsNavInvoiceStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Status'**
  String get reportsNavInvoiceStatusLabel;

  /// No description provided for @reportsNavReceivablesLabel.
  ///
  /// In en, this message translates to:
  /// **'Receivables'**
  String get reportsNavReceivablesLabel;

  /// No description provided for @reportsNavRevenueLabel.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get reportsNavRevenueLabel;

  /// No description provided for @reportsNavTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get reportsNavTaxLabel;

  /// No description provided for @reportsInventoryBlockedValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Inventory Value Blocked'**
  String get reportsInventoryBlockedValueLabel;

  /// No description provided for @reportsInventoryPotentialSaleValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Potential Sale Value'**
  String get reportsInventoryPotentialSaleValueLabel;

  /// No description provided for @reportsInventoryLockedProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit Locked in Stock'**
  String get reportsInventoryLockedProfitLabel;

  /// No description provided for @reportsInventoryTotalUnitsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Units'**
  String get reportsInventoryTotalUnitsLabel;

  /// No description provided for @reportsInventoryProductCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Products Tracked'**
  String get reportsInventoryProductCountLabel;

  /// No description provided for @reportsInventoryBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Product Breakdown'**
  String get reportsInventoryBreakdownTitle;

  /// No description provided for @reportsNoInventoryDataMessage.
  ///
  /// In en, this message translates to:
  /// **'No inventory data'**
  String get reportsNoInventoryDataMessage;

  /// No description provided for @reportsInventoryProductColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get reportsInventoryProductColumnLabel;

  /// No description provided for @reportsInventoryStockColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get reportsInventoryStockColumnLabel;

  /// No description provided for @reportsInventoryPurchasePriceColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Price'**
  String get reportsInventoryPurchasePriceColumnLabel;

  /// No description provided for @reportsInventoryStockValueColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock Value'**
  String get reportsInventoryStockValueColumnLabel;

  /// No description provided for @reportsInventorySaleValueColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Sale Value'**
  String get reportsInventorySaleValueColumnLabel;

  /// No description provided for @reportsInventoryExcludedBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item is excluded from inventory value — it\'s a service or has unlimited stock tracking on.} other{{count} items are excluded from inventory value — they\'re services or have unlimited stock tracking on.}}'**
  String reportsInventoryExcludedBannerMessage(int count);

  /// No description provided for @reportsNoCustomerDataMessage.
  ///
  /// In en, this message translates to:
  /// **'No customer data in this period'**
  String get reportsNoCustomerDataMessage;

  /// No description provided for @reportsNoCustomersMatchSearchMessage.
  ///
  /// In en, this message translates to:
  /// **'No customers match this search'**
  String get reportsNoCustomersMatchSearchMessage;

  /// No description provided for @reportsNoCustomersWithInvoicesMessage.
  ///
  /// In en, this message translates to:
  /// **'No customers with invoices'**
  String get reportsNoCustomersWithInvoicesMessage;

  /// No description provided for @reportsNoDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'No Due Date'**
  String get reportsNoDueDateLabel;

  /// No description provided for @reportsNoInvoiceDataMessage.
  ///
  /// In en, this message translates to:
  /// **'No invoice data in this period'**
  String get reportsNoInvoiceDataMessage;

  /// No description provided for @reportsNoInvoicesInPeriodMessage.
  ///
  /// In en, this message translates to:
  /// **'No invoices in this period'**
  String get reportsNoInvoicesInPeriodMessage;

  /// No description provided for @reportsNoInvoicesMatchFilterMessage.
  ///
  /// In en, this message translates to:
  /// **'No invoices match this filter'**
  String get reportsNoInvoicesMatchFilterMessage;

  /// No description provided for @reportsNoOutstandingInvoicesMessage.
  ///
  /// In en, this message translates to:
  /// **'No outstanding invoices'**
  String get reportsNoOutstandingInvoicesMessage;

  /// No description provided for @reportsNoProductDataMessage.
  ///
  /// In en, this message translates to:
  /// **'No product data in this period'**
  String get reportsNoProductDataMessage;

  /// No description provided for @reportsNoSalesInPeriodMessage.
  ///
  /// In en, this message translates to:
  /// **'No sales in this period'**
  String get reportsNoSalesInPeriodMessage;

  /// No description provided for @reportsNoStatementActivityMessage.
  ///
  /// In en, this message translates to:
  /// **'No statement activity for this customer'**
  String get reportsNoStatementActivityMessage;

  /// No description provided for @reportsNoTaxableItemsMessage.
  ///
  /// In en, this message translates to:
  /// **'No taxable items in this period'**
  String get reportsNoTaxableItemsMessage;

  /// No description provided for @reportsNoTransactionsMessage.
  ///
  /// In en, this message translates to:
  /// **'No transactions in this period'**
  String get reportsNoTransactionsMessage;

  /// No description provided for @reportsOpeningLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening'**
  String get reportsOpeningLabel;

  /// No description provided for @reportsOverviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get reportsOverviewLabel;

  /// No description provided for @reportsPaymentStatusBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Status Breakdown'**
  String get reportsPaymentStatusBreakdownTitle;

  /// No description provided for @reportsPeriodSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'PERIOD'**
  String get reportsPeriodSectionLabel;

  /// No description provided for @reportsPresetLast30DaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get reportsPresetLast30DaysLabel;

  /// No description provided for @reportsPresetLast3MonthsLabel.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months'**
  String get reportsPresetLast3MonthsLabel;

  /// No description provided for @reportsPresetLast6MonthsLabel.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get reportsPresetLast6MonthsLabel;

  /// No description provided for @reportsPresetLastFYLabel.
  ///
  /// In en, this message translates to:
  /// **'Last FY'**
  String get reportsPresetLastFYLabel;

  /// No description provided for @reportsPresetThisFYLabel.
  ///
  /// In en, this message translates to:
  /// **'This FY'**
  String get reportsPresetThisFYLabel;

  /// No description provided for @reportsPresetThisYearLabel.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get reportsPresetThisYearLabel;

  /// No description provided for @reportsProductServiceColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Product / Service'**
  String get reportsProductServiceColumnLabel;

  /// No description provided for @reportsProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit'**
  String get reportsProfitLabel;

  /// No description provided for @reportsQuotationsIssuedLabel.
  ///
  /// In en, this message translates to:
  /// **'Quotations Issued'**
  String get reportsQuotationsIssuedLabel;

  /// No description provided for @reportsRankByProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Rank: Profit'**
  String get reportsRankByProfitLabel;

  /// No description provided for @reportsRankByRevenueLabel.
  ///
  /// In en, this message translates to:
  /// **'Rank: Revenue'**
  String get reportsRankByRevenueLabel;

  /// No description provided for @reportsReferenceColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get reportsReferenceColumnLabel;

  /// No description provided for @reportsSalesColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get reportsSalesColumnLabel;

  /// No description provided for @reportsSaveCsvReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Save CSV Report'**
  String get reportsSaveCsvReportTitle;

  /// No description provided for @reportsSavePdfReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Save PDF Report'**
  String get reportsSavePdfReportTitle;

  /// No description provided for @reportsSavedAtMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved: {path}'**
  String reportsSavedAtMessage(String path);

  /// No description provided for @reportsSelectCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Select customer'**
  String get reportsSelectCustomerTitle;

  /// No description provided for @reportsSelectDailyRangeMaxDaysHelpText.
  ///
  /// In en, this message translates to:
  /// **'Select date or date range (max 31 days)'**
  String get reportsSelectDailyRangeMaxDaysHelpText;

  /// No description provided for @reportsSelectDateRangeMaxYearHelpText.
  ///
  /// In en, this message translates to:
  /// **'Select date range (max 1 year)'**
  String get reportsSelectDateRangeMaxYearHelpText;

  /// No description provided for @reportsShareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get reportsShareLabel;

  /// No description provided for @reportsShowingInvoicesDatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Showing invoices dated {range}'**
  String reportsShowingInvoicesDatedLabel(String range);

  /// No description provided for @reportsShowingRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} of {total}'**
  String reportsShowingRangeLabel(int start, int end, int total);

  /// No description provided for @reportsSlColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'SL'**
  String get reportsSlColumnLabel;

  /// No description provided for @reportsStatementsLabel.
  ///
  /// In en, this message translates to:
  /// **'Statements'**
  String get reportsStatementsLabel;

  /// No description provided for @reportsTaxCollectedByRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Tax by Rate'**
  String get reportsTaxCollectedByRateTitle;

  /// No description provided for @reportsTaxCollectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get reportsTaxCollectedLabel;

  /// No description provided for @reportsTaxableAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Taxable Amount'**
  String get reportsTaxableAmountLabel;

  /// No description provided for @reportsGrossAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Gross'**
  String get reportsGrossAmountLabel;

  /// No description provided for @reportsTaxAccrualNote.
  ///
  /// In en, this message translates to:
  /// **'Tax charged on invoices dated in this period — accrual basis, before payment.'**
  String get reportsTaxAccrualNote;

  /// No description provided for @reportsTaxRateBucketsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Rate Buckets'**
  String get reportsTaxRateBucketsLabel;

  /// No description provided for @reportsTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get reportsTodayLabel;

  /// No description provided for @reportsTopCustomersByRevenueTitle.
  ///
  /// In en, this message translates to:
  /// **'Top {count} Customers by Revenue'**
  String reportsTopCustomersByRevenueTitle(int count);

  /// No description provided for @reportsTopProductsByMetricTitle.
  ///
  /// In en, this message translates to:
  /// **'Top {count} Products / Services by {metric}'**
  String reportsTopProductsByMetricTitle(int count, String metric);

  /// No description provided for @reportsTotalBilledLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Billed'**
  String get reportsTotalBilledLabel;

  /// No description provided for @reportsTotalCollectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Collected'**
  String get reportsTotalCollectedLabel;

  /// No description provided for @reportsTotalInvoicesCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 total invoice} other{{count} total invoices}}'**
  String reportsTotalInvoicesCountLabel(int count);

  /// No description provided for @reportsTotalInvoicesLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Invoices'**
  String get reportsTotalInvoicesLabel;

  /// No description provided for @reportsRealizedProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Realized Profit'**
  String get reportsRealizedProfitLabel;

  /// No description provided for @reportsTotalProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Profit'**
  String get reportsTotalProfitLabel;

  /// No description provided for @reportsTotalTaxCollectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Tax Charged'**
  String get reportsTotalTaxCollectedLabel;

  /// No description provided for @reportsTypeColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get reportsTypeColumnLabel;

  /// No description provided for @reportsUnitsSoldColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Units Sold'**
  String get reportsUnitsSoldColumnLabel;

  /// No description provided for @userMgmtLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error loading users: {error}'**
  String userMgmtLoadErrorMessage(String error);

  /// No description provided for @userMgmtAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'User added successfully'**
  String get userMgmtAddedMessage;

  /// No description provided for @userMgmtUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'User updated successfully'**
  String get userMgmtUpdatedMessage;

  /// No description provided for @userMgmtSaveErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error saving user: {error}'**
  String userMgmtSaveErrorMessage(String error);

  /// No description provided for @userMgmtChangePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get userMgmtChangePasswordTitle;

  /// No description provided for @userMgmtUserColonLabel.
  ///
  /// In en, this message translates to:
  /// **'User: {username}'**
  String userMgmtUserColonLabel(String username);

  /// No description provided for @userMgmtCurrentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get userMgmtCurrentPasswordLabel;

  /// No description provided for @userMgmtCurrentPasswordRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Current password is required'**
  String get userMgmtCurrentPasswordRequiredMessage;

  /// No description provided for @userMgmtNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get userMgmtNewPasswordLabel;

  /// No description provided for @userMgmtNewPasswordRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'New password is required'**
  String get userMgmtNewPasswordRequiredMessage;

  /// No description provided for @userMgmtPasswordMinLengthMessage.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get userMgmtPasswordMinLengthMessage;

  /// No description provided for @userMgmtConfirmNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get userMgmtConfirmNewPasswordLabel;

  /// No description provided for @userMgmtConfirmPasswordRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get userMgmtConfirmPasswordRequiredMessage;

  /// No description provided for @userMgmtPasswordsDoNotMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get userMgmtPasswordsDoNotMatchMessage;

  /// No description provided for @userMgmtPasswordChangedMessage.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get userMgmtPasswordChangedMessage;

  /// No description provided for @userMgmtCurrentPasswordIncorrectMessage.
  ///
  /// In en, this message translates to:
  /// **'Current password is incorrect'**
  String get userMgmtCurrentPasswordIncorrectMessage;

  /// No description provided for @userMgmtDeleteUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete User'**
  String get userMgmtDeleteUserTitle;

  /// No description provided for @userMgmtDeleteUserConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete user:'**
  String get userMgmtDeleteUserConfirmLabel;

  /// No description provided for @userMgmtActionCannotBeUndoneMessage.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get userMgmtActionCannotBeUndoneMessage;

  /// No description provided for @userMgmtDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'User deleted successfully'**
  String get userMgmtDeletedMessage;

  /// No description provided for @userMgmtCantDeleteOwnAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'You can\'t delete your own account'**
  String get userMgmtCantDeleteOwnAccountMessage;

  /// No description provided for @userMgmtCantDemoteLastAdminMessage.
  ///
  /// In en, this message translates to:
  /// **'You can\'t change the role of the only admin'**
  String get userMgmtCantDemoteLastAdminMessage;

  /// No description provided for @userMgmtCantChangeOwnRoleMessage.
  ///
  /// In en, this message translates to:
  /// **'You can\'t change your own role'**
  String get userMgmtCantChangeOwnRoleMessage;

  /// No description provided for @userMgmtUsernameTakenMessage.
  ///
  /// In en, this message translates to:
  /// **'That username is already taken'**
  String get userMgmtUsernameTakenMessage;

  /// No description provided for @userMgmtDeleteSelectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete selected users?'**
  String get userMgmtDeleteSelectedTitle;

  /// No description provided for @userMgmtBulkDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This will permanently delete 1 user. This action cannot be undone.} other{This will permanently delete {count} users. This action cannot be undone.}}'**
  String userMgmtBulkDeleteBody(int count);

  /// No description provided for @userMgmtOwnAccountSkippedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your own account was in the selection but will be skipped.'**
  String get userMgmtOwnAccountSkippedMessage;

  /// No description provided for @userMgmtBulkDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 user deleted} other{{count} users deleted}}'**
  String userMgmtBulkDeletedMessage(int count);

  /// No description provided for @userMgmtBulkDeleteErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error deleting users: {error}'**
  String userMgmtBulkDeleteErrorMessage(String error);

  /// No description provided for @userMgmtTitle.
  ///
  /// In en, this message translates to:
  /// **'User Management'**
  String get userMgmtTitle;

  /// No description provided for @userMgmtSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage application users and access permissions'**
  String get userMgmtSubtitle;

  /// No description provided for @userMgmtAddUserButton.
  ///
  /// In en, this message translates to:
  /// **'Add User'**
  String get userMgmtAddUserButton;

  /// No description provided for @userMgmtSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search users by name or role…'**
  String get userMgmtSearchHint;

  /// No description provided for @userMgmtFilterByRoleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter by role'**
  String get userMgmtFilterByRoleTooltip;

  /// No description provided for @userMgmtAllRolesLabel.
  ///
  /// In en, this message translates to:
  /// **'All roles'**
  String get userMgmtAllRolesLabel;

  /// No description provided for @userMgmtAllLabel.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get userMgmtAllLabel;

  /// No description provided for @userMgmtRoleColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Role: {role}'**
  String userMgmtRoleColonLabel(String role);

  /// No description provided for @userMgmtColUser.
  ///
  /// In en, this message translates to:
  /// **'USER'**
  String get userMgmtColUser;

  /// No description provided for @userMgmtColRole.
  ///
  /// In en, this message translates to:
  /// **'ROLE'**
  String get userMgmtColRole;

  /// No description provided for @userMgmtYouBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get userMgmtYouBadgeLabel;

  /// No description provided for @userMgmtDeleteSelectedMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete selected'**
  String get userMgmtDeleteSelectedMenuLabel;

  /// No description provided for @userMgmtBulkActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions'**
  String get userMgmtBulkActionsTooltip;

  /// No description provided for @userMgmtBulkActionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Bulk Actions'**
  String get userMgmtBulkActionsLabel;

  /// No description provided for @userMgmtShowingRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Showing {from} to {to} of {total} users'**
  String userMgmtShowingRangeLabel(int from, int to, int total);

  /// No description provided for @userMgmtNoUsersFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get userMgmtNoUsersFoundMessage;

  /// No description provided for @userMgmtAddNewUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New User'**
  String get userMgmtAddNewUserTitle;

  /// No description provided for @userMgmtEditUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit User'**
  String get userMgmtEditUserTitle;

  /// No description provided for @userMgmtUsernameRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Username *'**
  String get userMgmtUsernameRequiredLabel;

  /// No description provided for @userMgmtEnterUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter username'**
  String get userMgmtEnterUsernameHint;

  /// No description provided for @userMgmtUsernameRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Username is required'**
  String get userMgmtUsernameRequiredMessage;

  /// No description provided for @userMgmtUsernameMinLengthMessage.
  ///
  /// In en, this message translates to:
  /// **'Username must be at least 3 characters'**
  String get userMgmtUsernameMinLengthMessage;

  /// No description provided for @userMgmtPasswordRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Password *'**
  String get userMgmtPasswordRequiredLabel;

  /// No description provided for @userMgmtEnterPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get userMgmtEnterPasswordHint;

  /// No description provided for @userMgmtPasswordRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get userMgmtPasswordRequiredMessage;

  /// No description provided for @userMgmtMinimum6CharsMessage.
  ///
  /// In en, this message translates to:
  /// **'Minimum 6 characters'**
  String get userMgmtMinimum6CharsMessage;

  /// No description provided for @userMgmtRoleRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Role *'**
  String get userMgmtRoleRequiredLabel;

  /// No description provided for @userMgmtRoleRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Role is required'**
  String get userMgmtRoleRequiredMessage;

  /// No description provided for @userMgmtSaveUserButton.
  ///
  /// In en, this message translates to:
  /// **'Save User'**
  String get userMgmtSaveUserButton;

  /// No description provided for @userMgmtThisIsYourAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This is your account'**
  String get userMgmtThisIsYourAccountMessage;

  /// No description provided for @invoiceSettingsAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice Settings'**
  String get invoiceSettingsAppBarTitle;

  /// No description provided for @invoiceSettingsSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice settings saved successfully!'**
  String get invoiceSettingsSavedMessage;

  /// No description provided for @invoiceSettingsSectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get invoiceSettingsSectionGeneral;

  /// No description provided for @invoiceSettingsSectionBranding.
  ///
  /// In en, this message translates to:
  /// **'Branding'**
  String get invoiceSettingsSectionBranding;

  /// No description provided for @invoiceSettingsSectionTax.
  ///
  /// In en, this message translates to:
  /// **'Tax & GST'**
  String get invoiceSettingsSectionTax;

  /// No description provided for @invoiceSettingsSectionItems.
  ///
  /// In en, this message translates to:
  /// **'Invoice Items'**
  String get invoiceSettingsSectionItems;

  /// No description provided for @invoiceSettingsSectionSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get invoiceSettingsSectionSuppliers;

  /// No description provided for @settingsEnablePurchaseBillsSuppliersLabel.
  ///
  /// In en, this message translates to:
  /// **'Enable Purchase Bills & Suppliers'**
  String get settingsEnablePurchaseBillsSuppliersLabel;

  /// No description provided for @settingsEnablePurchaseBillsSuppliersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shows Purchase Bills and Suppliers in the dashboard menu'**
  String get settingsEnablePurchaseBillsSuppliersSubtitle;

  /// No description provided for @invoiceSettingsSectionCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer Details'**
  String get invoiceSettingsSectionCustomer;

  /// No description provided for @invoiceSettingsSectionColumns.
  ///
  /// In en, this message translates to:
  /// **'Invoice Columns'**
  String get invoiceSettingsSectionColumns;

  /// No description provided for @invoiceSettingsColumnsSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Choose which columns appear in the invoice PDF items table. Item Name, Price and Total are always shown.'**
  String get invoiceSettingsColumnsSectionHint;

  /// No description provided for @invoiceSettingsShowSlNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Sl No column'**
  String get invoiceSettingsShowSlNoLabel;

  /// No description provided for @invoiceSettingsShowSlNoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the serial-number column on A4/Letter invoices'**
  String get invoiceSettingsShowSlNoSubtitle;

  /// No description provided for @invoiceSettingsColumnHsnLabel.
  ///
  /// In en, this message translates to:
  /// **'HSN/SAC column'**
  String get invoiceSettingsColumnHsnLabel;

  /// No description provided for @invoiceSettingsColumnHsnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the HSN/SAC code column (tied to Show GST Fields)'**
  String get invoiceSettingsColumnHsnSubtitle;

  /// No description provided for @invoiceSettingsColumnTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Show tax column'**
  String get invoiceSettingsColumnTaxLabel;

  /// No description provided for @invoiceSettingsColumnTaxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the tax % and amount for each item, for global and per-item tax'**
  String get invoiceSettingsColumnTaxSubtitle;

  /// No description provided for @invoiceSettingsSplitCgstSgstLabel.
  ///
  /// In en, this message translates to:
  /// **'Split CGST / SGST'**
  String get invoiceSettingsSplitCgstSgstLabel;

  /// No description provided for @invoiceSettingsSplitCgstSgstSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Split the tax into CGST/SGST, or IGST for interstate (India GST)'**
  String get invoiceSettingsSplitCgstSgstSubtitle;

  /// No description provided for @invoiceSettingsColumnRequiredSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Always shown'**
  String get invoiceSettingsColumnRequiredSubtitle;

  /// No description provided for @invoiceSettingsColumnItemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Item Name column'**
  String get invoiceSettingsColumnItemNameLabel;

  /// No description provided for @invoiceSettingsColumnPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price / Rate column'**
  String get invoiceSettingsColumnPriceLabel;

  /// No description provided for @invoiceSettingsColumnTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total column'**
  String get invoiceSettingsColumnTotalLabel;

  /// No description provided for @invoiceSettingsCustomerSectionHint.
  ///
  /// In en, this message translates to:
  /// **'Choose which customer details print on invoice PDFs and thermal receipts. A field only shows when it\'s enabled and the customer has a value for it. Customer name is always shown.'**
  String get invoiceSettingsCustomerSectionHint;

  /// No description provided for @invoiceSettingsShowCustomerBusinessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Business Name'**
  String get invoiceSettingsShowCustomerBusinessNameLabel;

  /// No description provided for @invoiceSettingsShowCustomerBusinessNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the customer\'s business name under their name'**
  String get invoiceSettingsShowCustomerBusinessNameSubtitle;

  /// No description provided for @invoiceSettingsShowCustomerAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Address'**
  String get invoiceSettingsShowCustomerAddressLabel;

  /// No description provided for @invoiceSettingsShowCustomerAddressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the customer\'s address in the Bill To block'**
  String get invoiceSettingsShowCustomerAddressSubtitle;

  /// No description provided for @invoiceSettingsShowCustomerPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Phone'**
  String get invoiceSettingsShowCustomerPhoneLabel;

  /// No description provided for @invoiceSettingsShowCustomerPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the customer\'s phone number'**
  String get invoiceSettingsShowCustomerPhoneSubtitle;

  /// No description provided for @invoiceSettingsShowCustomerEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Email'**
  String get invoiceSettingsShowCustomerEmailLabel;

  /// No description provided for @invoiceSettingsShowCustomerEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the customer\'s email address (not shown on thermal receipts)'**
  String get invoiceSettingsShowCustomerEmailSubtitle;

  /// No description provided for @invoiceSettingsShowCustomerGstinLabel.
  ///
  /// In en, this message translates to:
  /// **'Show GSTIN / Tax ID'**
  String get invoiceSettingsShowCustomerGstinLabel;

  /// No description provided for @invoiceSettingsShowCustomerGstinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the customer\'s GSTIN / tax id (requires GST fields on)'**
  String get invoiceSettingsShowCustomerGstinSubtitle;

  /// No description provided for @invoiceSettingsCustomerFieldsHeader.
  ///
  /// In en, this message translates to:
  /// **'Customer Fields'**
  String get invoiceSettingsCustomerFieldsHeader;

  /// No description provided for @invoiceSettingsCustomerFieldsHint.
  ///
  /// In en, this message translates to:
  /// **'Extra details you can record on customers and invoices. Each one appears on the customer and invoice forms and prints on PDFs only when switched on.'**
  String get invoiceSettingsCustomerFieldsHint;

  /// No description provided for @invoiceSettingsShippingAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Separate Shipping Address'**
  String get invoiceSettingsShippingAddressLabel;

  /// No description provided for @invoiceSettingsShippingAddressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a Ship To name, phone and address. When it\'s the same as billing, only one block prints'**
  String get invoiceSettingsShippingAddressSubtitle;

  /// No description provided for @invoiceSettingsCustomerDobLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get invoiceSettingsCustomerDobLabel;

  /// No description provided for @invoiceSettingsCustomerDobSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record the customer\'s date of birth. When set, age is calculated from it'**
  String get invoiceSettingsCustomerDobSubtitle;

  /// No description provided for @invoiceSettingsCustomerAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get invoiceSettingsCustomerAgeLabel;

  /// No description provided for @invoiceSettingsCustomerAgeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record the customer\'s age. Used only when no date of birth is entered'**
  String get invoiceSettingsCustomerAgeSubtitle;

  /// No description provided for @invoiceSettingsCustomerGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get invoiceSettingsCustomerGenderLabel;

  /// No description provided for @invoiceSettingsCustomerGenderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record the customer\'s gender (Male / Female / Other)'**
  String get invoiceSettingsCustomerGenderSubtitle;

  /// No description provided for @invoiceSettingsCustomerCustomFieldsLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer Custom Fields'**
  String get invoiceSettingsCustomerCustomFieldsLabel;

  /// No description provided for @invoiceSettingsCustomerCustomFieldsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Define your own customer fields (e.g. Patient ID, Blood Group) and fill them in on each customer'**
  String get invoiceSettingsCustomerCustomFieldsSubtitle;

  /// No description provided for @invoiceSettingsCustomerCustomFieldHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Patient ID'**
  String get invoiceSettingsCustomerCustomFieldHint;

  /// No description provided for @invoiceSettingsPrintOnPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Print on PDF'**
  String get invoiceSettingsPrintOnPdfLabel;

  /// No description provided for @invoiceSettingsPrintOnPdfSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show this field on invoice PDFs and thermal receipts'**
  String get invoiceSettingsPrintOnPdfSubtitle;

  /// No description provided for @customFieldPrintedOnPdfTooltip.
  ///
  /// In en, this message translates to:
  /// **'Printed on PDF — click to hide'**
  String get customFieldPrintedOnPdfTooltip;

  /// No description provided for @customFieldNotPrintedOnPdfTooltip.
  ///
  /// In en, this message translates to:
  /// **'Not printed on PDF — click to print'**
  String get customFieldNotPrintedOnPdfTooltip;

  /// No description provided for @customFieldMaxReachedHint.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {max} fields.'**
  String customFieldMaxReachedHint(int max);

  /// No description provided for @customerFieldDobLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get customerFieldDobLabel;

  /// No description provided for @customerFieldClearDobTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear date of birth'**
  String get customerFieldClearDobTooltip;

  /// No description provided for @customerFieldAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get customerFieldAgeLabel;

  /// No description provided for @customerFieldAgeFromDobHelper.
  ///
  /// In en, this message translates to:
  /// **'Calculated from date of birth'**
  String get customerFieldAgeFromDobHelper;

  /// No description provided for @customerFieldAgeInvalidMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter an age between 0 and 150'**
  String get customerFieldAgeInvalidMessage;

  /// No description provided for @customerFieldGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get customerFieldGenderLabel;

  /// No description provided for @customerFieldGenderNotSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get customerFieldGenderNotSpecified;

  /// No description provided for @customerFieldGenderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get customerFieldGenderMale;

  /// No description provided for @customerFieldGenderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get customerFieldGenderFemale;

  /// No description provided for @customerFieldGenderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get customerFieldGenderOther;

  /// No description provided for @customerFieldShippingSameAsBillingLabel.
  ///
  /// In en, this message translates to:
  /// **'Shipping address same as billing'**
  String get customerFieldShippingSameAsBillingLabel;

  /// No description provided for @customerFieldShipToNotPrintedHint.
  ///
  /// In en, this message translates to:
  /// **'Only the Bill To address prints on the PDF while this is ticked.'**
  String get customerFieldShipToNotPrintedHint;

  /// No description provided for @customerFieldShipToHeader.
  ///
  /// In en, this message translates to:
  /// **'Ship To'**
  String get customerFieldShipToHeader;

  /// No description provided for @createInvoiceCustomerDetailsDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Details'**
  String get createInvoiceCustomerDetailsDialogTitle;

  /// No description provided for @customerFieldPersonalDetailsHeader.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get customerFieldPersonalDetailsHeader;

  /// No description provided for @customerFieldAdditionalDetailsHeader.
  ///
  /// In en, this message translates to:
  /// **'Additional Details'**
  String get customerFieldAdditionalDetailsHeader;

  /// No description provided for @customerFieldCopyFromBillingButton.
  ///
  /// In en, this message translates to:
  /// **'Copy from billing'**
  String get customerFieldCopyFromBillingButton;

  /// No description provided for @customerFieldRecipientNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipient Name'**
  String get customerFieldRecipientNameLabel;

  /// No description provided for @customerFieldRecipientPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipient Phone'**
  String get customerFieldRecipientPhoneLabel;

  /// No description provided for @customerFieldShippingAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get customerFieldShippingAddressLabel;

  /// No description provided for @customerFieldShippingAddressRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a shipping address, or tick \"same as billing\"'**
  String get customerFieldShippingAddressRequiredMessage;

  /// No description provided for @customerMgmtCsvDescShippingName.
  ///
  /// In en, this message translates to:
  /// **'Ship To recipient name'**
  String get customerMgmtCsvDescShippingName;

  /// No description provided for @customerMgmtCsvDescShippingPhone.
  ///
  /// In en, this message translates to:
  /// **'Ship To recipient phone'**
  String get customerMgmtCsvDescShippingPhone;

  /// No description provided for @customerMgmtCsvDescShippingAddress.
  ///
  /// In en, this message translates to:
  /// **'Ship To address. Empty = same as billing'**
  String get customerMgmtCsvDescShippingAddress;

  /// No description provided for @customerMgmtCsvDescDob.
  ///
  /// In en, this message translates to:
  /// **'Date of birth, yyyy-MM-dd (e.g. 1990-06-15)'**
  String get customerMgmtCsvDescDob;

  /// No description provided for @customerMgmtCsvDescAge.
  ///
  /// In en, this message translates to:
  /// **'Age in years (used only when dob is empty)'**
  String get customerMgmtCsvDescAge;

  /// No description provided for @customerMgmtCsvDescGender.
  ///
  /// In en, this message translates to:
  /// **'male, female or other'**
  String get customerMgmtCsvDescGender;

  /// No description provided for @customerMgmtCsvDescCustomField.
  ///
  /// In en, this message translates to:
  /// **'One column per customer custom field, header custom:<field label> (e.g. custom:Patient ID)'**
  String get customerMgmtCsvDescCustomField;

  /// No description provided for @invoiceSettingsShowTimeInPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Time on PDF'**
  String get invoiceSettingsShowTimeInPdfLabel;

  /// No description provided for @invoiceSettingsShowTimeInPdfSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Append the invoice creation time next to the date on PDFs and thermal receipts'**
  String get invoiceSettingsShowTimeInPdfSubtitle;

  /// No description provided for @invoiceSettingsTimeFormatLabel.
  ///
  /// In en, this message translates to:
  /// **'Time Format'**
  String get invoiceSettingsTimeFormatLabel;

  /// No description provided for @invoiceSettingsTimeFormat24.
  ///
  /// In en, this message translates to:
  /// **'24-hour (14:30)'**
  String get invoiceSettingsTimeFormat24;

  /// No description provided for @invoiceSettingsTimeFormat12.
  ///
  /// In en, this message translates to:
  /// **'12-hour (2:30 PM)'**
  String get invoiceSettingsTimeFormat12;

  /// No description provided for @invoiceSettingsPrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Prefix'**
  String get invoiceSettingsPrefixLabel;

  /// No description provided for @invoiceSettingsStartingNumberHelper.
  ///
  /// In en, this message translates to:
  /// **'First invoice will start from this number'**
  String get invoiceSettingsStartingNumberHelper;

  /// No description provided for @invoiceSettingsStartingNumberLockedMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice starting number cannot be changed while invoices exist. Please permanently delete all invoices/quotations (including trash) and try again.'**
  String get invoiceSettingsStartingNumberLockedMessage;

  /// No description provided for @invoiceSettingsQuantityColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity Column Label'**
  String get invoiceSettingsQuantityColumnLabel;

  /// No description provided for @invoiceSettingsQuantityColumnHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Words, Hours, Units'**
  String get invoiceSettingsQuantityColumnHint;

  /// No description provided for @invoiceSettingsQuantityColumnHelper.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to use default \"Qty\"'**
  String get invoiceSettingsQuantityColumnHelper;

  /// No description provided for @invoiceSettingsAdditionalInfoLabel.
  ///
  /// In en, this message translates to:
  /// **'Additional Information'**
  String get invoiceSettingsAdditionalInfoLabel;

  /// No description provided for @invoiceSettingsThankYouNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Thank You Note'**
  String get invoiceSettingsThankYouNoteLabel;

  /// No description provided for @invoiceSettingsHideInvoiceNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Hide Invoice Number by Default'**
  String get invoiceSettingsHideInvoiceNumberLabel;

  /// No description provided for @invoiceSettingsHideInvoiceNumberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable \"Hide invoice number in PDF\" by default when creating new invoices.'**
  String get invoiceSettingsHideInvoiceNumberSubtitle;

  /// No description provided for @invoiceSettingsTaxRateHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 18'**
  String get invoiceSettingsTaxRateHint;

  /// No description provided for @invoiceSettingsTaxRateHelper.
  ///
  /// In en, this message translates to:
  /// **'Applied to new invoices'**
  String get invoiceSettingsTaxRateHelper;

  /// No description provided for @invoiceSettingsTaxEnabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Enabled by Default'**
  String get invoiceSettingsTaxEnabledLabel;

  /// No description provided for @invoiceSettingsTaxEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable the Tax toggle by default when creating new invoices.'**
  String get invoiceSettingsTaxEnabledSubtitle;

  /// No description provided for @invoiceSettingsTaxModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Tax Rate Mode'**
  String get invoiceSettingsTaxModeLabel;

  /// No description provided for @invoiceSettingsAppliesNewInvoicesOnly.
  ///
  /// In en, this message translates to:
  /// **'Applies to new invoices only'**
  String get invoiceSettingsAppliesNewInvoicesOnly;

  /// No description provided for @invoiceSettingsTaxModeGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get invoiceSettingsTaxModeGlobal;

  /// No description provided for @invoiceSettingsTaxModePerItem.
  ///
  /// In en, this message translates to:
  /// **'Per Item'**
  String get invoiceSettingsTaxModePerItem;

  /// No description provided for @invoiceSettingsShowGstFieldsLabel.
  ///
  /// In en, this message translates to:
  /// **'Show GST Fields'**
  String get invoiceSettingsShowGstFieldsLabel;

  /// No description provided for @invoiceSettingsShowGstFieldsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Display GSTIN fields (HSN/SAC) on invoices, PDFs, and CSV exports'**
  String get invoiceSettingsShowGstFieldsSubtitle;

  /// No description provided for @invoiceSettingsShowCgstSgstLabel.
  ///
  /// In en, this message translates to:
  /// **'Show CGST/SGST/IGST'**
  String get invoiceSettingsShowCgstSgstLabel;

  /// No description provided for @invoiceSettingsShowCgstSgstSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Split tax into CGST + SGST, or IGST for interstate invoices (India only).'**
  String get invoiceSettingsShowCgstSgstSubtitle;

  /// No description provided for @invoiceSettingsDefaultGstTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Default GST Invoice Title'**
  String get invoiceSettingsDefaultGstTitleLabel;

  /// No description provided for @invoiceSettingsDefaultTaxTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Default TAX Invoice Title'**
  String get invoiceSettingsDefaultTaxTitleLabel;

  /// No description provided for @invoiceSettingsGstTitleHelperGst.
  ///
  /// In en, this message translates to:
  /// **'Preselected on new invoices — e.g. \"Bill of Supply\" for GST Composition Scheme dealers'**
  String get invoiceSettingsGstTitleHelperGst;

  /// No description provided for @invoiceSettingsGstTitleHelperGeneric.
  ///
  /// In en, this message translates to:
  /// **'Preselected on new invoices'**
  String get invoiceSettingsGstTitleHelperGeneric;

  /// No description provided for @invoiceSettingsShowRoundOffLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Round Off'**
  String get invoiceSettingsShowRoundOffLabel;

  /// No description provided for @invoiceSettingsShowRoundOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a Round Off row + Net Amount (rounded to nearest) and amount in words on invoice PDFs.'**
  String get invoiceSettingsShowRoundOffSubtitle;

  /// No description provided for @invoiceSettingsShowAliasNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Alias Name in PDF'**
  String get invoiceSettingsShowAliasNameLabel;

  /// No description provided for @invoiceSettingsShowAliasNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print a product\'s local-language alias (if set) instead of its actual name on PDFs'**
  String get invoiceSettingsShowAliasNameSubtitle;

  /// No description provided for @invoiceSettingsShowDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Product Description'**
  String get invoiceSettingsShowDescriptionLabel;

  /// No description provided for @invoiceSettingsShowDescriptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print each item\'s description as a row under it on A4 PDFs (not on thermal receipts)'**
  String get invoiceSettingsShowDescriptionSubtitle;

  /// No description provided for @invoiceSettingsDescriptionNewLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Description on a New Line'**
  String get invoiceSettingsDescriptionNewLineLabel;

  /// No description provided for @invoiceSettingsDescriptionNewLineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print the description as a full-width row below the item instead of a line under its name'**
  String get invoiceSettingsDescriptionNewLineSubtitle;

  /// No description provided for @invoiceSettingsAllowFractionalQtyLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow Fractional Quantities'**
  String get invoiceSettingsAllowFractionalQtyLabel;

  /// No description provided for @invoiceSettingsAllowFractionalQtySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable decimal quantities (e.g. 1.5 hrs, 0.5 kg)'**
  String get invoiceSettingsAllowFractionalQtySubtitle;

  /// No description provided for @invoiceSettingsShowQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Quantity Field'**
  String get invoiceSettingsShowQuantityLabel;

  /// No description provided for @invoiceSettingsShowQuantitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide quantity for service-based billing; price column becomes \"Rate\"'**
  String get invoiceSettingsShowQuantitySubtitle;

  /// No description provided for @invoiceSettingsShowDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Discount Column'**
  String get invoiceSettingsShowDiscountLabel;

  /// No description provided for @invoiceSettingsShowDiscountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide discount column for clients who don\'t use item-level discounts'**
  String get invoiceSettingsShowDiscountSubtitle;

  /// No description provided for @invoiceSettingsShowTypeTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Product/Service Tag'**
  String get invoiceSettingsShowTypeTagLabel;

  /// No description provided for @invoiceSettingsShowTypeTagSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show or hide the Product/Service label on each invoice item'**
  String get invoiceSettingsShowTypeTagSubtitle;

  /// No description provided for @invoiceSettingsAllowDuplicateItemsLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow Duplicate Invoice Items'**
  String get invoiceSettingsAllowDuplicateItemsLabel;

  /// No description provided for @invoiceSettingsAllowDuplicateItemsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow adding the same product more than once to an invoice'**
  String get invoiceSettingsAllowDuplicateItemsSubtitle;

  /// No description provided for @invoiceSettingsShowPrevBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Previous Balance Due'**
  String get invoiceSettingsShowPrevBalanceLabel;

  /// No description provided for @invoiceSettingsShowPrevBalanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show calculated prior outstanding balance on invoice PDFs'**
  String get invoiceSettingsShowPrevBalanceSubtitle;

  /// No description provided for @invoiceSettingsLogoPositionLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Logo Position'**
  String get invoiceSettingsLogoPositionLabel;

  /// No description provided for @invoiceSettingsLogoSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Logo Size'**
  String get invoiceSettingsLogoSizeLabel;

  /// No description provided for @commonLeftLabel.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get commonLeftLabel;

  /// No description provided for @commonRightLabel.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get commonRightLabel;

  /// No description provided for @invoiceSettingsSignatureImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Signature Image'**
  String get invoiceSettingsSignatureImageLabel;

  /// No description provided for @invoiceSettingsSignatureImageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Printed on invoices as Authorised Signature'**
  String get invoiceSettingsSignatureImageSubtitle;

  /// No description provided for @invoiceSettingsChangeSignatureButton.
  ///
  /// In en, this message translates to:
  /// **'Change Signature'**
  String get invoiceSettingsChangeSignatureButton;

  /// No description provided for @invoiceSettingsUploadSignatureButton.
  ///
  /// In en, this message translates to:
  /// **'Upload Signature'**
  String get invoiceSettingsUploadSignatureButton;

  /// No description provided for @invoiceSettingsSignatureSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Signature Size'**
  String get invoiceSettingsSignatureSizeLabel;

  /// No description provided for @invoiceSettingsSignaturePositionLabel.
  ///
  /// In en, this message translates to:
  /// **'Signature Position'**
  String get invoiceSettingsSignaturePositionLabel;

  /// No description provided for @invoiceSettingsWatermarkImageLabel.
  ///
  /// In en, this message translates to:
  /// **'Watermark Image'**
  String get invoiceSettingsWatermarkImageLabel;

  /// No description provided for @invoiceSettingsWatermarkImageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shown on invoice PDFs (not printed on thermal receipts)'**
  String get invoiceSettingsWatermarkImageSubtitle;

  /// No description provided for @invoiceSettingsChangeWatermarkButton.
  ///
  /// In en, this message translates to:
  /// **'Change Watermark'**
  String get invoiceSettingsChangeWatermarkButton;

  /// No description provided for @invoiceSettingsUploadWatermarkButton.
  ///
  /// In en, this message translates to:
  /// **'Upload Watermark'**
  String get invoiceSettingsUploadWatermarkButton;

  /// No description provided for @invoiceSettingsWatermarkPlacementLabel.
  ///
  /// In en, this message translates to:
  /// **'Watermark placement'**
  String get invoiceSettingsWatermarkPlacementLabel;

  /// No description provided for @invoiceSettingsWatermarkPlacementItemsTable.
  ///
  /// In en, this message translates to:
  /// **'Items table'**
  String get invoiceSettingsWatermarkPlacementItemsTable;

  /// No description provided for @invoiceSettingsWatermarkPlacementFullPage.
  ///
  /// In en, this message translates to:
  /// **'Full page'**
  String get invoiceSettingsWatermarkPlacementFullPage;

  /// No description provided for @invoiceSettingsOpacityLabel.
  ///
  /// In en, this message translates to:
  /// **'Opacity: {value}%'**
  String invoiceSettingsOpacityLabel(int value);

  /// No description provided for @invoiceSettingsPercentValueLabel.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String invoiceSettingsPercentValueLabel(int value);

  /// No description provided for @invoiceSettingsPromoTitle.
  ///
  /// In en, this message translates to:
  /// **'Need more fields on your invoices?'**
  String get invoiceSettingsPromoTitle;

  /// No description provided for @invoiceSettingsPromoBody.
  ///
  /// In en, this message translates to:
  /// **'Add PO number, project code, department, or any custom field.'**
  String get invoiceSettingsPromoBody;

  /// No description provided for @invoiceSettingsPromoButton.
  ///
  /// In en, this message translates to:
  /// **'See Options'**
  String get invoiceSettingsPromoButton;

  /// No description provided for @pdfSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'PDF Settings'**
  String get pdfSettingsTitle;

  /// No description provided for @pdfSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize invoice, quotation and receipt PDF templates'**
  String get pdfSettingsSubtitle;

  /// No description provided for @pdfSettingsResetToDefaultButton.
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get pdfSettingsResetToDefaultButton;

  /// No description provided for @pdfSettingsSaveSettingsButton.
  ///
  /// In en, this message translates to:
  /// **'Save Settings'**
  String get pdfSettingsSaveSettingsButton;

  /// No description provided for @pdfSettingsTemplatesLabel.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get pdfSettingsTemplatesLabel;

  /// No description provided for @pdfSettingsNoTemplatesForPageSizeMessage.
  ///
  /// In en, this message translates to:
  /// **'No templates for {pageSize}'**
  String pdfSettingsNoTemplatesForPageSizeMessage(String pageSize);

  /// No description provided for @pdfSettingsSavedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'PDF settings saved'**
  String get pdfSettingsSavedSnackbar;

  /// No description provided for @commonActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get commonActiveLabel;

  /// No description provided for @commonUnavailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get commonUnavailableLabel;

  /// No description provided for @pdfSettingsDisplayOptionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Display Options'**
  String get pdfSettingsDisplayOptionsLabel;

  /// No description provided for @pdfSettingsShowTotalQtyRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Show total quantity row'**
  String get pdfSettingsShowTotalQtyRowLabel;

  /// No description provided for @pdfSettingsOrientationLabel.
  ///
  /// In en, this message translates to:
  /// **'Orientation'**
  String get pdfSettingsOrientationLabel;

  /// No description provided for @pdfSettingsOrientationPortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get pdfSettingsOrientationPortrait;

  /// No description provided for @pdfSettingsOrientationLandscape.
  ///
  /// In en, this message translates to:
  /// **'Landscape'**
  String get pdfSettingsOrientationLandscape;

  /// No description provided for @pdfSettingsMetadataColumnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Product metadata columns'**
  String get pdfSettingsMetadataColumnsLabel;

  /// No description provided for @pdfSettingsMetadataColumnsHint.
  ///
  /// In en, this message translates to:
  /// **'Print product metadata as extra columns in the items table.'**
  String get pdfSettingsMetadataColumnsHint;

  /// No description provided for @pdfSettingsMetadataColumnsWarning.
  ///
  /// In en, this message translates to:
  /// **'Metadata columns print on any A4 template (not A5/A6 or thermal receipts). Each one narrows the others — if the table looks cramped, turn a few off, or switch Grid Classic to Landscape above. Values are captured when an item is added; editing the product later won\'t change past invoices.'**
  String get pdfSettingsMetadataColumnsWarning;

  /// No description provided for @pdfSettingsItemLayoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Item layout'**
  String get pdfSettingsItemLayoutLabel;

  /// No description provided for @pdfSettingsItemLayoutTableLabel.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get pdfSettingsItemLayoutTableLabel;

  /// No description provided for @pdfSettingsItemLayoutDetailedLabel.
  ///
  /// In en, this message translates to:
  /// **'Detailed'**
  String get pdfSettingsItemLayoutDetailedLabel;

  /// No description provided for @pdfSettingsItemLayoutHelpText.
  ///
  /// In en, this message translates to:
  /// **'Table: one line per item (Sl/Name/Qty/Rate/Total). Detailed: name on its own line, then Qty/Rate/Total below it.'**
  String get pdfSettingsItemLayoutHelpText;

  /// No description provided for @pdfSettingsCompanyNameSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Company name size'**
  String get pdfSettingsCompanyNameSizeLabel;

  /// No description provided for @pdfSettingsFontSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'PDF text size'**
  String get pdfSettingsFontSizeLabel;

  /// No description provided for @pdfSettingsSectionSizesLabel.
  ///
  /// In en, this message translates to:
  /// **'Section sizes'**
  String get pdfSettingsSectionSizesLabel;

  /// No description provided for @pdfSettingsDocTitleSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Document title size'**
  String get pdfSettingsDocTitleSizeLabel;

  /// No description provided for @pdfSettingsTableHeaderSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Table header size'**
  String get pdfSettingsTableHeaderSizeLabel;

  /// No description provided for @pdfSettingsTableItemsSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Table items size'**
  String get pdfSettingsTableItemsSizeLabel;

  /// No description provided for @pdfSettingsTotalsSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Totals size'**
  String get pdfSettingsTotalsSizeLabel;

  /// No description provided for @pdfFontSizeSameAsOverallLabel.
  ///
  /// In en, this message translates to:
  /// **'Same as overall'**
  String get pdfFontSizeSameAsOverallLabel;

  /// No description provided for @pdfSettingsThemeColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme Color'**
  String get pdfSettingsThemeColorLabel;

  /// No description provided for @pdfSettingsHexErrorText.
  ///
  /// In en, this message translates to:
  /// **'Use #RRGGBB'**
  String get pdfSettingsHexErrorText;

  /// No description provided for @pdfSettingsPickColorTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open color picker'**
  String get pdfSettingsPickColorTooltip;

  /// No description provided for @pdfSettingsPickThemeColorDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick theme color'**
  String get pdfSettingsPickThemeColorDialogTitle;

  /// No description provided for @pdfSettingsPreviewDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Preview may slightly differ in the final PDF.'**
  String get pdfSettingsPreviewDisclaimer;

  /// No description provided for @pdfSettingsCustomTemplatePromoTitle.
  ///
  /// In en, this message translates to:
  /// **'Want a custom template?'**
  String get pdfSettingsCustomTemplatePromoTitle;

  /// No description provided for @pdfSettingsCustomTemplatePromoBody.
  ///
  /// In en, this message translates to:
  /// **'Get a design that matches your brand — colors, fonts, and layout.'**
  String get pdfSettingsCustomTemplatePromoBody;

  /// No description provided for @pdfSettingsCustomizationOptionsButton.
  ///
  /// In en, this message translates to:
  /// **'Customization Options'**
  String get pdfSettingsCustomizationOptionsButton;

  /// No description provided for @pdfTemplateClassicName.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get pdfTemplateClassicName;

  /// No description provided for @pdfTemplateClassicDescription.
  ///
  /// In en, this message translates to:
  /// **'Traditional layout with clean structure'**
  String get pdfTemplateClassicDescription;

  /// No description provided for @pdfTemplateModernName.
  ///
  /// In en, this message translates to:
  /// **'Modern'**
  String get pdfTemplateModernName;

  /// No description provided for @pdfTemplateModernDescription.
  ///
  /// In en, this message translates to:
  /// **'Bold header with contemporary styling'**
  String get pdfTemplateModernDescription;

  /// No description provided for @pdfTemplateMinimalName.
  ///
  /// In en, this message translates to:
  /// **'Minimal'**
  String get pdfTemplateMinimalName;

  /// No description provided for @pdfTemplateMinimalDescription.
  ///
  /// In en, this message translates to:
  /// **'Simple and distraction-free'**
  String get pdfTemplateMinimalDescription;

  /// No description provided for @pdfTemplateExecutiveName.
  ///
  /// In en, this message translates to:
  /// **'Executive'**
  String get pdfTemplateExecutiveName;

  /// No description provided for @pdfTemplateExecutiveDescription.
  ///
  /// In en, this message translates to:
  /// **'Premium business layout with structured billing blocks'**
  String get pdfTemplateExecutiveDescription;

  /// No description provided for @pdfTemplateCompactName.
  ///
  /// In en, this message translates to:
  /// **'Compact'**
  String get pdfTemplateCompactName;

  /// No description provided for @pdfTemplateCompactDescription.
  ///
  /// In en, this message translates to:
  /// **'Space-efficient receipt layout, ideal for A6 printing'**
  String get pdfTemplateCompactDescription;

  /// No description provided for @pdfTemplateThermalName.
  ///
  /// In en, this message translates to:
  /// **'Thermal'**
  String get pdfTemplateThermalName;

  /// No description provided for @pdfTemplateThermalDescription.
  ///
  /// In en, this message translates to:
  /// **'Narrow receipt layout for 80mm and 58mm thermal printers'**
  String get pdfTemplateThermalDescription;

  /// No description provided for @pdfTemplateGridClassicName.
  ///
  /// In en, this message translates to:
  /// **'Grid Classic'**
  String get pdfTemplateGridClassicName;

  /// No description provided for @pdfTemplateGridClassicDescription.
  ///
  /// In en, this message translates to:
  /// **'Old-style bordered tabular bill, for A4, A5 and A6'**
  String get pdfTemplateGridClassicDescription;

  /// No description provided for @companyInfoAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Company Information'**
  String get companyInfoAppBarTitle;

  /// No description provided for @companyInfoUploadLogoLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload Logo'**
  String get companyInfoUploadLogoLabel;

  /// No description provided for @companyInfoClickToBrowseLabel.
  ///
  /// In en, this message translates to:
  /// **'Click to browse'**
  String get companyInfoClickToBrowseLabel;

  /// No description provided for @companyInfoRemoveLogoButton.
  ///
  /// In en, this message translates to:
  /// **'Remove Logo'**
  String get companyInfoRemoveLogoButton;

  /// No description provided for @companyInfoShowOnPdfLabel.
  ///
  /// In en, this message translates to:
  /// **'Show on PDF'**
  String get companyInfoShowOnPdfLabel;

  /// No description provided for @companyInfoLogoSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'COMPANY LOGO'**
  String get companyInfoLogoSectionLabel;

  /// No description provided for @companyInfoDetailsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'COMPANY DETAILS'**
  String get companyInfoDetailsSectionLabel;

  /// No description provided for @companyInfoBusinessTypeSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'BUSINESS TYPE'**
  String get companyInfoBusinessTypeSectionLabel;

  /// No description provided for @companyInfoPaymentSettingsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT SETTINGS'**
  String get companyInfoPaymentSettingsSectionLabel;

  /// No description provided for @companyInfoUpiAccountsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI ACCOUNTS'**
  String get companyInfoUpiAccountsSectionLabel;

  /// No description provided for @companyInfoBankAccountsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'BANK ACCOUNTS'**
  String get companyInfoBankAccountsSectionLabel;

  /// No description provided for @fieldGstinLabel.
  ///
  /// In en, this message translates to:
  /// **'GSTIN'**
  String get fieldGstinLabel;

  /// No description provided for @fieldTaxVatNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax/VAT No'**
  String get fieldTaxVatNoLabel;

  /// No description provided for @fieldPanLabel.
  ///
  /// In en, this message translates to:
  /// **'PAN'**
  String get fieldPanLabel;

  /// No description provided for @fieldTinLabel.
  ///
  /// In en, this message translates to:
  /// **'TIN'**
  String get fieldTinLabel;

  /// No description provided for @fieldVatRegNoLabel.
  ///
  /// In en, this message translates to:
  /// **'VAT Registration Number'**
  String get fieldVatRegNoLabel;

  /// No description provided for @companyInfoFssaiCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'FSSAI Code'**
  String get companyInfoFssaiCodeLabel;

  /// No description provided for @companyInfoPhoneHelperText.
  ///
  /// In en, this message translates to:
  /// **'Multiple numbers: separate with comma'**
  String get companyInfoPhoneHelperText;

  /// No description provided for @fieldWebsiteLabel.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get fieldWebsiteLabel;

  /// No description provided for @companyInfoBusinessTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Type'**
  String get companyInfoBusinessTypeTitle;

  /// No description provided for @companyInfoBusinessTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Controls item type options in the product list and invoices'**
  String get companyInfoBusinessTypeSubtitle;

  /// No description provided for @labelBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get labelBoth;

  /// No description provided for @companyInfoSetAsDefaultTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set as Default'**
  String get companyInfoSetAsDefaultTooltip;

  /// No description provided for @companyInfoUpiIdLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI ID'**
  String get companyInfoUpiIdLabel;

  /// No description provided for @companyInfoAddUpiAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Add UPI Account'**
  String get companyInfoAddUpiAccountButton;

  /// No description provided for @companyInfoShowQrToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'Show QR Code on Invoices'**
  String get companyInfoShowQrToggleTitle;

  /// No description provided for @companyInfoShowQrToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds scannable UPI payment QR codes to generated PDFs'**
  String get companyInfoShowQrToggleSubtitle;

  /// No description provided for @companyInfoShowBankDetailsToggleTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Bank Details on Invoices'**
  String get companyInfoShowBankDetailsToggleTitle;

  /// No description provided for @companyInfoShowBankDetailsToggleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prints bank account details on generated PDFs'**
  String get companyInfoShowBankDetailsToggleSubtitle;

  /// No description provided for @fieldBankNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get fieldBankNameLabel;

  /// No description provided for @fieldAccountNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get fieldAccountNumberLabel;

  /// No description provided for @fieldIfscCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'IFSC Code'**
  String get fieldIfscCodeLabel;

  /// No description provided for @fieldIbanLabel.
  ///
  /// In en, this message translates to:
  /// **'IBAN'**
  String get fieldIbanLabel;

  /// No description provided for @companyInfoAddBankAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Add Bank Account'**
  String get companyInfoAddBankAccountButton;

  /// No description provided for @companyInfoEditBankAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Bank Account'**
  String get companyInfoEditBankAccountTitle;

  /// No description provided for @fieldBankAccountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get fieldBankAccountNameLabel;

  /// No description provided for @tooltipShowOnInvoicePdf.
  ///
  /// In en, this message translates to:
  /// **'Show on invoice PDF'**
  String get tooltipShowOnInvoicePdf;

  /// No description provided for @companyInfoSavedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Company info saved successfully'**
  String get companyInfoSavedSuccessMessage;

  /// No description provided for @companyInfoInvalidImageMessage.
  ///
  /// In en, this message translates to:
  /// **'Invalid image file.'**
  String get companyInfoInvalidImageMessage;

  /// No description provided for @companyInfoHintExampleBankName.
  ///
  /// In en, this message translates to:
  /// **'e.g. HDFC Bank'**
  String get companyInfoHintExampleBankName;

  /// No description provided for @companyInfoHintExampleAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'e.g. Main Account'**
  String get companyInfoHintExampleAccountLabel;

  /// No description provided for @actionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get actionConfirm;

  /// No description provided for @actionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get actionShare;

  /// No description provided for @appInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'About CrizaVoise'**
  String get appInfoTitle;

  /// No description provided for @appInfoAppDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'APP DETAILS'**
  String get appInfoAppDetailsTitle;

  /// No description provided for @appInfoAppNameLabel.
  ///
  /// In en, this message translates to:
  /// **'App Name'**
  String get appInfoAppNameLabel;

  /// No description provided for @appInfoVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get appInfoVersionLabel;

  /// No description provided for @appInfoLicenseLabel.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get appInfoLicenseLabel;

  /// No description provided for @appInfoDeveloperTitle.
  ///
  /// In en, this message translates to:
  /// **'MADE BY'**
  String get appInfoDeveloperTitle;

  /// No description provided for @appInfoDeveloperLabel.
  ///
  /// In en, this message translates to:
  /// **'Maker'**
  String get appInfoDeveloperLabel;

  /// No description provided for @appInfoSupportEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Support Email'**
  String get appInfoSupportEmailLabel;

  /// No description provided for @appInfoCheckingLabel.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get appInfoCheckingLabel;

  /// No description provided for @appInfoUpdateAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get appInfoUpdateAvailableLabel;

  /// No description provided for @appInfoUpToDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Up to date'**
  String get appInfoUpToDateLabel;

  /// No description provided for @appInfoCheckFailedLabel.
  ///
  /// In en, this message translates to:
  /// **'Check failed'**
  String get appInfoCheckFailedLabel;

  /// No description provided for @appInfoUpdatesTitle.
  ///
  /// In en, this message translates to:
  /// **'UPDATES'**
  String get appInfoUpdatesTitle;

  /// No description provided for @appInfoCurrentVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Version'**
  String get appInfoCurrentVersionLabel;

  /// No description provided for @appInfoLatestVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Latest Version'**
  String get appInfoLatestVersionLabel;

  /// No description provided for @appInfoCheckNowButton.
  ///
  /// In en, this message translates to:
  /// **'Check Now'**
  String get appInfoCheckNowButton;

  /// No description provided for @backupManagementTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup Management'**
  String get backupManagementTitle;

  /// No description provided for @backupCreateDbButton.
  ///
  /// In en, this message translates to:
  /// **'Create DB Backup'**
  String get backupCreateDbButton;

  /// No description provided for @backupExportJsonButton.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get backupExportJsonButton;

  /// No description provided for @backupImportButton.
  ///
  /// In en, this message translates to:
  /// **'Import Backup'**
  String get backupImportButton;

  /// No description provided for @backupNoBackupsFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No backups found'**
  String get backupNoBackupsFoundMessage;

  /// No description provided for @backupSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size: {size}'**
  String backupSizeLabel(String size);

  /// No description provided for @backupCreatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Created: {date}'**
  String backupCreatedLabel(String date);

  /// No description provided for @backupLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load backups: {error}'**
  String backupLoadErrorMessage(String error);

  /// No description provided for @backupCreatedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Backup created successfully!'**
  String get backupCreatedSuccessMessage;

  /// No description provided for @backupCreateErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to create backup: {error}'**
  String backupCreateErrorMessage(String error);

  /// No description provided for @backupRestoreConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get backupRestoreConfirmTitle;

  /// No description provided for @backupRestoreConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will replace all current data with the backup. Are you sure?'**
  String get backupRestoreConfirmBody;

  /// No description provided for @backupRestoreErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to restore backup: {error}'**
  String backupRestoreErrorMessage(String error);

  /// No description provided for @backupDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Backup'**
  String get backupDeleteConfirmTitle;

  /// No description provided for @backupDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this backup?'**
  String get backupDeleteConfirmBody;

  /// No description provided for @backupDeletedSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Backup deleted successfully!'**
  String get backupDeletedSuccessMessage;

  /// No description provided for @backupDeleteFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete backup'**
  String get backupDeleteFailedMessage;

  /// No description provided for @backupDeleteErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete backup: {error}'**
  String backupDeleteErrorMessage(String error);

  /// No description provided for @backupSavedToDownloadsMessage.
  ///
  /// In en, this message translates to:
  /// **'Backup saved to Downloads folder.'**
  String get backupSavedToDownloadsMessage;

  /// No description provided for @backupDownloadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to download backup: {error}'**
  String backupDownloadErrorMessage(String error);

  /// No description provided for @backupShareErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to share backup: {error}'**
  String backupShareErrorMessage(String error);

  /// No description provided for @backupImportErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to import backup: {error}'**
  String backupImportErrorMessage(String error);

  /// No description provided for @backupRestoreSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Successful'**
  String get backupRestoreSuccessTitle;

  /// No description provided for @backupRestoreSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'The database has been restored successfully.\n\nThe app needs to restart to apply the changes. Please close and reopen the application.'**
  String get backupRestoreSuccessBody;

  /// No description provided for @backupCloseLaterButton.
  ///
  /// In en, this message translates to:
  /// **'Close Later'**
  String get backupCloseLaterButton;

  /// No description provided for @backupCloseAppNowButton.
  ///
  /// In en, this message translates to:
  /// **'Close App Now'**
  String get backupCloseAppNowButton;

  /// No description provided for @commonSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get commonSuccessTitle;

  /// No description provided for @commonErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get commonErrorTitle;

  /// No description provided for @productColumnsScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Customize Product Details'**
  String get productColumnsScreenTitle;

  /// No description provided for @productColumnsSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Product columns saved.'**
  String get productColumnsSavedMessage;

  /// No description provided for @productColumnsIntroText.
  ///
  /// In en, this message translates to:
  /// **'Choose which fields appear on the product add/edit forms, the product list, and invoice line items. Name and Price are always required.'**
  String get productColumnsIntroText;

  /// No description provided for @productColumnsNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get productColumnsNameLabel;

  /// No description provided for @productColumnsPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get productColumnsPriceLabel;

  /// No description provided for @productColumnsAlwaysRequiredSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Always shown — required.'**
  String get productColumnsAlwaysRequiredSubtitle;

  /// No description provided for @productColumnsStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get productColumnsStockLabel;

  /// No description provided for @productColumnsStockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn off if you never track stock — products default to unlimited stock instead.'**
  String get productColumnsStockSubtitle;

  /// No description provided for @productColumnsProductFieldsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Product fields'**
  String get productColumnsProductFieldsSectionTitle;

  /// No description provided for @productColumnsAliasNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Alias Name'**
  String get productColumnsAliasNameLabel;

  /// No description provided for @productColumnsAliasNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Local-language display name for PDFs/printing.'**
  String get productColumnsAliasNameSubtitle;

  /// No description provided for @productColumnsTaxRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Rate'**
  String get productColumnsTaxRateLabel;

  /// No description provided for @productColumnsTaxRateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Per-product tax percentage.'**
  String get productColumnsTaxRateSubtitle;

  /// No description provided for @productColumnsHsnSacLabel.
  ///
  /// In en, this message translates to:
  /// **'HSN/SAC'**
  String get productColumnsHsnSacLabel;

  /// No description provided for @productColumnsHsnSacSubtitle.
  ///
  /// In en, this message translates to:
  /// **'HSN or SAC code field.'**
  String get productColumnsHsnSacSubtitle;

  /// No description provided for @productColumnsDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get productColumnsDescriptionLabel;

  /// No description provided for @productColumnsDescriptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Free-text product description.'**
  String get productColumnsDescriptionSubtitle;

  /// No description provided for @productColumnsPurchasePriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Price'**
  String get productColumnsPurchasePriceLabel;

  /// No description provided for @productColumnsPurchasePriceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Cost price, for margin tracking.'**
  String get productColumnsPurchasePriceSubtitle;

  /// No description provided for @productColumnsPurchasePriceAdminOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Price: Admins Only'**
  String get productColumnsPurchasePriceAdminOnlyLabel;

  /// No description provided for @productColumnsPurchasePriceAdminOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hide purchase price, profit and stock value from non-admin users.'**
  String get productColumnsPurchasePriceAdminOnlySubtitle;

  /// No description provided for @productColumnsStockEditAdminOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Stock Editing: Admins Only'**
  String get productColumnsStockEditAdminOnlyLabel;

  /// No description provided for @productColumnsStockEditAdminOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Non-admin users can\'t set or change stock quantities, or import products from CSV.'**
  String get productColumnsStockEditAdminOnlySubtitle;

  /// No description provided for @productColumnsDefaultDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Default Discount'**
  String get productColumnsDefaultDiscountLabel;

  /// No description provided for @productColumnsDefaultDiscountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-filled discount when adding this product to an invoice.'**
  String get productColumnsDefaultDiscountSubtitle;

  /// No description provided for @productColumnsUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get productColumnsUnitLabel;

  /// No description provided for @productColumnsUnitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Unit of measure (pcs, kg, hrs...).'**
  String get productColumnsUnitSubtitle;

  /// No description provided for @productColumnsProductServiceTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Product/Service Type'**
  String get productColumnsProductServiceTypeLabel;

  /// No description provided for @productColumnsProductServiceTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Segmented Product vs Service selector.'**
  String get productColumnsProductServiceTypeSubtitle;

  /// No description provided for @productColumnsMetadataLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Metadata'**
  String get productColumnsMetadataLabel;

  /// No description provided for @productColumnsMetadataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Storage location, container/batch number, expiry, manufacture date, manufacturer, supplier, SKU, notes.'**
  String get productColumnsMetadataSubtitle;

  /// No description provided for @productColumnsMetaStorageLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Storage Location'**
  String get productColumnsMetaStorageLocationLabel;

  /// No description provided for @productColumnsMetaContainerNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Container Number'**
  String get productColumnsMetaContainerNumberLabel;

  /// No description provided for @productColumnsMetaBatchNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Batch Number'**
  String get productColumnsMetaBatchNumberLabel;

  /// No description provided for @productColumnsMetaExpiryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry Date'**
  String get productColumnsMetaExpiryDateLabel;

  /// No description provided for @productColumnsMetaManufactureDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacture Date'**
  String get productColumnsMetaManufactureDateLabel;

  /// No description provided for @productColumnsMetaManufactureNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Manufacturer Name'**
  String get productColumnsMetaManufactureNameLabel;

  /// No description provided for @productColumnsMetaSupplierNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier Name'**
  String get productColumnsMetaSupplierNameLabel;

  /// No description provided for @productColumnsMetaSkuCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'SKU Code'**
  String get productColumnsMetaSkuCodeLabel;

  /// No description provided for @productColumnsMetaNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get productColumnsMetaNotesLabel;

  /// No description provided for @productColumnsExtraCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Extra Cost'**
  String get productColumnsExtraCostLabel;

  /// No description provided for @productColumnsExtraCostSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional flat extra charge on an invoice line item.'**
  String get productColumnsExtraCostSubtitle;

  /// No description provided for @settingsOptionsComingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'Options coming soon...'**
  String get settingsOptionsComingSoonMessage;

  /// No description provided for @settingsNavCompanyInfoLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Info'**
  String get settingsNavCompanyInfoLabel;

  /// No description provided for @settingsNavCompaniesLabel.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get settingsNavCompaniesLabel;

  /// No description provided for @settingsNavTeamLabel.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get settingsNavTeamLabel;

  /// No description provided for @settingsNavBackupLabel.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get settingsNavBackupLabel;

  /// No description provided for @settingsNavUsersLabel.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get settingsNavUsersLabel;

  /// No description provided for @settingsNavProductDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get settingsNavProductDetailsLabel;

  /// No description provided for @settingsNavCustomizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get settingsNavCustomizeLabel;

  /// No description provided for @settingsNavAccessibilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get settingsNavAccessibilityLabel;

  /// No description provided for @settingsNavSoftwareInfoLabel.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsNavSoftwareInfoLabel;

  /// No description provided for @companyMgmtTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Companies'**
  String get companyMgmtTitle;

  /// No description provided for @companyMgmtActiveBadge.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get companyMgmtActiveBadge;

  /// No description provided for @companyMgmtSwitchButton.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get companyMgmtSwitchButton;

  /// No description provided for @companyMgmtSwitchConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch Company?'**
  String get companyMgmtSwitchConfirmTitle;

  /// No description provided for @companyMgmtSwitchConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'CrizaVoise will restart to switch to \"{name}\".'**
  String companyMgmtSwitchConfirmBody(String name);

  /// No description provided for @companyMgmtNewCompanyButton.
  ///
  /// In en, this message translates to:
  /// **'+ New Company'**
  String get companyMgmtNewCompanyButton;

  /// No description provided for @companyMgmtNewCompanyTitle.
  ///
  /// In en, this message translates to:
  /// **'New Company'**
  String get companyMgmtNewCompanyTitle;

  /// No description provided for @companyMgmtAdminAccountSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Admin Account'**
  String get companyMgmtAdminAccountSectionLabel;

  /// No description provided for @companyMgmtCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get companyMgmtCreateButton;

  /// No description provided for @companyMgmtDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete This Company'**
  String get companyMgmtDeleteButton;

  /// No description provided for @companyMgmtDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String companyMgmtDeleteConfirmTitle(String name);

  /// No description provided for @companyMgmtDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes all of this company\'s data and cannot be undone. Type the company name to confirm.'**
  String get companyMgmtDeleteConfirmBody;

  /// No description provided for @companyMgmtRenameTooltip.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get companyMgmtRenameTooltip;

  /// No description provided for @companyMgmtRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename Company'**
  String get companyMgmtRenameTitle;

  /// No description provided for @companyMgmtNameTakenMessage.
  ///
  /// In en, this message translates to:
  /// **'A company with this name already exists'**
  String get companyMgmtNameTakenMessage;

  /// No description provided for @companyMgmtSwitchErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to switch company: {error}'**
  String companyMgmtSwitchErrorMessage(String error);

  /// No description provided for @companyMgmtSwitchRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Company Switched'**
  String get companyMgmtSwitchRestartTitle;

  /// No description provided for @companyMgmtSwitchRestartBody.
  ///
  /// In en, this message translates to:
  /// **'CrizaVoise needs to restart to finish switching companies. Please close and reopen the application.'**
  String get companyMgmtSwitchRestartBody;

  /// No description provided for @companyMgmtCreateRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Company Created'**
  String get companyMgmtCreateRestartTitle;

  /// No description provided for @companyMgmtCreateRestartBody.
  ///
  /// In en, this message translates to:
  /// **'Your new company is ready. Please close and reopen the application to continue.'**
  String get companyMgmtCreateRestartBody;

  /// No description provided for @companyMgmtDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Company deleted'**
  String get companyMgmtDeletedMessage;

  /// No description provided for @companyMgmtDeleteRestartTitle.
  ///
  /// In en, this message translates to:
  /// **'Company Deleted'**
  String get companyMgmtDeleteRestartTitle;

  /// No description provided for @companyMgmtDeleteRestartBody.
  ///
  /// In en, this message translates to:
  /// **'The company was deleted and CrizaVoise switched to another one. Please close and reopen the application to continue.'**
  String get companyMgmtDeleteRestartBody;

  /// No description provided for @companyMgmtOnlyCompanyTooltip.
  ///
  /// In en, this message translates to:
  /// **'You need at least one other company before you can delete this one'**
  String get companyMgmtOnlyCompanyTooltip;

  /// No description provided for @loginCompanyGearTooltip.
  ///
  /// In en, this message translates to:
  /// **'Manage companies'**
  String get loginCompanyGearTooltip;

  /// No description provided for @loginCompanySelectorLabel.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get loginCompanySelectorLabel;

  /// No description provided for @customizationEyebrowLabel.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMIZATION'**
  String get customizationEyebrowLabel;

  /// No description provided for @customizationHeadline.
  ///
  /// In en, this message translates to:
  /// **'Tailored just for your business'**
  String get customizationHeadline;

  /// No description provided for @customizationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick what you need and send a request. We\'ll reply with a personal quote.'**
  String get customizationSubtitle;

  /// No description provided for @customizationRecommendedBadge.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get customizationRecommendedBadge;

  /// No description provided for @customizationRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get customizationRequestButton;

  /// No description provided for @customizationDisclaimerMessage.
  ///
  /// In en, this message translates to:
  /// **'Every request gets a personal quote based on its scope. For anything else, write to {email}.'**
  String customizationDisclaimerMessage(String email);

  /// No description provided for @customizationPdfTemplateTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom PDF Template'**
  String get customizationPdfTemplateTitle;

  /// No description provided for @customizationPdfTemplateDescription.
  ///
  /// In en, this message translates to:
  /// **'Get an invoice template designed to match your brand — your colors, fonts, logo placement, and layout.'**
  String get customizationPdfTemplateDescription;

  /// No description provided for @customizationCustomFieldsTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Fields'**
  String get customizationCustomFieldsTitle;

  /// No description provided for @customizationCustomFieldsDescription.
  ///
  /// In en, this message translates to:
  /// **'Need extra fields on your invoices? (PO number, project code, department, etc.) We\'ll add them for you.'**
  String get customizationCustomFieldsDescription;

  /// No description provided for @customizationWhiteLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'White-label / Remove Branding'**
  String get customizationWhiteLabelTitle;

  /// No description provided for @customizationWhiteLabelDescription.
  ///
  /// In en, this message translates to:
  /// **'Remove all CrizaVoise branding from the app and PDF outputs, and replace it with your own company identity.'**
  String get customizationWhiteLabelDescription;

  /// No description provided for @customizationIndustryBuildTitle.
  ///
  /// In en, this message translates to:
  /// **'Industry-specific Build'**
  String get customizationIndustryBuildTitle;

  /// No description provided for @customizationIndustryBuildDescription.
  ///
  /// In en, this message translates to:
  /// **'Need a version tailored to your industry? (construction, consulting, retail, etc.) We\'ll customise the workflow to fit your needs.'**
  String get customizationIndustryBuildDescription;

  /// No description provided for @accessibilityCreateInvoiceLayoutSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'New Create Invoice Page Layout'**
  String get accessibilityCreateInvoiceLayoutSectionTitle;

  /// No description provided for @accessibilityClassicLayoutLabel.
  ///
  /// In en, this message translates to:
  /// **'Classic layout'**
  String get accessibilityClassicLayoutLabel;

  /// No description provided for @accessibilityNewLayoutLabel.
  ///
  /// In en, this message translates to:
  /// **'New layout'**
  String get accessibilityNewLayoutLabel;

  /// No description provided for @accessibilityLayoutDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose which \"New Invoice\" screen design to use.'**
  String get accessibilityLayoutDescription;

  /// No description provided for @accessibilityShortcutsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Speed up invoice creation without touching the mouse.'**
  String get accessibilityShortcutsSubtitle;

  /// No description provided for @paymentDialogInvoiceRefLabel.
  ///
  /// In en, this message translates to:
  /// **'#{number} — {customer}'**
  String paymentDialogInvoiceRefLabel(String number, String customer);

  /// No description provided for @paymentDialogInvoiceTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice Total'**
  String get paymentDialogInvoiceTotalLabel;

  /// No description provided for @paymentDialogAmountPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount Paid'**
  String get paymentDialogAmountPaidLabel;

  /// No description provided for @paymentDialogHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentDialogHistoryTitle;

  /// No description provided for @paymentDialogNoPaymentsMessage.
  ///
  /// In en, this message translates to:
  /// **'No payments recorded yet'**
  String get paymentDialogNoPaymentsMessage;

  /// No description provided for @paymentDialogFullyPaidExclaimMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice fully paid!'**
  String get paymentDialogFullyPaidExclaimMessage;

  /// No description provided for @paymentDialogFullyPaidBannerLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice fully paid'**
  String get paymentDialogFullyPaidBannerLabel;

  /// No description provided for @paymentDialogRecordedMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded. Outstanding: {symbol} {amount}'**
  String paymentDialogRecordedMessage(String symbol, String amount);

  /// No description provided for @paymentDialogRecordFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to record payment: {error}'**
  String paymentDialogRecordFailedMessage(String error);

  /// No description provided for @paymentDialogDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Payment'**
  String get paymentDialogDeleteTitle;

  /// No description provided for @paymentDialogDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Delete receipt {receiptNumber}?\n\nThis cannot be undone.'**
  String paymentDialogDeleteConfirmBody(String receiptNumber);

  /// No description provided for @paymentDialogNewPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'New Payment'**
  String get paymentDialogNewPaymentTitle;

  /// No description provided for @paymentDialogAmountFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount ({symbol})'**
  String paymentDialogAmountFieldLabel(String symbol);

  /// No description provided for @paymentDialogMaxHelperText.
  ///
  /// In en, this message translates to:
  /// **'Max: {symbol} {amount}'**
  String paymentDialogMaxHelperText(String symbol, String amount);

  /// No description provided for @paymentDialogInvalidAmountError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount'**
  String get paymentDialogInvalidAmountError;

  /// No description provided for @paymentDialogExceedsOutstandingError.
  ///
  /// In en, this message translates to:
  /// **'Exceeds outstanding balance'**
  String get paymentDialogExceedsOutstandingError;

  /// No description provided for @paymentDialogMethodFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get paymentDialogMethodFieldLabel;

  /// No description provided for @paymentDialogSelectMethodHint.
  ///
  /// In en, this message translates to:
  /// **'Select method'**
  String get paymentDialogSelectMethodHint;

  /// No description provided for @paymentDialogTaxCoveredLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax Covered'**
  String get paymentDialogTaxCoveredLabel;

  /// No description provided for @paymentDialogAutoCalculatedHelper.
  ///
  /// In en, this message translates to:
  /// **'Auto-calculated'**
  String get paymentDialogAutoCalculatedHelper;

  /// No description provided for @paymentDialogNotesFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference / Notes (optional)'**
  String get paymentDialogNotesFieldLabel;

  /// No description provided for @paymentDialogNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. cheque no., transaction ID...'**
  String get paymentDialogNotesHint;

  /// No description provided for @paymentDialogReceiptColLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt #'**
  String get paymentDialogReceiptColLabel;

  /// No description provided for @paymentDialogMethodColLabel.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get paymentDialogMethodColLabel;

  /// No description provided for @paymentDialogDownloadReceiptTooltip.
  ///
  /// In en, this message translates to:
  /// **'Download receipt'**
  String get paymentDialogDownloadReceiptTooltip;

  /// No description provided for @paymentDialogDeletePaymentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete payment'**
  String get paymentDialogDeletePaymentTooltip;

  /// No description provided for @paymentMethodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get paymentMethodCash;

  /// No description provided for @paymentMethodBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get paymentMethodBankTransfer;

  /// No description provided for @paymentMethodCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get paymentMethodCheck;

  /// No description provided for @paymentMethodOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get paymentMethodOnline;

  /// No description provided for @paymentMethodUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get paymentMethodUpi;

  /// No description provided for @paymentMethodOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get paymentMethodOther;

  /// No description provided for @accessibilityOptionalFeaturesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Optional features'**
  String get accessibilityOptionalFeaturesSectionTitle;

  /// No description provided for @accessibilityCashExchangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash / UPI Exchange Service'**
  String get accessibilityCashExchangeLabel;

  /// No description provided for @accessibilityCashExchangeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds a Cash Exchange Services menu after New Invoice to record UPI ↔ Cash exchanges, service fees and cash movements, with Cash and UPI/Bank balances.'**
  String get accessibilityCashExchangeSubtitle;

  /// No description provided for @accessibilityReportsAdminOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Reports: Admins Only'**
  String get accessibilityReportsAdminOnlyLabel;

  /// No description provided for @accessibilityReportsAdminOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hides the Reports menu from non-admin users.'**
  String get accessibilityReportsAdminOnlySubtitle;

  /// No description provided for @accessibilityPurchaseBillsAdminOnlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Purchase Bills & Suppliers: Admins Only'**
  String get accessibilityPurchaseBillsAdminOnlyLabel;

  /// No description provided for @accessibilityPurchaseBillsAdminOnlySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Hides the Purchase Bills and Suppliers menus from non-admin users.'**
  String get accessibilityPurchaseBillsAdminOnlySubtitle;

  /// No description provided for @cashExchangeCashLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cashExchangeCashLabel;

  /// No description provided for @cashExchangeUpiBankLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI/Bank'**
  String get cashExchangeUpiBankLabel;

  /// No description provided for @cashExchangeTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total balance'**
  String get cashExchangeTotalLabel;

  /// No description provided for @cashExchangeIncomeTodayLabel.
  ///
  /// In en, this message translates to:
  /// **'Service income (today)'**
  String get cashExchangeIncomeTodayLabel;

  /// No description provided for @cashExchangeIncomeMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'Service income (this month)'**
  String get cashExchangeIncomeMonthLabel;

  /// No description provided for @reportsServiceIncomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Service income'**
  String get reportsServiceIncomeLabel;

  /// No description provided for @reportsTxnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Txns'**
  String get reportsTxnsLabel;

  /// No description provided for @reportsInvoiceProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'Invoice profit'**
  String get reportsInvoiceProfitLabel;

  /// No description provided for @reportsTransactionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get reportsTransactionsLabel;

  /// No description provided for @reportsCashExchangeTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash exchange'**
  String get reportsCashExchangeTypeLabel;

  /// No description provided for @reportsCountColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get reportsCountColumnLabel;

  /// No description provided for @cashExchangeExpensesMonthLabel.
  ///
  /// In en, this message translates to:
  /// **'Expenses (this month)'**
  String get cashExchangeExpensesMonthLabel;

  /// No description provided for @cashExchangeSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set opening balances'**
  String get cashExchangeSetupTitle;

  /// No description provided for @cashExchangeSetupMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter the cash and UPI/Bank money you have on this date. Invoice payments from this date on are added to the balances.'**
  String get cashExchangeSetupMessage;

  /// No description provided for @cashExchangeSetupAdminOnlyMessage.
  ///
  /// In en, this message translates to:
  /// **'Ask an admin to set the opening balances.'**
  String get cashExchangeSetupAdminOnlyMessage;

  /// No description provided for @cashExchangeUpiToCash.
  ///
  /// In en, this message translates to:
  /// **'UPI → Cash'**
  String get cashExchangeUpiToCash;

  /// No description provided for @cashExchangeCashToUpi.
  ///
  /// In en, this message translates to:
  /// **'Cash → UPI'**
  String get cashExchangeCashToUpi;

  /// No description provided for @cashExchangeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get cashExchangeExpense;

  /// No description provided for @cashExchangeWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get cashExchangeWithdrawal;

  /// No description provided for @cashExchangeBankDeposit.
  ///
  /// In en, this message translates to:
  /// **'Bank deposit'**
  String get cashExchangeBankDeposit;

  /// No description provided for @cashExchangeOpeningBalance.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get cashExchangeOpeningBalance;

  /// No description provided for @cashExchangeAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get cashExchangeAdjustment;

  /// No description provided for @cashExchangeInvoicePayment.
  ///
  /// In en, this message translates to:
  /// **'Invoice payment'**
  String get cashExchangeInvoicePayment;

  /// No description provided for @cashExchangeAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get cashExchangeAmountLabel;

  /// No description provided for @cashExchangeFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get cashExchangeFeeLabel;

  /// No description provided for @cashExchangeFeePaidByLabel.
  ///
  /// In en, this message translates to:
  /// **'Service fee paid by'**
  String get cashExchangeFeePaidByLabel;

  /// No description provided for @cashExchangeFromAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid from'**
  String get cashExchangeFromAccountLabel;

  /// No description provided for @cashExchangeCustomerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer name (optional)'**
  String get cashExchangeCustomerNameLabel;

  /// No description provided for @cashExchangeCustomerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search customers or type a new name'**
  String get cashExchangeCustomerSearchHint;

  /// No description provided for @cashExchangeCustomerPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get cashExchangeCustomerPhoneLabel;

  /// No description provided for @cashExchangeNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get cashExchangeNotesLabel;

  /// No description provided for @cashExchangeDateTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Date & time'**
  String get cashExchangeDateTimeLabel;

  /// No description provided for @cashExchangeDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get cashExchangeDateLabel;

  /// No description provided for @cashExchangeCashDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'Cash change (+ / −)'**
  String get cashExchangeCashDeltaLabel;

  /// No description provided for @cashExchangeUpiDeltaLabel.
  ///
  /// In en, this message translates to:
  /// **'UPI/Bank change (+ / −)'**
  String get cashExchangeUpiDeltaLabel;

  /// No description provided for @cashExchangeDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete entry'**
  String get cashExchangeDeleteTitle;

  /// No description provided for @cashExchangeDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry? Balances will be recalculated.'**
  String get cashExchangeDeleteMessage;

  /// No description provided for @cashExchangeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get cashExchangeEditTitle;

  /// No description provided for @cashExchangeEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited'**
  String get cashExchangeEdited;

  /// No description provided for @cashExchangeHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Change history'**
  String get cashExchangeHistoryTitle;

  /// No description provided for @cashExchangeHistoryCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get cashExchangeHistoryCurrent;

  /// No description provided for @cashExchangeHistoryEdited.
  ///
  /// In en, this message translates to:
  /// **'Edited by {user} · {date}'**
  String cashExchangeHistoryEdited(String user, String date);

  /// No description provided for @cashExchangeHistoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted by {user} · {date}'**
  String cashExchangeHistoryDeleted(String user, String date);

  /// No description provided for @cashExchangeChangeLog.
  ///
  /// In en, this message translates to:
  /// **'Change log'**
  String get cashExchangeChangeLog;

  /// No description provided for @cashExchangeDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get cashExchangeDeleted;

  /// No description provided for @cashExchangeNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No changes recorded.'**
  String get cashExchangeNoChanges;

  /// No description provided for @cashExchangeChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'This entry can no longer be changed. It may have been deleted, or the 24-hour edit window has passed.'**
  String get cashExchangeChangeFailed;

  /// No description provided for @cashExchangeEmpty.
  ///
  /// In en, this message translates to:
  /// **'No entries for this period.'**
  String get cashExchangeEmpty;

  /// No description provided for @cashExchangePeriodToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get cashExchangePeriodToday;

  /// No description provided for @cashExchangePeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get cashExchangePeriodMonth;

  /// No description provided for @cashExchangePeriodAll.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get cashExchangePeriodAll;

  /// No description provided for @cashExchangePeriodCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom date'**
  String get cashExchangePeriodCustom;

  /// No description provided for @cashExchangeShowingLabel.
  ///
  /// In en, this message translates to:
  /// **'Showing'**
  String get cashExchangeShowingLabel;

  /// No description provided for @cashExchangeChangeDates.
  ///
  /// In en, this message translates to:
  /// **'Change dates'**
  String get cashExchangeChangeDates;

  /// No description provided for @cashExchangeClosingBalance.
  ///
  /// In en, this message translates to:
  /// **'Closing balance'**
  String get cashExchangeClosingBalance;

  /// No description provided for @cashExchangeShowBalances.
  ///
  /// In en, this message translates to:
  /// **'Show balances'**
  String get cashExchangeShowBalances;

  /// No description provided for @cashExchangeHideBalances.
  ///
  /// In en, this message translates to:
  /// **'Hide balances'**
  String get cashExchangeHideBalances;

  /// No description provided for @cashExchangeAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get cashExchangeAllTypes;

  /// No description provided for @cashExchangeSummaryUpiToCash.
  ///
  /// In en, this message translates to:
  /// **'Customer sends {amount} by UPI/Bank • You give {amount} cash • Fee {fee} by {method}'**
  String cashExchangeSummaryUpiToCash(String amount, String fee, String method);

  /// No description provided for @cashExchangeSummaryCashToUpi.
  ///
  /// In en, this message translates to:
  /// **'Customer gives {amount} cash • You send {amount} by UPI/Bank • Fee {fee} by {method}'**
  String cashExchangeSummaryCashToUpi(String amount, String fee, String method);

  /// No description provided for @cashExchangeLowBalanceWarning.
  ///
  /// In en, this message translates to:
  /// **'Only {balance} available in {account}.'**
  String cashExchangeLowBalanceWarning(String balance, String account);

  /// No description provided for @customerInfoButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'View contact details'**
  String get customerInfoButtonTooltip;

  /// No description provided for @customerInfoButtonNoContactMessage.
  ///
  /// In en, this message translates to:
  /// **'No contact details available.'**
  String get customerInfoButtonNoContactMessage;

  /// No description provided for @updateDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get updateDialogTitle;

  /// No description provided for @updateDialogBodyMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of CrizaVoise is available. Visit the download page to get the latest release.'**
  String get updateDialogBodyMessage;

  /// No description provided for @pageSizeA4Label.
  ///
  /// In en, this message translates to:
  /// **'Standard A4'**
  String get pageSizeA4Label;

  /// No description provided for @pageSizeA5Label.
  ///
  /// In en, this message translates to:
  /// **'Standard A5'**
  String get pageSizeA5Label;

  /// No description provided for @pageSizeA6Label.
  ///
  /// In en, this message translates to:
  /// **'Standard A6'**
  String get pageSizeA6Label;

  /// No description provided for @pageSizeThermal80Label.
  ///
  /// In en, this message translates to:
  /// **'Thermal Paper 80mm'**
  String get pageSizeThermal80Label;

  /// No description provided for @pageSizeThermal58Label.
  ///
  /// In en, this message translates to:
  /// **'Thermal Paper 58mm'**
  String get pageSizeThermal58Label;

  /// No description provided for @dateFormatDdmmyyyyLabel.
  ///
  /// In en, this message translates to:
  /// **'DD/MM/YYYY  (e.g. 15/04/2026)'**
  String get dateFormatDdmmyyyyLabel;

  /// No description provided for @dateFormatMmddyyyyLabel.
  ///
  /// In en, this message translates to:
  /// **'MM/DD/YYYY  (e.g. 04/15/2026)'**
  String get dateFormatMmddyyyyLabel;

  /// No description provided for @dateFormatDdMmmyyyyLabel.
  ///
  /// In en, this message translates to:
  /// **'DD MMM YYYY  (e.g. 15 Apr 2026)'**
  String get dateFormatDdMmmyyyyLabel;

  /// No description provided for @dateFormatYyyymmddLabel.
  ///
  /// In en, this message translates to:
  /// **'YYYY-MM-DD  (e.g. 2026-04-15)'**
  String get dateFormatYyyymmddLabel;

  /// No description provided for @sizeXSmallLabel.
  ///
  /// In en, this message translates to:
  /// **'X-Small'**
  String get sizeXSmallLabel;

  /// No description provided for @sizeSmallLabel.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sizeSmallLabel;

  /// No description provided for @sizeMediumLabel.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get sizeMediumLabel;

  /// No description provided for @sizeLargeLabel.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get sizeLargeLabel;

  /// No description provided for @sizeXLargeLabel.
  ///
  /// In en, this message translates to:
  /// **'Extra Large'**
  String get sizeXLargeLabel;

  /// No description provided for @shortcutNewInvoiceDescription.
  ///
  /// In en, this message translates to:
  /// **'New Invoice (from Dashboard) / Reset form (in Create Invoice)'**
  String get shortcutNewInvoiceDescription;

  /// No description provided for @shortcutSaveInvoiceDescription.
  ///
  /// In en, this message translates to:
  /// **'Save / create the invoice'**
  String get shortcutSaveInvoiceDescription;

  /// No description provided for @shortcutAddProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Search on this screen (on a bill: add a product)'**
  String get shortcutAddProductDescription;

  /// No description provided for @shortcutAddCustomItemDescription.
  ///
  /// In en, this message translates to:
  /// **'Add custom (ad-hoc) item'**
  String get shortcutAddCustomItemDescription;

  /// No description provided for @shortcutPreviewPdfDescription.
  ///
  /// In en, this message translates to:
  /// **'Preview invoice PDF'**
  String get shortcutPreviewPdfDescription;

  /// No description provided for @shortcutPrintPdfDescription.
  ///
  /// In en, this message translates to:
  /// **'Generate / print invoice PDF'**
  String get shortcutPrintPdfDescription;

  /// No description provided for @supplierMgmtLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load suppliers: {error}'**
  String supplierMgmtLoadErrorMessage(String error);

  /// No description provided for @supplierMgmtAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'Supplier added successfully!'**
  String get supplierMgmtAddedMessage;

  /// No description provided for @supplierMgmtUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Supplier updated successfully!'**
  String get supplierMgmtUpdatedMessage;

  /// No description provided for @supplierMgmtSaveErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error saving supplier: {error}'**
  String supplierMgmtSaveErrorMessage(String error);

  /// No description provided for @supplierMgmtOutstandingLabel.
  ///
  /// In en, this message translates to:
  /// **'Outstanding: {amount}'**
  String supplierMgmtOutstandingLabel(String amount);

  /// No description provided for @supplierMgmtMoveToTrashBody.
  ///
  /// In en, this message translates to:
  /// **'Move \"{name}\" to trash? Existing purchase bills keep showing their snapshotted supplier name.'**
  String supplierMgmtMoveToTrashBody(String name);

  /// No description provided for @supplierMgmtMovedToTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'Supplier moved to trash.'**
  String get supplierMgmtMovedToTrashMessage;

  /// No description provided for @supplierMgmtRestoredMessage.
  ///
  /// In en, this message translates to:
  /// **'Supplier restored.'**
  String get supplierMgmtRestoredMessage;

  /// No description provided for @supplierMgmtAddSupplierButton.
  ///
  /// In en, this message translates to:
  /// **'Add Supplier'**
  String get supplierMgmtAddSupplierButton;

  /// No description provided for @supplierMgmtTitle.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get supplierMgmtTitle;

  /// No description provided for @supplierMgmtSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage the suppliers you purchase stock from'**
  String get supplierMgmtSubtitle;

  /// No description provided for @supplierMgmtSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search suppliers by name, phone, or GSTIN...'**
  String get supplierMgmtSearchHint;

  /// No description provided for @supplierMgmtColSupplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get supplierMgmtColSupplier;

  /// No description provided for @supplierMgmtColGstin.
  ///
  /// In en, this message translates to:
  /// **'GSTIN'**
  String get supplierMgmtColGstin;

  /// No description provided for @supplierMgmtTotalCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {count}'**
  String supplierMgmtTotalCountLabel(int count);

  /// No description provided for @supplierMgmtNoSuppliersYetMessage.
  ///
  /// In en, this message translates to:
  /// **'No suppliers yet'**
  String get supplierMgmtNoSuppliersYetMessage;

  /// No description provided for @supplierMgmtNoSuppliersMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'No suppliers match your search'**
  String get supplierMgmtNoSuppliersMatchMessage;

  /// No description provided for @supplierMgmtAddNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Add New Supplier'**
  String get supplierMgmtAddNewTitle;

  /// No description provided for @supplierMgmtEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Supplier'**
  String get supplierMgmtEditTitle;

  /// No description provided for @supplierMgmtSaveChangesButton.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get supplierMgmtSaveChangesButton;

  /// No description provided for @supplierMgmtTaxVatNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Tax/VAT Number (GSTIN)'**
  String get supplierMgmtTaxVatNumberLabel;

  /// No description provided for @purchaseBillMgmtLoadErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Failed to load purchase bills: {error}'**
  String purchaseBillMgmtLoadErrorMessage(String error);

  /// No description provided for @purchaseBillMgmtAlreadyFullyPaidMessage.
  ///
  /// In en, this message translates to:
  /// **'This bill is already fully paid.'**
  String get purchaseBillMgmtAlreadyFullyPaidMessage;

  /// No description provided for @purchaseBillMgmtMoveToTrashBody.
  ///
  /// In en, this message translates to:
  /// **'Move bill \"{billNumber}\" to trash? Stock will be reversed.'**
  String purchaseBillMgmtMoveToTrashBody(String billNumber);

  /// No description provided for @purchaseBillMgmtMovedToTrashMessage.
  ///
  /// In en, this message translates to:
  /// **'Purchase bill moved to trash.'**
  String get purchaseBillMgmtMovedToTrashMessage;

  /// No description provided for @purchaseBillMgmtRestoredMessage.
  ///
  /// In en, this message translates to:
  /// **'Purchase bill restored.'**
  String get purchaseBillMgmtRestoredMessage;

  /// No description provided for @purchaseBillMgmtSortByTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get purchaseBillMgmtSortByTitle;

  /// No description provided for @purchaseBillMgmtSortDateNewest.
  ///
  /// In en, this message translates to:
  /// **'Date (Newest First)'**
  String get purchaseBillMgmtSortDateNewest;

  /// No description provided for @purchaseBillMgmtSortDateOldest.
  ///
  /// In en, this message translates to:
  /// **'Date (Oldest First)'**
  String get purchaseBillMgmtSortDateOldest;

  /// No description provided for @purchaseBillMgmtSortSupplierAZ.
  ///
  /// In en, this message translates to:
  /// **'Supplier (A-Z)'**
  String get purchaseBillMgmtSortSupplierAZ;

  /// No description provided for @purchaseBillMgmtSortSupplierZA.
  ///
  /// In en, this message translates to:
  /// **'Supplier (Z-A)'**
  String get purchaseBillMgmtSortSupplierZA;

  /// No description provided for @purchaseBillMgmtSortAmountHighest.
  ///
  /// In en, this message translates to:
  /// **'Amount (Highest First)'**
  String get purchaseBillMgmtSortAmountHighest;

  /// No description provided for @purchaseBillMgmtSortAmountLowest.
  ///
  /// In en, this message translates to:
  /// **'Amount (Lowest First)'**
  String get purchaseBillMgmtSortAmountLowest;

  /// No description provided for @purchaseBillMgmtFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter Purchase Bills'**
  String get purchaseBillMgmtFilterTitle;

  /// No description provided for @purchaseBillMgmtPaymentStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get purchaseBillMgmtPaymentStatusLabel;

  /// No description provided for @purchaseBillMgmtSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by bill number or supplier...'**
  String get purchaseBillMgmtSearchHint;

  /// No description provided for @purchaseBillMgmtNewBillButton.
  ///
  /// In en, this message translates to:
  /// **'New Purchase Bill'**
  String get purchaseBillMgmtNewBillButton;

  /// No description provided for @purchaseBillMgmtColBill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get purchaseBillMgmtColBill;

  /// No description provided for @purchaseBillMgmtColBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get purchaseBillMgmtColBalance;

  /// No description provided for @purchaseBillMgmtTotalCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total: {count}'**
  String purchaseBillMgmtTotalCountLabel(int count);

  /// No description provided for @purchaseBillMgmtNoBillsFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'No purchase bills found'**
  String get purchaseBillMgmtNoBillsFoundTitle;

  /// No description provided for @purchaseBillMgmtCreateFirstMessage.
  ///
  /// In en, this message translates to:
  /// **'Create your first purchase bill to get started'**
  String get purchaseBillMgmtCreateFirstMessage;

  /// No description provided for @purchaseBillMgmtTryAdjustingMessage.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your search or filters'**
  String get purchaseBillMgmtTryAdjustingMessage;

  /// No description provided for @purchaseBillMgmtTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase Bills'**
  String get purchaseBillMgmtTitle;

  /// No description provided for @purchaseBillMgmtUnknownSupplierLabel.
  ///
  /// In en, this message translates to:
  /// **'Unknown supplier'**
  String get purchaseBillMgmtUnknownSupplierLabel;

  /// No description provided for @purchaseBillMgmtNotesSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get purchaseBillMgmtNotesSectionLabel;

  /// No description provided for @purchaseBillMgmtItemsSectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get purchaseBillMgmtItemsSectionLabel;

  /// No description provided for @purchaseBillMgmtGrandTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get purchaseBillMgmtGrandTotalLabel;

  /// No description provided for @purchaseBillMgmtBillDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Bill Details'**
  String get purchaseBillMgmtBillDetailsTitle;

  /// No description provided for @purchaseBillMgmtExistingSupplierLabel.
  ///
  /// In en, this message translates to:
  /// **'Existing Supplier'**
  String get purchaseBillMgmtExistingSupplierLabel;

  /// No description provided for @purchaseBillMgmtWalkInSupplierLabel.
  ///
  /// In en, this message translates to:
  /// **'Walk-in Supplier'**
  String get purchaseBillMgmtWalkInSupplierLabel;

  /// No description provided for @purchaseBillMgmtSupplierRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier *'**
  String get purchaseBillMgmtSupplierRequiredLabel;

  /// No description provided for @purchaseBillMgmtBillNumberOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Bill Number (optional)'**
  String get purchaseBillMgmtBillNumberOptionalLabel;

  /// No description provided for @purchaseBillMgmtAutoGenerateHint.
  ///
  /// In en, this message translates to:
  /// **'Auto generate'**
  String get purchaseBillMgmtAutoGenerateHint;

  /// No description provided for @purchaseBillMgmtBillDateRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Bill Date *'**
  String get purchaseBillMgmtBillDateRequiredLabel;

  /// No description provided for @purchaseBillMgmtPickDateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Pick date'**
  String get purchaseBillMgmtPickDateTooltip;

  /// No description provided for @purchaseBillMgmtAddAnyNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Add any notes'**
  String get purchaseBillMgmtAddAnyNotesHint;

  /// No description provided for @purchaseBillMgmtAttachmentOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachment (optional)'**
  String get purchaseBillMgmtAttachmentOptionalLabel;

  /// No description provided for @purchaseBillMgmtAttachFileHint.
  ///
  /// In en, this message translates to:
  /// **'Attach file'**
  String get purchaseBillMgmtAttachFileHint;

  /// No description provided for @purchaseBillMgmtBrowseTooltip.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get purchaseBillMgmtBrowseTooltip;

  /// No description provided for @purchaseBillMgmtSelectSupplierMessage.
  ///
  /// In en, this message translates to:
  /// **'Please select a supplier or switch to walk-in.'**
  String get purchaseBillMgmtSelectSupplierMessage;

  /// No description provided for @purchaseBillMgmtEnterSupplierNameMessage.
  ///
  /// In en, this message translates to:
  /// **'Please enter a supplier name.'**
  String get purchaseBillMgmtEnterSupplierNameMessage;

  /// No description provided for @purchaseBillMgmtAddAtLeastOneItemMessage.
  ///
  /// In en, this message translates to:
  /// **'Add at least one item.'**
  String get purchaseBillMgmtAddAtLeastOneItemMessage;

  /// No description provided for @purchaseBillMgmtUpdatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Purchase bill updated!'**
  String get purchaseBillMgmtUpdatedMessage;

  /// No description provided for @purchaseBillMgmtCreatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Purchase bill created!'**
  String get purchaseBillMgmtCreatedMessage;

  /// No description provided for @purchaseBillMgmtDraftSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Draft saved — stock not updated'**
  String get purchaseBillMgmtDraftSavedMessage;

  /// No description provided for @purchaseBillMgmtSaveErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Error saving purchase bill: {error}'**
  String purchaseBillMgmtSaveErrorMessage(String error);

  /// No description provided for @purchaseBillMgmtEnterNameMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get purchaseBillMgmtEnterNameMessage;

  /// No description provided for @purchaseBillMgmtAddCustomItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Custom Item'**
  String get purchaseBillMgmtAddCustomItemTitle;

  /// No description provided for @purchaseBillMgmtDescriptionOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get purchaseBillMgmtDescriptionOptionalLabel;

  /// No description provided for @purchaseBillMgmtQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get purchaseBillMgmtQuantityLabel;

  /// No description provided for @purchaseBillMgmtCostPerUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost/unit'**
  String get purchaseBillMgmtCostPerUnitLabel;

  /// No description provided for @purchaseBillMgmtCostIncludesTaxLabel.
  ///
  /// In en, this message translates to:
  /// **'Cost/unit includes tax'**
  String get purchaseBillMgmtCostIncludesTaxLabel;

  /// No description provided for @purchaseBillMgmtEnterItemNameMessage.
  ///
  /// In en, this message translates to:
  /// **'Enter an item name'**
  String get purchaseBillMgmtEnterItemNameMessage;

  /// No description provided for @purchaseBillMgmtInvalidValueMessage.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get purchaseBillMgmtInvalidValueMessage;

  /// No description provided for @purchaseBillMgmtEditItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Item'**
  String get purchaseBillMgmtEditItemTitle;

  /// No description provided for @purchaseBillMgmtEditItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get purchaseBillMgmtEditItemTooltip;

  /// No description provided for @purchaseBillMgmtRemoveItemTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove item'**
  String get purchaseBillMgmtRemoveItemTooltip;

  /// No description provided for @purchaseBillMgmtNoItemsAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'No items added yet'**
  String get purchaseBillMgmtNoItemsAddedMessage;

  /// No description provided for @purchaseBillMgmtLastCostLabel.
  ///
  /// In en, this message translates to:
  /// **'Last cost: {amount}'**
  String purchaseBillMgmtLastCostLabel(String amount);

  /// No description provided for @purchaseBillMgmtSearchProductsHint.
  ///
  /// In en, this message translates to:
  /// **'Search products to add...'**
  String get purchaseBillMgmtSearchProductsHint;

  /// No description provided for @purchaseBillMgmtCustomBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get purchaseBillMgmtCustomBadgeLabel;

  /// No description provided for @purchaseBillMgmtQtyDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get purchaseBillMgmtQtyDetailLabel;

  /// No description provided for @purchaseBillMgmtUnitCostDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit Cost'**
  String get purchaseBillMgmtUnitCostDetailLabel;

  /// No description provided for @purchaseBillMgmtTaxInclusiveLabel.
  ///
  /// In en, this message translates to:
  /// **'{rate}% Inclusive'**
  String purchaseBillMgmtTaxInclusiveLabel(String rate);

  /// No description provided for @purchaseBillMgmtNetCostDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Net Cost'**
  String get purchaseBillMgmtNetCostDetailLabel;

  /// No description provided for @purchaseBillMgmtEditPurchaseBillTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Purchase Bill'**
  String get purchaseBillMgmtEditPurchaseBillTitle;

  /// No description provided for @purchaseBillMgmtUpdateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update this purchase bill'**
  String get purchaseBillMgmtUpdateSubtitle;

  /// No description provided for @purchaseBillMgmtCreateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new purchase bill for your supplier'**
  String get purchaseBillMgmtCreateSubtitle;

  /// No description provided for @purchaseBillMgmtSaveDraftButton.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get purchaseBillMgmtSaveDraftButton;

  /// No description provided for @purchaseBillMgmtSavePurchaseBillButton.
  ///
  /// In en, this message translates to:
  /// **'Save Purchase Bill'**
  String get purchaseBillMgmtSavePurchaseBillButton;

  /// No description provided for @purchaseBillMgmtSelectSupplierFromListMessage.
  ///
  /// In en, this message translates to:
  /// **'Select a supplier from the list'**
  String get purchaseBillMgmtSelectSupplierFromListMessage;

  /// No description provided for @purchaseBillMgmtSearchSupplierHint.
  ///
  /// In en, this message translates to:
  /// **'Search supplier'**
  String get purchaseBillMgmtSearchSupplierHint;

  /// No description provided for @purchaseBillMgmtColItem.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get purchaseBillMgmtColItem;

  /// No description provided for @purchaseBillMgmtColCost.
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get purchaseBillMgmtColCost;

  /// No description provided for @purchaseBillMgmtColTaxPercent.
  ///
  /// In en, this message translates to:
  /// **'Tax %'**
  String get purchaseBillMgmtColTaxPercent;

  /// No description provided for @purchaseBillMgmtPaymentRecordedMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment recorded.'**
  String get purchaseBillMgmtPaymentRecordedMessage;

  /// No description provided for @invoiceSettingsMetadataColumnsGridClassicNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Metadata columns print on A4 PDF templates only (not A5/A6 or thermal receipts).'**
  String get invoiceSettingsMetadataColumnsGridClassicNote;

  /// No description provided for @invoiceSettingsCustomFieldsPageSupportNote.
  ///
  /// In en, this message translates to:
  /// **'Custom fields print on every PDF template except thermal receipts.'**
  String get invoiceSettingsCustomFieldsPageSupportNote;

  /// No description provided for @docTypeCreditNote.
  ///
  /// In en, this message translates to:
  /// **'Credit Note'**
  String get docTypeCreditNote;

  /// No description provided for @docTypeDebitNote.
  ///
  /// In en, this message translates to:
  /// **'Debit Note'**
  String get docTypeDebitNote;

  /// No description provided for @returnScreenTitleReturnItems.
  ///
  /// In en, this message translates to:
  /// **'Return Items — {number}'**
  String returnScreenTitleReturnItems(String number);

  /// No description provided for @returnScreenTitleSalesReturn.
  ///
  /// In en, this message translates to:
  /// **'Credit Note (Sales Return) — {number}'**
  String returnScreenTitleSalesReturn(String number);

  /// No description provided for @returnSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items · {amount}'**
  String returnSelectedCount(int count, String amount);

  /// No description provided for @returnSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search product or HSN'**
  String get returnSearchHint;

  /// No description provided for @returnAllButton.
  ///
  /// In en, this message translates to:
  /// **'Return all'**
  String get returnAllButton;

  /// No description provided for @returnOnlySelectedChip.
  ///
  /// In en, this message translates to:
  /// **'Only selected'**
  String get returnOnlySelectedChip;

  /// No description provided for @returnColProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get returnColProduct;

  /// No description provided for @returnColSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get returnColSold;

  /// No description provided for @returnColReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returnColReturned;

  /// No description provided for @returnColLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get returnColLeft;

  /// No description provided for @returnColToStock.
  ///
  /// In en, this message translates to:
  /// **'To stock'**
  String get returnColToStock;

  /// No description provided for @returnDetailsSection.
  ///
  /// In en, this message translates to:
  /// **'Totals, reason & settlement'**
  String get returnDetailsSection;

  /// No description provided for @returnDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this return?'**
  String get returnDiscardTitle;

  /// No description provided for @returnDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'The quantities you entered will be lost.'**
  String get returnDiscardBody;

  /// No description provided for @returnVoidNoteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Void this note'**
  String get returnVoidNoteTooltip;

  /// No description provided for @returnCustomerLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer: {name}'**
  String returnCustomerLabel(String name);

  /// No description provided for @returnLineSold.
  ///
  /// In en, this message translates to:
  /// **'Sold {qty}'**
  String returnLineSold(String qty);

  /// No description provided for @returnLineReturned.
  ///
  /// In en, this message translates to:
  /// **'returned {qty}'**
  String returnLineReturned(String qty);

  /// No description provided for @returnLineLeft.
  ///
  /// In en, this message translates to:
  /// **'left {qty}'**
  String returnLineLeft(String qty);

  /// No description provided for @returnFieldReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get returnFieldReturn;

  /// No description provided for @returnToStockTooltip.
  ///
  /// In en, this message translates to:
  /// **'Return to stock'**
  String get returnToStockTooltip;

  /// No description provided for @returnSubtotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Return subtotal'**
  String get returnSubtotalLabel;

  /// No description provided for @returnTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit note total'**
  String get returnTotalLabel;

  /// No description provided for @returnReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get returnReasonLabel;

  /// No description provided for @returnReasonNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason note (optional)'**
  String get returnReasonNoteLabel;

  /// No description provided for @returnReasonDamaged.
  ///
  /// In en, this message translates to:
  /// **'Damaged / defective'**
  String get returnReasonDamaged;

  /// No description provided for @returnReasonWrongItem.
  ///
  /// In en, this message translates to:
  /// **'Wrong item delivered'**
  String get returnReasonWrongItem;

  /// No description provided for @returnReasonNotRequired.
  ///
  /// In en, this message translates to:
  /// **'Not required'**
  String get returnReasonNotRequired;

  /// No description provided for @returnReasonQualityIssue.
  ///
  /// In en, this message translates to:
  /// **'Quality issue'**
  String get returnReasonQualityIssue;

  /// No description provided for @returnReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get returnReasonOther;

  /// No description provided for @returnReasonPriceRevision.
  ///
  /// In en, this message translates to:
  /// **'Price revision'**
  String get returnReasonPriceRevision;

  /// No description provided for @returnReasonGoodsReturned.
  ///
  /// In en, this message translates to:
  /// **'Goods returned'**
  String get returnReasonGoodsReturned;

  /// No description provided for @returnReasonBillingCorrection.
  ///
  /// In en, this message translates to:
  /// **'Billing correction'**
  String get returnReasonBillingCorrection;

  /// No description provided for @returnReasonGoodwill.
  ///
  /// In en, this message translates to:
  /// **'Goodwill / discount'**
  String get returnReasonGoodwill;

  /// No description provided for @returnSettlementLabel.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get returnSettlementLabel;

  /// No description provided for @returnSettlementReduceInvoice.
  ///
  /// In en, this message translates to:
  /// **'Reduce invoice balance (owes {amount})'**
  String returnSettlementReduceInvoice(String amount);

  /// No description provided for @returnSettlementRefundNow.
  ///
  /// In en, this message translates to:
  /// **'Refund now'**
  String get returnSettlementRefundNow;

  /// No description provided for @returnSettlementRefundCash.
  ///
  /// In en, this message translates to:
  /// **'Refund now (cash)'**
  String get returnSettlementRefundCash;

  /// No description provided for @returnSettlementKeepCredit.
  ///
  /// In en, this message translates to:
  /// **'Keep as customer credit'**
  String get returnSettlementKeepCredit;

  /// No description provided for @returnRefundMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Refund method'**
  String get returnRefundMethodLabel;

  /// No description provided for @returnValidationNoQty.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity for at least one line.'**
  String get returnValidationNoQty;

  /// No description provided for @returnValidationMaxQty.
  ///
  /// In en, this message translates to:
  /// **'{product}: cannot return more than {qty}.'**
  String returnValidationMaxQty(String product, String qty);

  /// No description provided for @returnCreatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Credit note created for {amount}.'**
  String returnCreatedMessage(String amount);

  /// No description provided for @returnCreateError.
  ///
  /// In en, this message translates to:
  /// **'Could not create credit note: {error}'**
  String returnCreateError(String error);

  /// No description provided for @returnPrintVoucher.
  ///
  /// In en, this message translates to:
  /// **'Refund voucher'**
  String get returnPrintVoucher;

  /// No description provided for @returnsBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'New: Product returns'**
  String get returnsBannerTitle;

  /// No description provided for @returnsBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use “Return Items” in an invoice\'s menu to take goods back, refund the customer or keep it as credit. Advanced Credit / Debit Notes can be turned on in Settings → Accessibility.'**
  String get returnsBannerSubtitle;

  /// No description provided for @returnNotePdfTooltip.
  ///
  /// In en, this message translates to:
  /// **'Note PDF'**
  String get returnNotePdfTooltip;

  /// No description provided for @actionPrintRefundVoucher.
  ///
  /// In en, this message translates to:
  /// **'Refund vouchers'**
  String get actionPrintRefundVoucher;

  /// No description provided for @returnNoRefundsMessage.
  ///
  /// In en, this message translates to:
  /// **'No refunds recorded for this credit note'**
  String get returnNoRefundsMessage;

  /// No description provided for @returnPickRefundTitle.
  ///
  /// In en, this message translates to:
  /// **'Refund vouchers'**
  String get returnPickRefundTitle;

  /// No description provided for @returnCreateButton.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get returnCreateButton;

  /// No description provided for @returnAgainstInvoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Against invoice # (optional)'**
  String get returnAgainstInvoiceLabel;

  /// No description provided for @returnAgainstReceiptLabel.
  ///
  /// In en, this message translates to:
  /// **'Against receipt #'**
  String get returnAgainstReceiptLabel;

  /// No description provided for @returnApplyCreditAction.
  ///
  /// In en, this message translates to:
  /// **'Apply {amount} credit'**
  String returnApplyCreditAction(String amount);

  /// No description provided for @returnCreditAppliedMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer credit applied.'**
  String get returnCreditAppliedMessage;

  /// No description provided for @returnNotesSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit / Debit Notes'**
  String get returnNotesSectionTitle;

  /// No description provided for @returnCreditFromNote.
  ///
  /// In en, this message translates to:
  /// **'From Credit Note #{note}: {amount}'**
  String returnCreditFromNote(String note, String amount);

  /// No description provided for @returnCreditFromNoteAgainst.
  ///
  /// In en, this message translates to:
  /// **'From Credit Note #{note} (against #{invoice}): {amount}'**
  String returnCreditFromNoteAgainst(
      String note, String invoice, String amount);

  /// No description provided for @returnAgainstInvoiceShort.
  ///
  /// In en, this message translates to:
  /// **'Against #{number}'**
  String returnAgainstInvoiceShort(String number);

  /// No description provided for @returnAgainstInvoiceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{number} not found for this customer'**
  String returnAgainstInvoiceNotFound(String number);

  /// No description provided for @returnPickInvoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Select invoice'**
  String get returnPickInvoiceTitle;

  /// No description provided for @returnPickInvoiceSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search invoice number'**
  String get returnPickInvoiceSearchHint;

  /// No description provided for @returnPickInvoiceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No invoices for this customer'**
  String get returnPickInvoiceEmpty;

  /// No description provided for @returnSelectCustomerFirst.
  ///
  /// In en, this message translates to:
  /// **'Select a customer first'**
  String get returnSelectCustomerFirst;

  /// No description provided for @productFormDuplicateTitle.
  ///
  /// In en, this message translates to:
  /// **'Product already exists'**
  String get productFormDuplicateTitle;

  /// No description provided for @productFormDuplicateMessage.
  ///
  /// In en, this message translates to:
  /// **'A product named \"{name}\" already exists. Create another one anyway?'**
  String productFormDuplicateMessage(String name);

  /// No description provided for @productFormCreateAnywayButton.
  ///
  /// In en, this message translates to:
  /// **'Create anyway'**
  String get productFormCreateAnywayButton;

  /// No description provided for @productFormNewProductButton.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get productFormNewProductButton;

  /// No description provided for @productFormPurchaseStockHelper.
  ///
  /// In en, this message translates to:
  /// **'Opening stock. Finalizing this purchase bill adds the purchased quantity on top.'**
  String get productFormPurchaseStockHelper;

  /// No description provided for @invoiceDraftBadge.
  ///
  /// In en, this message translates to:
  /// **'DRAFT'**
  String get invoiceDraftBadge;

  /// No description provided for @createInvoiceStockShortTitle.
  ///
  /// In en, this message translates to:
  /// **'Not enough stock'**
  String get createInvoiceStockShortTitle;

  /// No description provided for @createInvoiceStockShortMessage.
  ///
  /// In en, this message translates to:
  /// **'Some items have less stock than this invoice needs:'**
  String get createInvoiceStockShortMessage;

  /// No description provided for @createInvoiceStockShortLine.
  ///
  /// In en, this message translates to:
  /// **'{product}: in stock {available}, on invoice {needed} (short by {short})'**
  String createInvoiceStockShortLine(
      String product, String available, String needed, String short);

  /// No description provided for @createInvoiceStockShortFooter.
  ///
  /// In en, this message translates to:
  /// **'If you save, stock will go below zero.'**
  String get createInvoiceStockShortFooter;

  /// No description provided for @createInvoiceGoBackButton.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get createInvoiceGoBackButton;

  /// No description provided for @createInvoiceSaveAnywayButton.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get createInvoiceSaveAnywayButton;

  /// No description provided for @createInvoiceSaveDraftButton.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get createInvoiceSaveDraftButton;

  /// No description provided for @createInvoiceDraftSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get createInvoiceDraftSavedMessage;

  /// No description provided for @createInvoiceFinalizeButton.
  ///
  /// In en, this message translates to:
  /// **'Finalize {type}'**
  String createInvoiceFinalizeButton(String type);

  /// No description provided for @createInvoiceFinalizedMessage.
  ///
  /// In en, this message translates to:
  /// **'Finalized — {type} #{number}'**
  String createInvoiceFinalizedMessage(String type, String number);

  /// No description provided for @createInvoiceDraftPrintTooltip.
  ///
  /// In en, this message translates to:
  /// **'Finalize the draft to get an invoice number before printing'**
  String get createInvoiceDraftPrintTooltip;

  /// No description provided for @createInvoiceLockedByCreditNotes.
  ///
  /// In en, this message translates to:
  /// **'This invoice has credit notes, so customer, items, extra costs, discount and tax are locked. Void the credit notes to change them.'**
  String get createInvoiceLockedByCreditNotes;

  /// No description provided for @returnNothingLeft.
  ///
  /// In en, this message translates to:
  /// **'Everything on invoice #{number} has already been returned.'**
  String returnNothingLeft(String number);

  /// No description provided for @invoiceMgmtDebitNoteRestoreBlocked.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{number} is declined or in trash, so this note can\'t be restored.'**
  String invoiceMgmtDebitNoteRestoreBlocked(String number);

  /// No description provided for @invoiceMgmtHasCreditNotesMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{number} has credit or debit notes. Void its credit notes and trash its debit notes first.'**
  String invoiceMgmtHasCreditNotesMessage(String number);

  /// No description provided for @invoiceMgmtDeclineHasCreditNotesMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{number} has credit or debit notes. Void its credit notes and trash its debit notes before declining.'**
  String invoiceMgmtDeclineHasCreditNotesMessage(String number);

  /// No description provided for @invoiceMgmtHasDraftNotesMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{number} has a draft credit or debit note. Finalize or trash it from the Credit Notes / Debit Notes tab first.'**
  String invoiceMgmtHasDraftNotesMessage(String number);

  /// No description provided for @createInvoiceFinalizeDateTitle.
  ///
  /// In en, this message translates to:
  /// **'Use today\'s date?'**
  String get createInvoiceFinalizeDateTitle;

  /// No description provided for @createInvoiceFinalizeDateMessage.
  ///
  /// In en, this message translates to:
  /// **'This draft is dated {date}. Invoice numbers should follow date order, so finalizing usually takes today\'s date.'**
  String createInvoiceFinalizeDateMessage(String date);

  /// No description provided for @createInvoiceFinalizeKeepDateButton.
  ///
  /// In en, this message translates to:
  /// **'Keep {date}'**
  String createInvoiceFinalizeKeepDateButton(String date);

  /// No description provided for @createInvoiceFinalizeUseTodayButton.
  ///
  /// In en, this message translates to:
  /// **'Use today'**
  String get createInvoiceFinalizeUseTodayButton;

  /// No description provided for @returnGstAgainstInvoiceWarning.
  ///
  /// In en, this message translates to:
  /// **'GST: a note for a registered customer should reference the original invoice'**
  String get returnGstAgainstInvoiceWarning;

  /// No description provided for @returnAgainstInvoiceFull.
  ///
  /// In en, this message translates to:
  /// **'Against Invoice #{number}'**
  String returnAgainstInvoiceFull(String number);

  /// No description provided for @returnAgainstReceiptFull.
  ///
  /// In en, this message translates to:
  /// **'Against Receipt #{number}'**
  String returnAgainstReceiptFull(String number);

  /// No description provided for @returnCopyInvoiceNumberTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy invoice number'**
  String get returnCopyInvoiceNumberTooltip;

  /// No description provided for @returnInvoiceNumberCopiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice number copied'**
  String get returnInvoiceNumberCopiedMessage;

  /// No description provided for @returnCopyNoteNumberTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy note number'**
  String get returnCopyNoteNumberTooltip;

  /// No description provided for @returnNoteNumberCopiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Note number copied'**
  String get returnNoteNumberCopiedMessage;

  /// No description provided for @returnBadgeCreditNote.
  ///
  /// In en, this message translates to:
  /// **'CN −{amount}'**
  String returnBadgeCreditNote(String amount);

  /// No description provided for @returnBadgeDebitNote.
  ///
  /// In en, this message translates to:
  /// **'DN +{amount}'**
  String returnBadgeDebitNote(String amount);

  /// No description provided for @returnSettledCustomerCredit.
  ///
  /// In en, this message translates to:
  /// **'Kept as customer credit'**
  String get returnSettledCustomerCredit;

  /// No description provided for @returnSettledRefund.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get returnSettledRefund;

  /// No description provided for @returnSettledReduceInvoice.
  ///
  /// In en, this message translates to:
  /// **'Reduced this invoice\'s balance'**
  String get returnSettledReduceInvoice;

  /// No description provided for @returnApplyCreditToInvoiceLabel.
  ///
  /// In en, this message translates to:
  /// **'Apply customer credit to this invoice'**
  String get returnApplyCreditToInvoiceLabel;

  /// No description provided for @returnCreditAvailableLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit available: {amount}'**
  String returnCreditAvailableLabel(String amount);

  /// No description provided for @returnApplyCustomerCreditAction.
  ///
  /// In en, this message translates to:
  /// **'Apply customer credit'**
  String get returnApplyCustomerCreditAction;

  /// No description provided for @returnNoCustomerCreditMessage.
  ///
  /// In en, this message translates to:
  /// **'This customer has no credit available.'**
  String get returnNoCustomerCreditMessage;

  /// No description provided for @returnApplyCreditConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Apply {amount} of this customer\'s credit to {number}?'**
  String returnApplyCreditConfirmBody(String amount, String number);

  /// No description provided for @returnCreditApplyErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Could not apply credit: {error}'**
  String returnCreditApplyErrorMessage(String error);

  /// No description provided for @refundDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Refund — {number}'**
  String refundDialogTitle(String number);

  /// No description provided for @refundAvailableCredit.
  ///
  /// In en, this message translates to:
  /// **'Available credit: {amount}'**
  String refundAvailableCredit(String amount);

  /// No description provided for @refundAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get refundAmountLabel;

  /// No description provided for @refundMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get refundMethodLabel;

  /// No description provided for @refundNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get refundNotesLabel;

  /// No description provided for @refundRecordButton.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get refundRecordButton;

  /// No description provided for @refundValidationRange.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount between 0 and {max}.'**
  String refundValidationRange(String max);

  /// No description provided for @refundRecordedMessage.
  ///
  /// In en, this message translates to:
  /// **'Refund of {amount} recorded.'**
  String refundRecordedMessage(String amount);

  /// No description provided for @refundRecordError.
  ///
  /// In en, this message translates to:
  /// **'Could not record refund: {error}'**
  String refundRecordError(String error);

  /// No description provided for @returnsSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit / Debit Notes (advanced)'**
  String get returnsSettingTitle;

  /// No description provided for @returnsSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds Credit Notes and Debit Notes screens, debit notes, standalone notes and number prefixes. Returns are always available from the invoice menu.'**
  String get returnsSettingSubtitle;

  /// No description provided for @creditNotePrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit note prefix'**
  String get creditNotePrefixLabel;

  /// No description provided for @debitNotePrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Debit note prefix'**
  String get debitNotePrefixLabel;

  /// No description provided for @quotationPrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Quotation prefix'**
  String get quotationPrefixLabel;

  /// No description provided for @receiptPrefixLabel.
  ///
  /// In en, this message translates to:
  /// **'Receipt prefix'**
  String get receiptPrefixLabel;

  /// No description provided for @prefixSameAsInvoiceHelper.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the invoice prefix'**
  String get prefixSameAsInvoiceHelper;

  /// No description provided for @actionReturnItems.
  ///
  /// In en, this message translates to:
  /// **'Return Items'**
  String get actionReturnItems;

  /// No description provided for @actionCreateDebitNote.
  ///
  /// In en, this message translates to:
  /// **'Create Debit Note'**
  String get actionCreateDebitNote;

  /// No description provided for @actionCreateCreditNoteSalesReturn.
  ///
  /// In en, this message translates to:
  /// **'Create Credit Note (Sales Return)'**
  String get actionCreateCreditNoteSalesReturn;

  /// No description provided for @actionRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get actionRefund;

  /// No description provided for @actionCancelVoid.
  ///
  /// In en, this message translates to:
  /// **'Cancel / Void'**
  String get actionCancelVoid;

  /// No description provided for @voidCreditNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel this credit note?'**
  String get voidCreditNoteTitle;

  /// No description provided for @voidCreditNoteBody.
  ///
  /// In en, this message translates to:
  /// **'Reverses the restock and settlement for {number} and moves it to trash. Blocked if any of its credit was already applied to an invoice or refunded.'**
  String voidCreditNoteBody(String number);

  /// No description provided for @voidCreditNoteKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get voidCreditNoteKeep;

  /// No description provided for @creditNoteCancelledMessage.
  ///
  /// In en, this message translates to:
  /// **'Credit note cancelled.'**
  String get creditNoteCancelledMessage;

  /// No description provided for @creditNoteCancelError.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel: {error}'**
  String creditNoteCancelError(String error);

  /// No description provided for @invoiceMgmtCancelVoidAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel / Void'**
  String get invoiceMgmtCancelVoidAction;

  /// No description provided for @invoiceMgmtDeclineReturnStockLabel.
  ///
  /// In en, this message translates to:
  /// **'Return all items to stock'**
  String get invoiceMgmtDeclineReturnStockLabel;

  /// No description provided for @invoiceMgmtDeclineReturnStockHint.
  ///
  /// In en, this message translates to:
  /// **'Untick if the goods didn\'t come back (damaged, used or kept).'**
  String get invoiceMgmtDeclineReturnStockHint;

  /// No description provided for @invoiceMgmtDeclinedNoStockMessage.
  ///
  /// In en, this message translates to:
  /// **'Sale cancelled (void). Stock unchanged.'**
  String get invoiceMgmtDeclinedNoStockMessage;

  /// No description provided for @invoiceMgmtTrashNoStockHint.
  ///
  /// In en, this message translates to:
  /// **'Trash doesn\'t return stock. To cancel a sale, use Cancel / Void.'**
  String get invoiceMgmtTrashNoStockHint;

  /// No description provided for @amountSeparatorLabel.
  ///
  /// In en, this message translates to:
  /// **'Number format'**
  String get amountSeparatorLabel;

  /// No description provided for @amountSeparatorNoneLabel.
  ///
  /// In en, this message translates to:
  /// **'No separator  (1234567.89)'**
  String get amountSeparatorNoneLabel;

  /// No description provided for @amountSeparatorInternationalLabel.
  ///
  /// In en, this message translates to:
  /// **'International  (1,234,567.89)'**
  String get amountSeparatorInternationalLabel;

  /// No description provided for @amountSeparatorIndianLabel.
  ///
  /// In en, this message translates to:
  /// **'Indian  (12,34,567.89)'**
  String get amountSeparatorIndianLabel;

  /// No description provided for @customizationQuoteBadge.
  ///
  /// In en, this message translates to:
  /// **'Get a quote'**
  String get customizationQuoteBadge;

  /// No description provided for @contactMailUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'No mail app found. Write to us at {email}.'**
  String contactMailUnavailableMessage(String email);

  /// No description provided for @aboutContactTitle.
  ///
  /// In en, this message translates to:
  /// **'CONTACT'**
  String get aboutContactTitle;

  /// No description provided for @aboutContactSupportLabel.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get aboutContactSupportLabel;

  /// No description provided for @aboutContactInfoLabel.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get aboutContactInfoLabel;

  /// No description provided for @aboutContactBusinessLabel.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get aboutContactBusinessLabel;

  /// No description provided for @aboutOpenSourceLicensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Open-source licenses'**
  String get aboutOpenSourceLicensesTitle;

  /// No description provided for @aboutOpenSourceLicensesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notices for the software and fonts CrizaVoise is built on'**
  String get aboutOpenSourceLicensesSubtitle;

  /// No description provided for @aboutPackageLicensesButton.
  ///
  /// In en, this message translates to:
  /// **'Flutter package licenses'**
  String get aboutPackageLicensesButton;

  /// No description provided for @aboutRightsReserved.
  ///
  /// In en, this message translates to:
  /// **'© {year} {maker}. Open source under the GNU AGPL-3.0.'**
  String aboutRightsReserved(int year, String maker);

  /// No description provided for @aboutLicensesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the notices. Please reinstall CrizaVoise.'**
  String get aboutLicensesLoadError;

  /// No description provided for @imageImportLogoHint.
  ///
  /// In en, this message translates to:
  /// **'Any size works — we resize it for you.\nBest: square PNG with a transparent background, at least 600 × 600 px.'**
  String get imageImportLogoHint;

  /// No description provided for @imageImportSignatureHint.
  ///
  /// In en, this message translates to:
  /// **'Any size works — we resize it for you. Best: PNG with a transparent background and dark ink, about 600 × 200 px.'**
  String get imageImportSignatureHint;

  /// No description provided for @imageImportWatermarkHint.
  ///
  /// In en, this message translates to:
  /// **'Any size works — we resize it for you. Best: a light PNG with a transparent background, at least 1200 px wide.'**
  String get imageImportWatermarkHint;

  /// No description provided for @imageImportAddedMessage.
  ///
  /// In en, this message translates to:
  /// **'Image added.'**
  String get imageImportAddedMessage;

  /// No description provided for @imageImportResizedMessage.
  ///
  /// In en, this message translates to:
  /// **'Image added — resized from {from} to {to} px so it prints sharp and keeps the app fast.'**
  String imageImportResizedMessage(String from, String to);

  /// No description provided for @imageImportTooSmallMessage.
  ///
  /// In en, this message translates to:
  /// **'Image added, but it is only {size} px and may look blurry when printed. For best results use at least {min} px.'**
  String imageImportTooSmallMessage(String size, String min);

  /// No description provided for @imageImportUnreadableMessage.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read this image. Please choose a PNG or JPG file.'**
  String get imageImportUnreadableMessage;

  /// No description provided for @imageImportFileTooLargeMessage.
  ///
  /// In en, this message translates to:
  /// **'This file is larger than {max} MB. Please choose a smaller image.'**
  String imageImportFileTooLargeMessage(String max);

  /// No description provided for @customNumbersSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom invoice numbers'**
  String get customNumbersSettingTitle;

  /// No description provided for @customNumbersSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice numbers are automatic. Allow typing your own number, for example to match a paper bill book or an existing series.'**
  String get customNumbersSettingSubtitle;

  /// No description provided for @customNumbersAccessOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get customNumbersAccessOff;

  /// No description provided for @customNumbersAccessAdmins.
  ///
  /// In en, this message translates to:
  /// **'Admins only'**
  String get customNumbersAccessAdmins;

  /// No description provided for @customNumbersAccessEveryone.
  ///
  /// In en, this message translates to:
  /// **'Admins and staff'**
  String get customNumbersAccessEveryone;

  /// No description provided for @customNumbersSafeguards.
  ///
  /// In en, this message translates to:
  /// **'Safeguards: numbers must be unique and use up to 16 letters, digits, \"-\" or \"/\" (GST rule). Changing the number of an existing invoice is admin-only and needs a reason and your password. Every change is recorded.'**
  String get customNumbersSafeguards;

  /// No description provided for @invoiceNumberEditTooltip.
  ///
  /// In en, this message translates to:
  /// **'Type your own number'**
  String get invoiceNumberEditTooltip;

  /// No description provided for @invoiceNumberDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Invoice number'**
  String get invoiceNumberDialogTitle;

  /// No description provided for @invoiceNumberAutoLabel.
  ///
  /// In en, this message translates to:
  /// **'Automatic number: {number}'**
  String invoiceNumberAutoLabel(String number);

  /// No description provided for @invoiceNumberCustomFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Your number'**
  String get invoiceNumberCustomFieldLabel;

  /// No description provided for @invoiceNumberFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Letters, numbers, - or /'**
  String get invoiceNumberFieldHint;

  /// No description provided for @invoiceNumberUseAutoAction.
  ///
  /// In en, this message translates to:
  /// **'Use automatic'**
  String get invoiceNumberUseAutoAction;

  /// No description provided for @invoiceNumberUseThisAction.
  ///
  /// In en, this message translates to:
  /// **'Use this number'**
  String get invoiceNumberUseThisAction;

  /// No description provided for @invoiceNumberManualBadge.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get invoiceNumberManualBadge;

  /// No description provided for @invoiceNumberIssueEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a number.'**
  String get invoiceNumberIssueEmpty;

  /// No description provided for @invoiceNumberIssueInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use only letters, numbers, \"-\" or \"/\".'**
  String get invoiceNumberIssueInvalid;

  /// No description provided for @invoiceNumberIssueTooLong.
  ///
  /// In en, this message translates to:
  /// **'Too long — with the prefix it must be 16 characters or fewer (GST rule).'**
  String get invoiceNumberIssueTooLong;

  /// No description provided for @invoiceNumberIssueDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This number is already used. Each number must be unique.'**
  String get invoiceNumberIssueDuplicate;

  /// No description provided for @invoiceNumberChangeAction.
  ///
  /// In en, this message translates to:
  /// **'Change invoice number'**
  String get invoiceNumberChangeAction;

  /// No description provided for @invoiceNumberChangeWarning.
  ///
  /// In en, this message translates to:
  /// **'Only change a number to fix a mistake or to match your paper records. The change is recorded with your name and reason.'**
  String get invoiceNumberChangeWarning;

  /// No description provided for @invoiceNumberCurrentLabel.
  ///
  /// In en, this message translates to:
  /// **'Current number: {number}'**
  String invoiceNumberCurrentLabel(String number);

  /// No description provided for @invoiceNumberNewLabel.
  ///
  /// In en, this message translates to:
  /// **'New number'**
  String get invoiceNumberNewLabel;

  /// No description provided for @invoiceNumberReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (required)'**
  String get invoiceNumberReasonLabel;

  /// No description provided for @invoiceNumberPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get invoiceNumberPasswordLabel;

  /// No description provided for @invoiceNumberReasonMissing.
  ///
  /// In en, this message translates to:
  /// **'Please write a short reason.'**
  String get invoiceNumberReasonMissing;

  /// No description provided for @invoiceNumberPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong password.'**
  String get invoiceNumberPasswordWrong;

  /// No description provided for @invoiceNumberNoPermission.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to change invoice numbers.'**
  String get invoiceNumberNoPermission;

  /// No description provided for @invoiceNumberChangedMessage.
  ///
  /// In en, this message translates to:
  /// **'Invoice number changed to {number}.'**
  String invoiceNumberChangedMessage(String number);

  /// No description provided for @invoiceNumberHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Change history'**
  String get invoiceNumberHistoryTitle;

  /// No description provided for @invoiceNumberHistoryEntry.
  ///
  /// In en, this message translates to:
  /// **'{oldNumber} → {newNumber} · {user} · {date}'**
  String invoiceNumberHistoryEntry(
      String oldNumber, String newNumber, String user, String date);

  /// No description provided for @invoiceNumberHistoryNone.
  ///
  /// In en, this message translates to:
  /// **'No changes yet.'**
  String get invoiceNumberHistoryNone;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get termsTitle;

  /// No description provided for @termsIntro.
  ///
  /// In en, this message translates to:
  /// **'Please read and accept the Terms of Use and Privacy Policy. The key points, in plain words:'**
  String get termsIntro;

  /// No description provided for @termsPointYourBusiness.
  ///
  /// In en, this message translates to:
  /// **'CrizaVoise is a tool. You are responsible for your invoices, amounts, tax (GST) and following the law.'**
  String get termsPointYourBusiness;

  /// No description provided for @termsPointCheckDocuments.
  ///
  /// In en, this message translates to:
  /// **'Check every invoice before you give it to a customer.'**
  String get termsPointCheckDocuments;

  /// No description provided for @termsPointBackups.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this device. Take regular backups — we cannot recover lost data.'**
  String get termsPointBackups;

  /// No description provided for @termsPointNoWarranty.
  ///
  /// In en, this message translates to:
  /// **'The software is provided \"as is\", without guarantees. Criza Labs is not liable for financial loss, data loss, tax penalties or crashes.'**
  String get termsPointNoWarranty;

  /// No description provided for @termsPointPricing.
  ///
  /// In en, this message translates to:
  /// **'Free for 30 days, then a paid licence (6 months, 1 year or lifetime) to keep creating documents. Payments are non-refundable. Your data is never locked: viewing, printing and export always work.'**
  String get termsPointPricing;

  /// No description provided for @termsPointPrivacy.
  ///
  /// In en, this message translates to:
  /// **'We do not collect, see or sell your business data. No tracking, no ads.'**
  String get termsPointPrivacy;

  /// No description provided for @termsPointTalkFirst.
  ///
  /// In en, this message translates to:
  /// **'If something goes wrong, write to us first at info@criza.dev and give us 30 days to fix it.'**
  String get termsPointTalkFirst;

  /// No description provided for @termsReadTerms.
  ///
  /// In en, this message translates to:
  /// **'Read Terms of Use'**
  String get termsReadTerms;

  /// No description provided for @termsReadPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Read Privacy Policy'**
  String get termsReadPrivacy;

  /// No description provided for @termsAgreeCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I have read and agree to the Terms of Use and Privacy Policy'**
  String get termsAgreeCheckbox;

  /// No description provided for @termsContinueButton.
  ///
  /// In en, this message translates to:
  /// **'Agree and continue'**
  String get termsContinueButton;

  /// No description provided for @termsOfUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termsOfUseTitle;

  /// No description provided for @privacyPolicyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicyTitle;

  /// No description provided for @productQuickCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick code'**
  String get productQuickCodeLabel;

  /// No description provided for @productQuickCodeHelper.
  ///
  /// In en, this message translates to:
  /// **'Short code to find this item fast when billing — e.g. R5 or 101'**
  String get productQuickCodeHelper;

  /// No description provided for @productQuickCodeSuggest.
  ///
  /// In en, this message translates to:
  /// **'Suggest a code'**
  String get productQuickCodeSuggest;

  /// No description provided for @productQuickCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use up to 12 letters, numbers or \"-\".'**
  String get productQuickCodeInvalid;

  /// No description provided for @productQuickCodeTaken.
  ///
  /// In en, this message translates to:
  /// **'This code is already used by another item.'**
  String get productQuickCodeTaken;

  /// No description provided for @productMgmtCsvDescQuickCode.
  ///
  /// In en, this message translates to:
  /// **'Optional short code for fast search (letters, numbers, -; unique). Codes already used by another item are skipped.'**
  String get productMgmtCsvDescQuickCode;

  /// No description provided for @productSearchByCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Name, quick code or HSN'**
  String get productSearchByCodeHint;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @reduceMotionTitle.
  ///
  /// In en, this message translates to:
  /// **'Reduce motion'**
  String get reduceMotionTitle;

  /// No description provided for @reduceMotionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn animations down to simple fades. Also follows your computer\'s setting.'**
  String get reduceMotionSubtitle;

  /// No description provided for @whatsAppShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share on WhatsApp'**
  String get whatsAppShareAction;

  /// No description provided for @whatsAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello {customer}, here is your invoice {number} for {amount} from {company}. Thank you for your business!'**
  String whatsAppMessage(
      String customer, String number, String amount, String company);

  /// No description provided for @whatsAppMessageUpi.
  ///
  /// In en, this message translates to:
  /// **'Pay by UPI: {upiId}'**
  String whatsAppMessageUpi(String upiId);

  /// No description provided for @whatsAppGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Send the invoice on WhatsApp'**
  String get whatsAppGuideTitle;

  /// No description provided for @whatsAppStepSaved.
  ///
  /// In en, this message translates to:
  /// **'The PDF is saved and shown in its folder.'**
  String get whatsAppStepSaved;

  /// No description provided for @whatsAppStepChatOpened.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp opened the customer\'s chat with a message ready.'**
  String get whatsAppStepChatOpened;

  /// No description provided for @whatsAppStepPickChat.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp opened — choose the customer (no phone number was saved).'**
  String get whatsAppStepPickChat;

  /// No description provided for @whatsAppStepDrag.
  ///
  /// In en, this message translates to:
  /// **'Drag the PDF from the folder into the chat.'**
  String get whatsAppStepDrag;

  /// No description provided for @whatsAppStepSend.
  ///
  /// In en, this message translates to:
  /// **'Press Send.'**
  String get whatsAppStepSend;

  /// No description provided for @whatsAppShowFile.
  ///
  /// In en, this message translates to:
  /// **'Show PDF again'**
  String get whatsAppShowFile;

  /// No description provided for @whatsAppDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get whatsAppDone;

  /// No description provided for @whatsAppShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t prepare the invoice for sharing. Please try again.'**
  String get whatsAppShareFailed;

  /// No description provided for @speakReadAloud.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get speakReadAloud;

  /// No description provided for @speakStop.
  ///
  /// In en, this message translates to:
  /// **'Stop reading'**
  String get speakStop;

  /// No description provided for @speakRupees.
  ///
  /// In en, this message translates to:
  /// **'rupees'**
  String get speakRupees;

  /// No description provided for @speakInvoiceIntro.
  ///
  /// In en, this message translates to:
  /// **'Invoice {number} for {customer}.'**
  String speakInvoiceIntro(String number, String customer);

  /// No description provided for @speakInvoiceTotal.
  ///
  /// In en, this message translates to:
  /// **'Total {amount} {currency}.'**
  String speakInvoiceTotal(String amount, String currency);

  /// No description provided for @speakInvoicePaid.
  ///
  /// In en, this message translates to:
  /// **'Fully paid.'**
  String get speakInvoicePaid;

  /// No description provided for @speakInvoicePartlyPaid.
  ///
  /// In en, this message translates to:
  /// **'{amount} still to pay.'**
  String speakInvoicePartlyPaid(String amount);

  /// No description provided for @speakInvoiceDue.
  ///
  /// In en, this message translates to:
  /// **'Due on {date}.'**
  String speakInvoiceDue(String date);

  /// No description provided for @rupeeSymbolLabel.
  ///
  /// In en, this message translates to:
  /// **'Rupee symbol on new documents'**
  String get rupeeSymbolLabel;

  /// No description provided for @rupeeSymbolHelp.
  ///
  /// In en, this message translates to:
  /// **'Existing invoices keep their symbol. Thermal receipts always print \"Rs.\" because receipt printers have no ₹ sign.'**
  String get rupeeSymbolHelp;

  /// No description provided for @actionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get actionCopy;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters for the password.'**
  String get authPasswordTooShort;

  /// No description provided for @authPasswordIsUsername.
  ///
  /// In en, this message translates to:
  /// **'The password can\'t be the same as the username.'**
  String get authPasswordIsUsername;

  /// No description provided for @authPasswordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords don\'t match.'**
  String get authPasswordsDontMatch;

  /// No description provided for @authUsernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get authUsernameLabel;

  /// No description provided for @authUsernameHelp.
  ///
  /// In en, this message translates to:
  /// **'You\'ll type this to sign in. Letters, numbers and . _ - @ (3–32 characters).'**
  String get authUsernameHelp;

  /// No description provided for @authUsernameRule.
  ///
  /// In en, this message translates to:
  /// **'Use 3–32 letters, numbers or . _ - @ for the username (no spaces).'**
  String get authUsernameRule;

  /// No description provided for @authUsernameTaken.
  ///
  /// In en, this message translates to:
  /// **'That username is already used in this company.'**
  String get authUsernameTaken;

  /// No description provided for @authPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters. A short sentence is easy to remember and hard to guess.'**
  String get authPasswordHelp;

  /// No description provided for @authConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Type the password again'**
  String get authConfirmPasswordLabel;

  /// No description provided for @authNewPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPasswordLabel;

  /// No description provided for @authSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get authSomethingWentWrong;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createAccountTitle;

  /// No description provided for @createAccountIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose the username and password you\'ll use to open CrizaVoise. You\'ll be the admin of this company.'**
  String get createAccountIntro;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountButton;

  /// No description provided for @createAccountPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your account stays on this computer. Nothing is sent online.'**
  String get createAccountPrivacyNote;

  /// No description provided for @recoveryCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Recovery code'**
  String get recoveryCodeTitle;

  /// No description provided for @recoveryCodeIntro.
  ///
  /// In en, this message translates to:
  /// **'If you ever forget your password, this code lets you set a new one. It\'s shown only now, so keep it somewhere safe.'**
  String get recoveryCodeIntro;

  /// No description provided for @recoveryCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Recovery code copied.'**
  String get recoveryCodeCopied;

  /// No description provided for @recoveryCodeSave.
  ///
  /// In en, this message translates to:
  /// **'Save as file'**
  String get recoveryCodeSave;

  /// No description provided for @recoveryCodeSavedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String recoveryCodeSavedTo(String path);

  /// No description provided for @recoveryCodeFileHelp.
  ///
  /// In en, this message translates to:
  /// **'Keep this file private. On the sign-in screen choose \"Forgot password?\" and enter this code to set a new password. Each code works once; a new one is shown after use.'**
  String get recoveryCodeFileHelp;

  /// No description provided for @recoveryCodeTipWrite.
  ///
  /// In en, this message translates to:
  /// **'Write it down, or save the file on a pen drive or phone.'**
  String get recoveryCodeTipWrite;

  /// No description provided for @recoveryCodeTipPrivate.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this code can reset your password, so keep it private.'**
  String get recoveryCodeTipPrivate;

  /// No description provided for @recoveryCodeTipOnce.
  ///
  /// In en, this message translates to:
  /// **'Each code works once. After using it you\'ll get a new one.'**
  String get recoveryCodeTipOnce;

  /// No description provided for @recoveryCodeConfirm.
  ///
  /// In en, this message translates to:
  /// **'I\'ve saved my recovery code'**
  String get recoveryCodeConfirm;

  /// No description provided for @recoveryCodeLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get recoveryCodeLater;

  /// No description provided for @forgotTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotTitle;

  /// No description provided for @forgotIntro.
  ///
  /// In en, this message translates to:
  /// **'No problem. Choose how you\'d like to get back in.'**
  String get forgotIntro;

  /// No description provided for @forgotIntroCompany.
  ///
  /// In en, this message translates to:
  /// **'No problem. Choose how you\'d like to get back in to {company}.'**
  String forgotIntroCompany(String company);

  /// No description provided for @forgotUseRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'Use my recovery code'**
  String get forgotUseRecoveryCode;

  /// No description provided for @forgotUseRecoveryCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'The code you saved when you created your account.'**
  String get forgotUseRecoveryCodeHelp;

  /// No description provided for @forgotAskSupport.
  ///
  /// In en, this message translates to:
  /// **'Get a code from Criza Labs'**
  String get forgotAskSupport;

  /// No description provided for @forgotAskSupportHelp.
  ///
  /// In en, this message translates to:
  /// **'If you lost your recovery code. We\'ll check it\'s you first.'**
  String get forgotAskSupportHelp;

  /// No description provided for @forgotAskAdmin.
  ///
  /// In en, this message translates to:
  /// **'Not the admin? Ask your admin to reset your password in Settings → Users.'**
  String get forgotAskAdmin;

  /// No description provided for @forgotBackToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get forgotBackToLogin;

  /// No description provided for @forgotRecoveryCodeIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your username and recovery code. Spaces, dashes and capitals don\'t matter.'**
  String get forgotRecoveryCodeIntro;

  /// No description provided for @forgotSupportIntro.
  ///
  /// In en, this message translates to:
  /// **'Email us this installation ID. After we confirm you own this business, we\'ll send a one-time code that works for about 3 days on this computer only.'**
  String get forgotSupportIntro;

  /// No description provided for @forgotEmailSupport.
  ///
  /// In en, this message translates to:
  /// **'Email support'**
  String get forgotEmailSupport;

  /// No description provided for @forgotSupportCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code from Criza Labs'**
  String get forgotSupportCodeLabel;

  /// No description provided for @forgotVerify.
  ///
  /// In en, this message translates to:
  /// **'Check code'**
  String get forgotVerify;

  /// No description provided for @forgotEnterUsernameAndCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your username and the code.'**
  String get forgotEnterUsernameAndCode;

  /// No description provided for @forgotCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'That username and code don\'t match, or the code has expired.'**
  String get forgotCodeInvalid;

  /// No description provided for @forgotNewPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password'**
  String get forgotNewPasswordTitle;

  /// No description provided for @forgotNewPasswordFor.
  ///
  /// In en, this message translates to:
  /// **'For {username}'**
  String forgotNewPasswordFor(String username);

  /// No description provided for @forgotSetPassword.
  ///
  /// In en, this message translates to:
  /// **'Save new password'**
  String get forgotSetPassword;

  /// No description provided for @forgotPasswordDone.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Sign in with your new password.'**
  String get forgotPasswordDone;

  /// No description provided for @forgotInstallationIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Installation ID'**
  String get forgotInstallationIdLabel;

  /// No description provided for @forgotInstallationIdCopied.
  ///
  /// In en, this message translates to:
  /// **'Installation ID copied.'**
  String get forgotInstallationIdCopied;

  /// No description provided for @loginSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to CrizaVoise'**
  String get loginSetupTitle;

  /// No description provided for @loginSetupBody.
  ///
  /// In en, this message translates to:
  /// **'First, create the account you\'ll sign in with. It takes a minute.'**
  String get loginSetupBody;

  /// No description provided for @loginForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// No description provided for @loginInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong username or password.'**
  String get loginInvalidCredentials;

  /// No description provided for @licenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Licence'**
  String get licenseTitle;

  /// No description provided for @licensePlanSixMonths.
  ///
  /// In en, this message translates to:
  /// **'6 months'**
  String get licensePlanSixMonths;

  /// No description provided for @licensePlanOneYear.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get licensePlanOneYear;

  /// No description provided for @licensePlanLifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get licensePlanLifetime;

  /// No description provided for @licensePlanSixMonthsHelp.
  ///
  /// In en, this message translates to:
  /// **'Try it for a season.'**
  String get licensePlanSixMonthsHelp;

  /// No description provided for @licensePlanOneYearHelp.
  ///
  /// In en, this message translates to:
  /// **'Best for most shops.'**
  String get licensePlanOneYearHelp;

  /// No description provided for @licensePlanLifetimeHelp.
  ///
  /// In en, this message translates to:
  /// **'Pay once, use for good.'**
  String get licensePlanLifetimeHelp;

  /// No description provided for @licenseActivated.
  ///
  /// In en, this message translates to:
  /// **'Licence activated. Thank you for supporting CrizaVoise!'**
  String get licenseActivated;

  /// No description provided for @licenseErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'This key isn\'t valid. Check that you copied all of it, starting with CV1.'**
  String get licenseErrorInvalid;

  /// No description provided for @licenseErrorOtherDevice.
  ///
  /// In en, this message translates to:
  /// **'This key is for a different computer. Send us the device code shown above.'**
  String get licenseErrorOtherDevice;

  /// No description provided for @licenseErrorExpired.
  ///
  /// In en, this message translates to:
  /// **'This key has already expired. Contact us to renew.'**
  String get licenseErrorExpired;

  /// No description provided for @licenseRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove licence from this computer'**
  String get licenseRemove;

  /// No description provided for @licenseRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove the licence from this computer? Your data isn\'t touched, and you can enter the same key again later.'**
  String get licenseRemoveConfirm;

  /// No description provided for @licenseClockWrong.
  ///
  /// In en, this message translates to:
  /// **'Your computer\'s date looks earlier than before. Please set the correct date and time.'**
  String get licenseClockWrong;

  /// No description provided for @licenseDeviceCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s device code'**
  String get licenseDeviceCodeLabel;

  /// No description provided for @licenseDeviceCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Send this code when you buy or renew. A licence works on this computer.'**
  String get licenseDeviceCodeHelp;

  /// No description provided for @licenseDeviceCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Device code copied.'**
  String get licenseDeviceCodeCopied;

  /// No description provided for @licensePlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get licensePlansTitle;

  /// No description provided for @licensePlansHelp.
  ///
  /// In en, this message translates to:
  /// **'Every plan includes everything in CrizaVoise.'**
  String get licensePlansHelp;

  /// No description provided for @licenseEnterKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter licence key'**
  String get licenseEnterKeyTitle;

  /// No description provided for @licenseEnterKeyLabel.
  ///
  /// In en, this message translates to:
  /// **'Licence key'**
  String get licenseEnterKeyLabel;

  /// No description provided for @licenseEnterKeyHint.
  ///
  /// In en, this message translates to:
  /// **'Paste the key you received (it starts with CV1.)'**
  String get licenseEnterKeyHint;

  /// No description provided for @licenseActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get licenseActivate;

  /// No description provided for @licenseBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy or renew'**
  String get licenseBuy;

  /// No description provided for @licenseNoMailApp.
  ///
  /// In en, this message translates to:
  /// **'No email app found. Write to {email} with your device code.'**
  String licenseNoMailApp(String email);

  /// No description provided for @licenseStatusTrial.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Free trial: 1 day left} other{Free trial: {days} days left}}'**
  String licenseStatusTrial(int days);

  /// No description provided for @licenseTrialBody.
  ///
  /// In en, this message translates to:
  /// **'Everything is unlocked during the 30-day trial. When it ends your data stays safe: you can still view, print, export and back up. Creating new documents then needs a licence.'**
  String get licenseTrialBody;

  /// No description provided for @licenseStatusTrialEnded.
  ///
  /// In en, this message translates to:
  /// **'Your free trial has ended'**
  String get licenseStatusTrialEnded;

  /// No description provided for @licenseEndedBody.
  ///
  /// In en, this message translates to:
  /// **'Your data is safe. You can still view, print, share, export and back up everything. To create and save documents, activate a licence.'**
  String get licenseEndedBody;

  /// No description provided for @licenseStatusLicensed.
  ///
  /// In en, this message translates to:
  /// **'Licensed'**
  String get licenseStatusLicensed;

  /// No description provided for @licenseNeverExpires.
  ///
  /// In en, this message translates to:
  /// **'Lifetime licence: it never expires.'**
  String get licenseNeverExpires;

  /// No description provided for @licenseValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}.'**
  String licenseValidUntil(String date);

  /// No description provided for @licenseStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Your licence has expired'**
  String get licenseStatusExpired;

  /// No description provided for @licenseLicensedTo.
  ///
  /// In en, this message translates to:
  /// **'Licensed to'**
  String get licenseLicensedTo;

  /// No description provided for @licensePlanLabel.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get licensePlanLabel;

  /// No description provided for @licenseNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Licence number'**
  String get licenseNumberLabel;

  /// No description provided for @licenseIssuedLabel.
  ///
  /// In en, this message translates to:
  /// **'Issued'**
  String get licenseIssuedLabel;

  /// No description provided for @licenseBannerTrial.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day left in your free trial.} other{{days} days left in your free trial.}}'**
  String licenseBannerTrial(int days);

  /// No description provided for @licenseBannerExpiring.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Your licence ends tomorrow.} other{Your licence ends in {days} days.}}'**
  String licenseBannerExpiring(int days);

  /// No description provided for @licenseBannerEnded.
  ///
  /// In en, this message translates to:
  /// **'View-only: you can still view, print and export. Activate a licence to create new documents.'**
  String get licenseBannerEnded;

  /// No description provided for @licenseGateTitle.
  ///
  /// In en, this message translates to:
  /// **'Activate CrizaVoise to save'**
  String get licenseGateTitle;

  /// No description provided for @licenseGateBody.
  ///
  /// In en, this message translates to:
  /// **'Your free trial or licence has ended. Your data is safe, and you can still view, print, export and back up. To save documents, activate a licence.'**
  String get licenseGateBody;

  /// No description provided for @licenseGateAction.
  ///
  /// In en, this message translates to:
  /// **'Activate licence'**
  String get licenseGateAction;

  /// No description provided for @quickActionNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'New invoice'**
  String get quickActionNewInvoice;

  /// No description provided for @quickActionNewQuotation.
  ///
  /// In en, this message translates to:
  /// **'New quotation'**
  String get quickActionNewQuotation;

  /// No description provided for @quickActionNewReceipt.
  ///
  /// In en, this message translates to:
  /// **'New receipt'**
  String get quickActionNewReceipt;

  /// No description provided for @quickActionInvoices.
  ///
  /// In en, this message translates to:
  /// **'Find an invoice'**
  String get quickActionInvoices;

  /// No description provided for @quickActionCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get quickActionCustomers;

  /// No description provided for @quickActionProducts.
  ///
  /// In en, this message translates to:
  /// **'Products & stock'**
  String get quickActionProducts;

  /// No description provided for @paymentReminderAction.
  ///
  /// In en, this message translates to:
  /// **'Send payment reminder'**
  String get paymentReminderAction;

  /// No description provided for @paymentReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment reminder'**
  String get paymentReminderTitle;

  /// No description provided for @paymentReminderHelp.
  ///
  /// In en, this message translates to:
  /// **'Check the message, then send it on WhatsApp or copy it for an SMS.'**
  String get paymentReminderHelp;

  /// No description provided for @paymentReminderMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello {customer}, a friendly reminder from {company}: invoice {number} has {amount} still to pay.'**
  String paymentReminderMessage(
      String customer, String company, String number, String amount);

  /// No description provided for @paymentReminderDue.
  ///
  /// In en, this message translates to:
  /// **'It was due on {date}.'**
  String paymentReminderDue(String date);

  /// No description provided for @paymentReminderThanks.
  ///
  /// In en, this message translates to:
  /// **'Please ignore this if you\'ve already paid. Thank you!'**
  String get paymentReminderThanks;

  /// No description provided for @paymentReminderSendWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Send on WhatsApp'**
  String get paymentReminderSendWhatsApp;

  /// No description provided for @paymentReminderCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy for SMS'**
  String get paymentReminderCopy;

  /// No description provided for @paymentReminderCopied.
  ///
  /// In en, this message translates to:
  /// **'Message copied. Paste it into an SMS.'**
  String get paymentReminderCopied;

  /// No description provided for @numberPadDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get numberPadDelete;

  /// No description provided for @pinTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick sign-in PIN'**
  String get pinTitle;

  /// No description provided for @pinOnHelp.
  ///
  /// In en, this message translates to:
  /// **'On: tap your picture on the sign-in screen and enter your PIN.'**
  String get pinOnHelp;

  /// No description provided for @pinOffHelp.
  ///
  /// In en, this message translates to:
  /// **'Sign in faster with a 4–6 digit PIN instead of typing your password.'**
  String get pinOffHelp;

  /// No description provided for @pinSet.
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get pinSet;

  /// No description provided for @pinChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get pinChange;

  /// No description provided for @pinRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get pinRemove;

  /// No description provided for @pinSaved.
  ///
  /// In en, this message translates to:
  /// **'PIN saved. Next time, tap your picture on the sign-in screen.'**
  String get pinSaved;

  /// No description provided for @pinRemoved.
  ///
  /// In en, this message translates to:
  /// **'PIN removed.'**
  String get pinRemoved;

  /// No description provided for @pinSetTitle.
  ///
  /// In en, this message translates to:
  /// **'Set your PIN'**
  String get pinSetTitle;

  /// No description provided for @pinSetPasswordPrompt.
  ///
  /// In en, this message translates to:
  /// **'First, type your password to confirm it\'s you.'**
  String get pinSetPasswordPrompt;

  /// No description provided for @pinSetChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a 4–6 digit PIN.'**
  String get pinSetChoose;

  /// No description provided for @pinSetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Enter the same PIN again.'**
  String get pinSetConfirm;

  /// No description provided for @pinTooSimple.
  ///
  /// In en, this message translates to:
  /// **'That PIN is too easy to guess. Avoid 1111 or 1234.'**
  String get pinTooSimple;

  /// No description provided for @pinMismatch.
  ///
  /// In en, this message translates to:
  /// **'The PINs didn\'t match. Please choose again.'**
  String get pinMismatch;

  /// No description provided for @pinPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'That password isn\'t right.'**
  String get pinPasswordWrong;

  /// No description provided for @pinEnterPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get pinEnterPrompt;

  /// No description provided for @pinWrong.
  ///
  /// In en, this message translates to:
  /// **'{left, plural, =1{Wrong PIN. 1 try left.} other{Wrong PIN. {left} tries left.}}'**
  String pinWrong(int left);

  /// No description provided for @pinLocked.
  ///
  /// In en, this message translates to:
  /// **'Too many wrong PINs. Sign in with your password once to unlock the PIN.'**
  String get pinLocked;

  /// No description provided for @pinUsePassword.
  ///
  /// In en, this message translates to:
  /// **'Use password'**
  String get pinUsePassword;

  /// No description provided for @pinQuickSignIn.
  ///
  /// In en, this message translates to:
  /// **'Quick sign-in'**
  String get pinQuickSignIn;

  /// No description provided for @pinSignInAs.
  ///
  /// In en, this message translates to:
  /// **'Sign in as {name} with PIN'**
  String pinSignInAs(String name);

  /// No description provided for @pinOrPassword.
  ///
  /// In en, this message translates to:
  /// **'or use your password'**
  String get pinOrPassword;

  /// No description provided for @myAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccountTitle;

  /// No description provided for @myAccountChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get myAccountChangePassword;

  /// No description provided for @myAccountNewRecoveryCode.
  ///
  /// In en, this message translates to:
  /// **'New recovery code'**
  String get myAccountNewRecoveryCode;

  /// No description provided for @myAccountNewRecoveryCodeHelp.
  ///
  /// In en, this message translates to:
  /// **'Lost your code? Make a new one; the old one stops working.'**
  String get myAccountNewRecoveryCodeHelp;

  /// No description provided for @myAccountConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get myAccountConfirmPassword;

  /// No description provided for @productPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Product photo'**
  String get productPhotoLabel;

  /// No description provided for @productPhotoAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get productPhotoAdd;

  /// No description provided for @productPhotoChange.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get productPhotoChange;

  /// No description provided for @productPhotoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get productPhotoRemove;

  /// No description provided for @productPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Helps staff pick the right item. Any photo works; it\'s resized automatically (best: square, 400 × 400 px or larger).'**
  String get productPhotoHint;

  /// No description provided for @licenseStatusRevoked.
  ///
  /// In en, this message translates to:
  /// **'This licence is no longer active on this computer'**
  String get licenseStatusRevoked;

  /// No description provided for @licenseRevokedBody.
  ///
  /// In en, this message translates to:
  /// **'Criza Labs records show this licence was moved to another computer or cancelled. Your data is safe and you can still view, print, export and back up. Contact us if this is a mistake.'**
  String get licenseRevokedBody;

  /// No description provided for @quickActionQuickBill.
  ///
  /// In en, this message translates to:
  /// **'Quick bill'**
  String get quickActionQuickBill;

  /// No description provided for @quickBillCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Walk-in customer'**
  String get quickBillCustomerName;

  /// No description provided for @successSoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Sound when saved'**
  String get successSoundTitle;

  /// No description provided for @successSoundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play a short sound when an invoice or other document is saved, so you know it worked without looking.'**
  String get successSoundSubtitle;

  /// No description provided for @voiceTypingTooltip.
  ///
  /// In en, this message translates to:
  /// **'Speak instead of typing (Windows voice typing)'**
  String get voiceTypingTooltip;

  /// No description provided for @a11yShowHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Show or hide password'**
  String get a11yShowHidePassword;

  /// No description provided for @a11yDecrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get a11yDecrease;

  /// No description provided for @a11yIncrease.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get a11yIncrease;

  /// No description provided for @a11yFavourite.
  ///
  /// In en, this message translates to:
  /// **'Mark as favourite'**
  String get a11yFavourite;

  /// No description provided for @a11yPickColour.
  ///
  /// In en, this message translates to:
  /// **'Pick a colour'**
  String get a11yPickColour;

  /// No description provided for @a11ySend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get a11ySend;

  /// No description provided for @appInfoAutoUpdateLabel.
  ///
  /// In en, this message translates to:
  /// **'Check for updates automatically'**
  String get appInfoAutoUpdateLabel;

  /// No description provided for @appInfoAutoUpdateHelp.
  ///
  /// In en, this message translates to:
  /// **'Once a day the app asks GitHub for the newest version number. Nothing about you or your business is sent. Install an update from the download page; your data stays.'**
  String get appInfoAutoUpdateHelp;

  /// No description provided for @pdfTemplateCrizaName.
  ///
  /// In en, this message translates to:
  /// **'Criza'**
  String get pdfTemplateCrizaName;

  /// No description provided for @pdfTemplateCrizaDescription.
  ///
  /// In en, this message translates to:
  /// **'Clean, modern house style: quiet letterhead, amount-due card, light table with aligned numbers.'**
  String get pdfTemplateCrizaDescription;

  /// No description provided for @aboutSupportCoffeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Free and open source. Like it? Buy me a coffee'**
  String get aboutSupportCoffeeLabel;

  /// No description provided for @settingsNavAddonsLabel.
  ///
  /// In en, this message translates to:
  /// **'Add-ons'**
  String get settingsNavAddonsLabel;

  /// No description provided for @addonsIntro.
  ///
  /// In en, this message translates to:
  /// **'Add-ons add extra features to CrizaVoise, such as sending bills on WhatsApp or printing barcode labels. Install them here; each is checked against a list signed by Criza Labs before it is installed. CrizaVoise works the same without them.'**
  String get addonsIntro;

  /// No description provided for @addonsOpenFolder.
  ///
  /// In en, this message translates to:
  /// **'Open add-ons folder'**
  String get addonsOpenFolder;

  /// No description provided for @addonsReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get addonsReload;

  /// No description provided for @addonsNone.
  ///
  /// In en, this message translates to:
  /// **'No add-ons installed yet.'**
  String get addonsNone;

  /// No description provided for @addonsLicenseKey.
  ///
  /// In en, this message translates to:
  /// **'Licence key'**
  String get addonsLicenseKey;

  /// No description provided for @addonsAutoStart.
  ///
  /// In en, this message translates to:
  /// **'Start with CrizaVoise'**
  String get addonsAutoStart;

  /// No description provided for @addonsStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get addonsStart;

  /// No description provided for @addonsStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get addonsStop;

  /// No description provided for @addonsUnlink.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get addonsUnlink;

  /// No description provided for @addonsStartFailed.
  ///
  /// In en, this message translates to:
  /// **'The add-on could not start. Check its folder and licence key.'**
  String get addonsStartFailed;

  /// No description provided for @addonsStateStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get addonsStateStopped;

  /// No description provided for @addonsStateLocked.
  ///
  /// In en, this message translates to:
  /// **'Needs a valid licence key'**
  String get addonsStateLocked;

  /// No description provided for @addonsStateStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get addonsStateStarting;

  /// No description provided for @addonsStateQr.
  ///
  /// In en, this message translates to:
  /// **'Scan the QR code'**
  String get addonsStateQr;

  /// No description provided for @addonsScanHelp.
  ///
  /// In en, this message translates to:
  /// **'On your phone, open WhatsApp → Settings → Linked devices → Link a device, and scan this code. You only do this once.'**
  String get addonsScanHelp;

  /// No description provided for @whatsAppDirectFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send directly, so WhatsApp is opening instead.'**
  String get whatsAppDirectFailed;

  /// No description provided for @whatsAppDirectNotOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'This number isn\'t on WhatsApp.'**
  String get whatsAppDirectNotOnWhatsApp;

  /// No description provided for @addonsGet.
  ///
  /// In en, this message translates to:
  /// **'Get add-ons: {email}'**
  String addonsGet(String email);

  /// No description provided for @addonsStateReady.
  ///
  /// In en, this message translates to:
  /// **'Linked {number}'**
  String addonsStateReady(String number);

  /// No description provided for @addonsStateError.
  ///
  /// In en, this message translates to:
  /// **'Error ({code})'**
  String addonsStateError(String code);

  /// No description provided for @whatsAppSentDirect.
  ///
  /// In en, this message translates to:
  /// **'Sent to {name} on WhatsApp.'**
  String whatsAppSentDirect(String name);

  /// No description provided for @productBarcodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Barcode'**
  String get productBarcodeLabel;

  /// No description provided for @productBarcodeHelper.
  ///
  /// In en, this message translates to:
  /// **'Scan it, or type the number on the pack.'**
  String get productBarcodeHelper;

  /// No description provided for @productBarcodeTaken.
  ///
  /// In en, this message translates to:
  /// **'Another product already has this barcode.'**
  String get productBarcodeTaken;

  /// No description provided for @addonsSearchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search products'**
  String get addonsSearchProducts;

  /// No description provided for @addonsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get addonsCreate;

  /// No description provided for @addonsSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all ({count} selected)'**
  String addonsSelectAll(int count);

  /// No description provided for @addonsActionFailed.
  ///
  /// In en, this message translates to:
  /// **'The add-on could not do this ({code}).'**
  String addonsActionFailed(String code);

  /// No description provided for @addonsStoreUntrusted.
  ///
  /// In en, this message translates to:
  /// **'This download could not be verified, so it was not installed. Try again later.'**
  String get addonsStoreUntrusted;

  /// No description provided for @addonsNotForThisComputer.
  ///
  /// In en, this message translates to:
  /// **'Not available for this computer yet'**
  String get addonsNotForThisComputer;

  /// No description provided for @addonsStoreOffline.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the add-on store. Check the internet connection.'**
  String get addonsStoreOffline;

  /// No description provided for @addonsInstallFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get addonsInstallFailed;

  /// No description provided for @addonsKeySaved.
  ///
  /// In en, this message translates to:
  /// **'Add-on key saved.'**
  String get addonsKeySaved;

  /// No description provided for @addonsRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'The add-on and its own data (for example a linked WhatsApp) are removed from this computer. Your bills and products stay.'**
  String get addonsRemoveBody;

  /// No description provided for @addonsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get addonsRemove;

  /// No description provided for @addonsRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get addonsRetry;

  /// No description provided for @addonsKeyAll.
  ///
  /// In en, this message translates to:
  /// **'all add-ons'**
  String get addonsKeyAll;

  /// No description provided for @addonsKeyNoExpiry.
  ///
  /// In en, this message translates to:
  /// **'no end date'**
  String get addonsKeyNoExpiry;

  /// No description provided for @addonsKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'This key is not valid. Check that it was pasted completely.'**
  String get addonsKeyInvalid;

  /// No description provided for @addonsKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Add-on key'**
  String get addonsKeyTitle;

  /// No description provided for @addonsKeyHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste the key you received once. One key can unlock one add-on or several; installed add-ons it covers start by themselves.'**
  String get addonsKeyHelp;

  /// No description provided for @addonsGetKey.
  ///
  /// In en, this message translates to:
  /// **'Get a key'**
  String get addonsGetKey;

  /// No description provided for @addonsStateOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get addonsStateOn;

  /// No description provided for @addonsNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Needs a key'**
  String get addonsNeedsKey;

  /// No description provided for @addonsInstall.
  ///
  /// In en, this message translates to:
  /// **'Install'**
  String get addonsInstall;

  /// No description provided for @addonsInstalledName.
  ///
  /// In en, this message translates to:
  /// **'{name} {version} is installed.'**
  String addonsInstalledName(String name, String version);

  /// No description provided for @addonsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String addonsRemoveTitle(String name);

  /// No description provided for @addonsUpdateAll.
  ///
  /// In en, this message translates to:
  /// **'Update all ({count})'**
  String addonsUpdateAll(int count);

  /// No description provided for @addonsKeyValid.
  ///
  /// In en, this message translates to:
  /// **'Licensed to {name}: {addons}, until {until}.'**
  String addonsKeyValid(String name, String addons, String until);

  /// No description provided for @addonsKeyExpired.
  ///
  /// In en, this message translates to:
  /// **'This key ended on {date}.'**
  String addonsKeyExpired(String date);

  /// No description provided for @addonsInstalledVersion.
  ///
  /// In en, this message translates to:
  /// **'Installed {version}'**
  String addonsInstalledVersion(String version);

  /// No description provided for @addonsUpdateTo.
  ///
  /// In en, this message translates to:
  /// **'Update to {version}'**
  String addonsUpdateTo(String version);

  /// No description provided for @addonsKeyOtherDevice.
  ///
  /// In en, this message translates to:
  /// **'This key is for another computer. Ask for a key with this computer\'s code (below).'**
  String get addonsKeyOtherDevice;

  /// No description provided for @addonsDeviceCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Computer code copied.'**
  String get addonsDeviceCodeCopied;

  /// No description provided for @addonsDeviceCode.
  ///
  /// In en, this message translates to:
  /// **'This computer\'s code: {code}'**
  String addonsDeviceCode(String code);

  /// No description provided for @reportsNavGstReturnsLabel.
  ///
  /// In en, this message translates to:
  /// **'GST returns'**
  String get reportsNavGstReturnsLabel;

  /// No description provided for @gstReturnsTitle.
  ///
  /// In en, this message translates to:
  /// **'GST returns'**
  String get gstReturnsTitle;

  /// No description provided for @gstReturnsIntro.
  ///
  /// In en, this message translates to:
  /// **'Worked out from your invoices for GSTR-1 and GSTR-3B. Give the export to your accountant and check it before filing; CrizaVoise does not file returns.'**
  String get gstReturnsIntro;

  /// No description provided for @gstPrevMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get gstPrevMonth;

  /// No description provided for @gstNextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get gstNextMonth;

  /// No description provided for @gstExportButton.
  ///
  /// In en, this message translates to:
  /// **'Export for accountant'**
  String get gstExportButton;

  /// No description provided for @gstExportPickFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose where to save the GST files'**
  String get gstExportPickFolder;

  /// No description provided for @gstTaxableValue.
  ///
  /// In en, this message translates to:
  /// **'Taxable value'**
  String get gstTaxableValue;

  /// No description provided for @gstTotalTax.
  ///
  /// In en, this message translates to:
  /// **'Total tax'**
  String get gstTotalTax;

  /// No description provided for @gstPurchaseTax.
  ///
  /// In en, this message translates to:
  /// **'Tax on purchases'**
  String get gstPurchaseTax;

  /// No description provided for @gstColCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get gstColCustomer;

  /// No description provided for @gstColInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get gstColInvoice;

  /// No description provided for @gstColTax.
  ///
  /// In en, this message translates to:
  /// **'Tax'**
  String get gstColTax;

  /// No description provided for @gstB2csTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales to customers without GSTIN (B2C small)'**
  String get gstB2csTitle;

  /// No description provided for @gstColPlace.
  ///
  /// In en, this message translates to:
  /// **'Place of supply'**
  String get gstColPlace;

  /// No description provided for @gstColRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get gstColRate;

  /// No description provided for @gstB2clTitle.
  ///
  /// In en, this message translates to:
  /// **'Large inter-state sales without GSTIN (B2C large)'**
  String get gstB2clTitle;

  /// No description provided for @gstNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit and debit notes'**
  String get gstNotesTitle;

  /// No description provided for @gstHsnTitle.
  ///
  /// In en, this message translates to:
  /// **'HSN summary'**
  String get gstHsnTitle;

  /// No description provided for @gstColQty.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get gstColQty;

  /// No description provided for @gstDocsTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents issued'**
  String get gstDocsTitle;

  /// No description provided for @gstColType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get gstColType;

  /// No description provided for @gstColFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get gstColFrom;

  /// No description provided for @gstColTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get gstColTo;

  /// No description provided for @gstColCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get gstColCount;

  /// No description provided for @gstNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing this month.'**
  String get gstNothing;

  /// No description provided for @gstB2bTitle.
  ///
  /// In en, this message translates to:
  /// **'Sales to registered customers (B2B): {count}'**
  String gstB2bTitle(int count);

  /// No description provided for @gstExportDone.
  ///
  /// In en, this message translates to:
  /// **'Saved the GST files in {path}'**
  String gstExportDone(String path);

  /// No description provided for @keyNavKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'Keyboard keys'**
  String get keyNavKeysTitle;

  /// No description provided for @keyNavHelpNote.
  ///
  /// In en, this message translates to:
  /// **'Single keys work when you are not typing. Esc leaves a box, then goes back.'**
  String get keyNavHelpNote;

  /// No description provided for @keyNavBack.
  ///
  /// In en, this message translates to:
  /// **'Leave a box, then go back'**
  String get keyNavBack;

  /// No description provided for @keyNavShowKeys.
  ///
  /// In en, this message translates to:
  /// **'Show this list'**
  String get keyNavShowKeys;

  /// No description provided for @keyNavToggleHints.
  ///
  /// In en, this message translates to:
  /// **'Show or hide key hints'**
  String get keyNavToggleHints;

  /// No description provided for @keyNavShowHints.
  ///
  /// In en, this message translates to:
  /// **'Show key hints'**
  String get keyNavShowHints;

  /// No description provided for @keyNavHideHints.
  ///
  /// In en, this message translates to:
  /// **'Hide key hints'**
  String get keyNavHideHints;

  /// No description provided for @itemInfoShortcut.
  ///
  /// In en, this message translates to:
  /// **'Item info: prices, stock and past sales'**
  String get itemInfoShortcut;

  /// No description provided for @itemInfoSell.
  ///
  /// In en, this message translates to:
  /// **'Sell price'**
  String get itemInfoSell;

  /// No description provided for @itemInfoBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy price'**
  String get itemInfoBuy;

  /// No description provided for @itemInfoMargin.
  ///
  /// In en, this message translates to:
  /// **'Margin'**
  String get itemInfoMargin;

  /// No description provided for @itemInfoStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get itemInfoStock;

  /// No description provided for @itemInfoLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest sold'**
  String get itemInfoLowest;

  /// No description provided for @itemInfoHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest sold'**
  String get itemInfoHighest;

  /// No description provided for @itemInfoAverage.
  ///
  /// In en, this message translates to:
  /// **'Average sold'**
  String get itemInfoAverage;

  /// No description provided for @itemInfoCustomer.
  ///
  /// In en, this message translates to:
  /// **'Last prices to {name}'**
  String itemInfoCustomer(String name);

  /// No description provided for @itemInfoRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent sales ({count} bills, {units} sold)'**
  String itemInfoRecent(int count, String units);

  /// No description provided for @itemInfoPurchases.
  ///
  /// In en, this message translates to:
  /// **'Recent purchases'**
  String get itemInfoPurchases;

  /// No description provided for @itemInfoNoSales.
  ///
  /// In en, this message translates to:
  /// **'Not sold yet.'**
  String get itemInfoNoSales;

  /// No description provided for @itemInfoTaxIncl.
  ///
  /// In en, this message translates to:
  /// **'tax incl.'**
  String get itemInfoTaxIncl;

  /// No description provided for @itemInfoTaxExcl.
  ///
  /// In en, this message translates to:
  /// **'tax extra'**
  String get itemInfoTaxExcl;

  /// No description provided for @itemInfoCloseHint.
  ///
  /// In en, this message translates to:
  /// **'Esc closes'**
  String get itemInfoCloseHint;

  /// No description provided for @itemInfoPickFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick an item first (arrow keys or mouse).'**
  String get itemInfoPickFirst;

  /// No description provided for @addonsKeyNeededToInstall.
  ///
  /// In en, this message translates to:
  /// **'Enter a key for this add-on above to install it.'**
  String get addonsKeyNeededToInstall;

  /// No description provided for @addonsMoreDetails.
  ///
  /// In en, this message translates to:
  /// **'More details'**
  String get addonsMoreDetails;

  /// No description provided for @globalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items, customers, bills'**
  String get globalSearchHint;

  /// No description provided for @globalSearchItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get globalSearchItems;

  /// No description provided for @globalSearchCustomers.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get globalSearchCustomers;

  /// No description provided for @globalSearchBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get globalSearchBills;

  /// No description provided for @globalSearchStock.
  ///
  /// In en, this message translates to:
  /// **'Stock {n}'**
  String globalSearchStock(String n);

  /// No description provided for @globalSearchNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing found.'**
  String get globalSearchNothing;

  /// No description provided for @settingsGroupBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get settingsGroupBusiness;

  /// No description provided for @settingsGroupBilling.
  ///
  /// In en, this message translates to:
  /// **'Bills and items'**
  String get settingsGroupBilling;

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'Data and app'**
  String get settingsGroupApp;

  /// No description provided for @addonsFreeTrial.
  ///
  /// In en, this message translates to:
  /// **'Free 7-day trial'**
  String get addonsFreeTrial;

  /// No description provided for @gstExportDonePortal.
  ///
  /// In en, this message translates to:
  /// **'Saved in {path}: the GSTR-1 file to upload on the GST portal, the CSV files and HOW-TO-UPLOAD.txt.'**
  String gstExportDonePortal(String path);

  /// No description provided for @gstExportDoneNoGstin.
  ///
  /// In en, this message translates to:
  /// **'Saved the CSV files in {path}. Add your GSTIN in Settings, Company Info to also get the GSTR-1 file for the portal.'**
  String gstExportDoneNoGstin(String path);

  /// No description provided for @driveTitle.
  ///
  /// In en, this message translates to:
  /// **'Google Drive backup'**
  String get driveTitle;

  /// No description provided for @driveIntro.
  ///
  /// In en, this message translates to:
  /// **'Every day, an encrypted copy of this company goes to your own Google Drive (the newest 30 are kept). Only your backup password can open it.'**
  String get driveIntro;

  /// No description provided for @driveConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Drive'**
  String get driveConnect;

  /// No description provided for @driveBackupNow.
  ///
  /// In en, this message translates to:
  /// **'Back up now'**
  String get driveBackupNow;

  /// No description provided for @driveRestoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get driveRestoreButton;

  /// No description provided for @driveDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get driveDisconnect;

  /// No description provided for @driveNoBackupYet.
  ///
  /// In en, this message translates to:
  /// **'No backup yet'**
  String get driveNoBackupYet;

  /// No description provided for @driveLastBackup.
  ///
  /// In en, this message translates to:
  /// **'Last backup {when}'**
  String driveLastBackup(String when);

  /// No description provided for @drivePasswordNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a backup password'**
  String get drivePasswordNewTitle;

  /// No description provided for @drivePasswordNewHelp.
  ///
  /// In en, this message translates to:
  /// **'Backups are locked with this password before they leave this computer. Write it down: without it nobody, not even Criza Labs, can open them.'**
  String get drivePasswordNewHelp;

  /// No description provided for @drivePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get drivePasswordTitle;

  /// No description provided for @drivePasswordHelp.
  ///
  /// In en, this message translates to:
  /// **'The password you chose when you connected Google Drive.'**
  String get drivePasswordHelp;

  /// No description provided for @drivePasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get drivePasswordLabel;

  /// No description provided for @drivePasswordAgain.
  ///
  /// In en, this message translates to:
  /// **'Password again'**
  String get drivePasswordAgain;

  /// No description provided for @drivePasswordShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get drivePasswordShort;

  /// No description provided for @drivePasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords are not the same.'**
  String get drivePasswordMismatch;

  /// No description provided for @driveRestoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from Google Drive'**
  String get driveRestoreTitle;

  /// No description provided for @driveRestoreWarning.
  ///
  /// In en, this message translates to:
  /// **'This replaces this company\'s data with the backup. A safety copy of the current data is kept first. Continue?'**
  String get driveRestoreWarning;

  /// No description provided for @driveNoBackups.
  ///
  /// In en, this message translates to:
  /// **'No backups found in your Google Drive.'**
  String get driveNoBackups;

  /// No description provided for @driveErrorOffline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Try again when you are online.'**
  String get driveErrorOffline;

  /// No description provided for @driveErrorCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was cancelled.'**
  String get driveErrorCancelled;

  /// No description provided for @driveErrorSignedOut.
  ///
  /// In en, this message translates to:
  /// **'Google Drive is not connected any more. Connect it again.'**
  String get driveErrorSignedOut;

  /// No description provided for @driveErrorPassword.
  ///
  /// In en, this message translates to:
  /// **'Wrong backup password.'**
  String get driveErrorPassword;

  /// No description provided for @driveErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong with Google Drive. Try again.'**
  String get driveErrorFailed;

  /// No description provided for @addonsScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get addonsScanQr;

  /// No description provided for @addonsWaSettings.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp settings'**
  String get addonsWaSettings;

  /// No description provided for @addonsMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get addonsMoreActions;

  /// No description provided for @addonsRestart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get addonsRestart;

  /// No description provided for @addonsWaLinkAgain.
  ///
  /// In en, this message translates to:
  /// **'Link again'**
  String get addonsWaLinkAgain;

  /// No description provided for @addonsWaLinkAgainConfirm.
  ///
  /// In en, this message translates to:
  /// **'This forgets the linked phone. You scan a new QR code to link it again.'**
  String get addonsWaLinkAgainConfirm;

  /// No description provided for @addonsWaHelp.
  ///
  /// In en, this message translates to:
  /// **'Not sending or stuck? Try Restart first. If that does not help, use Link again and scan the new code.'**
  String get addonsWaHelp;

  /// No description provided for @addonsWaLog.
  ///
  /// In en, this message translates to:
  /// **'Open log'**
  String get addonsWaLog;

  /// No description provided for @itemInfoAddToBill.
  ///
  /// In en, this message translates to:
  /// **'Add to bill'**
  String get itemInfoAddToBill;

  /// No description provided for @itemInfoChangeQty.
  ///
  /// In en, this message translates to:
  /// **'Change quantity'**
  String get itemInfoChangeQty;

  /// No description provided for @shortcutBillLines.
  ///
  /// In en, this message translates to:
  /// **'Bill: pick a line'**
  String get shortcutBillLines;

  /// No description provided for @shortcutLineQty.
  ///
  /// In en, this message translates to:
  /// **'Bill: change the quantity'**
  String get shortcutLineQty;

  /// No description provided for @shortcutLineQtyEdit.
  ///
  /// In en, this message translates to:
  /// **'Bill: type the quantity'**
  String get shortcutLineQtyEdit;

  /// No description provided for @shortcutLineRemove.
  ///
  /// In en, this message translates to:
  /// **'Bill: remove the line'**
  String get shortcutLineRemove;

  /// No description provided for @shortcutPickCustomer.
  ///
  /// In en, this message translates to:
  /// **'Bill: pick the customer (also Alt + C)'**
  String get shortcutPickCustomer;

  /// No description provided for @shortcutListsMove.
  ///
  /// In en, this message translates to:
  /// **'Lists: move, open the row'**
  String get shortcutListsMove;

  /// No description provided for @shortcutListsPages.
  ///
  /// In en, this message translates to:
  /// **'Lists: previous / next page'**
  String get shortcutListsPages;

  /// No description provided for @keyStripMove.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get keyStripMove;

  /// No description provided for @keyStripOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get keyStripOpen;

  /// No description provided for @keyStripPage.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get keyStripPage;

  /// No description provided for @keyStripSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get keyStripSearch;

  /// No description provided for @keyStripNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get keyStripNew;

  /// No description provided for @keyStripClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get keyStripClear;

  /// No description provided for @keyStripPickLine.
  ///
  /// In en, this message translates to:
  /// **'Pick a line'**
  String get keyStripPickLine;

  /// No description provided for @keyStripQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get keyStripQuantity;

  /// No description provided for @keyStripTypeQuantity.
  ///
  /// In en, this message translates to:
  /// **'Type quantity'**
  String get keyStripTypeQuantity;

  /// No description provided for @keyStripRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get keyStripRemove;

  /// No description provided for @keyStripEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit line'**
  String get keyStripEdit;

  /// No description provided for @keyStripItemInfo.
  ///
  /// In en, this message translates to:
  /// **'Item info'**
  String get keyStripItemInfo;

  /// No description provided for @shortcutSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Bill: save as draft'**
  String get shortcutSaveDraft;

  /// No description provided for @shortcutNewRecord.
  ///
  /// In en, this message translates to:
  /// **'Lists: new customer, product, bill…'**
  String get shortcutNewRecord;

  /// No description provided for @addonsNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'Not installed'**
  String get addonsNotInstalled;

  /// No description provided for @addonsSwitchOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on (starts with CrizaVoise)'**
  String get addonsSwitchOn;

  /// No description provided for @addonsSwitchOff.
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get addonsSwitchOff;

  /// No description provided for @shortcutWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Bill: send on WhatsApp'**
  String get shortcutWhatsApp;

  /// No description provided for @customWorkOnlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Online billing software'**
  String get customWorkOnlineTitle;

  /// No description provided for @customWorkOnlineDescription.
  ///
  /// In en, this message translates to:
  /// **'Your billing on the web: open it from any browser, phone or office PC, with your own login and domain.'**
  String get customWorkOnlineDescription;

  /// No description provided for @customWorkCloudTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud setup and sync'**
  String get customWorkCloudTitle;

  /// No description provided for @customWorkCloudDescription.
  ///
  /// In en, this message translates to:
  /// **'Your data backed up and kept in sync online, so a new or broken PC is back to work in minutes.'**
  String get customWorkCloudDescription;

  /// No description provided for @customWorkMultiPcTitle.
  ///
  /// In en, this message translates to:
  /// **'Multiple computers and branches'**
  String get customWorkMultiPcTitle;

  /// No description provided for @customWorkMultiPcDescription.
  ///
  /// In en, this message translates to:
  /// **'Several counters or shops billing into one shared set of products, stock and customers.'**
  String get customWorkMultiPcDescription;

  /// No description provided for @customWorkMigrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Move your data in'**
  String get customWorkMigrationTitle;

  /// No description provided for @customWorkMigrationDescription.
  ///
  /// In en, this message translates to:
  /// **'We bring your products, customers and opening balances over from Excel, Tally, Vyapar or another app.'**
  String get customWorkMigrationDescription;

  /// No description provided for @createInvoiceSavePaidButton.
  ///
  /// In en, this message translates to:
  /// **'Save as Paid'**
  String get createInvoiceSavePaidButton;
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
        'bo',
        'en',
        'es',
        'fr',
        'gu',
        'hi',
        'ne',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bo':
      return AppLocalizationsBo();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'ne':
      return AppLocalizationsNe();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
