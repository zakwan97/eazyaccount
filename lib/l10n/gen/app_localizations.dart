import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ms.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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
    Locale('ms')
  ];

  /// App name shown in the title bar and task switcher. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'EazyAccounting'**
  String get appTitle;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboardTitle;

  /// No description provided for @accountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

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

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// Greeting on the dashboard header.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String greeting(String name);

  /// No description provided for @transactionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No transactions} =1{1 transaction} other{{count} transactions}}'**
  String transactionCount(int count);

  /// A money amount formatted in Malaysian Ringgit for the current locale.
  ///
  /// In en, this message translates to:
  /// **'{value}'**
  String amount(double value);

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated {date}'**
  String lastUpdated(DateTime date);

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @actionOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get actionOk;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @sessionExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Session expired'**
  String get sessionExpiredTitle;

  /// No description provided for @sessionExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again.'**
  String get sessionExpiredMessage;

  /// No description provided for @chartOfAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Chart of Accounts'**
  String get chartOfAccountsTitle;

  /// No description provided for @navAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get navAccounts;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your company\'s books.'**
  String get loginSubtitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Register first, then set up your company.'**
  String get registerSubtitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameLabel;

  /// No description provided for @actionLogin.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get actionLogin;

  /// No description provided for @actionRegister.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get actionRegister;

  /// No description provided for @actionLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get actionLogout;

  /// No description provided for @noAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccountPrompt;

  /// No description provided for @actionSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get actionSignUp;

  /// No description provided for @haveAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get haveAccountPrompt;

  /// No description provided for @checkEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email'**
  String get checkEmailTitle;

  /// No description provided for @checkEmailMessage.
  ///
  /// In en, this message translates to:
  /// **'We sent a confirmation link to {email}. Open it, then log in.'**
  String checkEmailMessage(String email);

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get validationRequired;

  /// No description provided for @validationEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get validationEmail;

  /// No description provided for @validationPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get validationPasswordLength;

  /// No description provided for @validationPasswordMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationPasswordMatch;

  /// No description provided for @validationAccountCode.
  ///
  /// In en, this message translates to:
  /// **'Use 1–20 letters, digits, dots or dashes'**
  String get validationAccountCode;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorEmailNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your email before logging in.'**
  String get errorEmailNotConfirmed;

  /// No description provided for @errorEmailTaken.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get errorEmailTaken;

  /// No description provided for @errorWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'This password is too weak. Try a longer one.'**
  String get errorWeakPassword;

  /// No description provided for @errorTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait a moment and try again.'**
  String get errorTooManyAttempts;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the server. Check your connection.'**
  String get errorNetwork;

  /// No description provided for @errorNoPermission.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do this.'**
  String get errorNoPermission;

  /// No description provided for @errorAlreadyHasCompany.
  ///
  /// In en, this message translates to:
  /// **'Your account already has a company.'**
  String get errorAlreadyHasCompany;

  /// No description provided for @errorAccountCodeTaken.
  ///
  /// In en, this message translates to:
  /// **'Another account already uses this code.'**
  String get errorAccountCodeTaken;

  /// No description provided for @errorAccountInUse.
  ///
  /// In en, this message translates to:
  /// **'This account is used in journal entries. Deactivate it instead.'**
  String get errorAccountInUse;

  /// No description provided for @companySetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your company'**
  String get companySetupTitle;

  /// No description provided for @companySetupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll create a standard chart of accounts that you can edit later.'**
  String get companySetupSubtitle;

  /// No description provided for @companyNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get companyNameLabel;

  /// No description provided for @registrationNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration no. (optional)'**
  String get registrationNoLabel;

  /// No description provided for @fiscalYearStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Financial year starts in'**
  String get fiscalYearStartLabel;

  /// No description provided for @actionCreateCompany.
  ///
  /// In en, this message translates to:
  /// **'Create company'**
  String get actionCreateCompany;

  /// No description provided for @companyLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your company.'**
  String get companyLoadFailed;

  /// No description provided for @accountTypeAsset.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get accountTypeAsset;

  /// No description provided for @accountTypeLiability.
  ///
  /// In en, this message translates to:
  /// **'Liabilities'**
  String get accountTypeLiability;

  /// No description provided for @accountTypeEquity.
  ///
  /// In en, this message translates to:
  /// **'Equity'**
  String get accountTypeEquity;

  /// No description provided for @accountTypeRevenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get accountTypeRevenue;

  /// No description provided for @accountTypeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get accountTypeExpense;

  /// No description provided for @balanceDebit.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get balanceDebit;

  /// No description provided for @balanceCredit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get balanceCredit;

  /// No description provided for @contraLabel.
  ///
  /// In en, this message translates to:
  /// **'Contra'**
  String get contraLabel;

  /// No description provided for @contraAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Contra account'**
  String get contraAccountLabel;

  /// No description provided for @normalBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'Normal balance: {side}'**
  String normalBalanceHint(String side);

  /// No description provided for @inactiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactiveLabel;

  /// No description provided for @showInactiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Show inactive'**
  String get showInactiveLabel;

  /// No description provided for @searchAccountsHint.
  ///
  /// In en, this message translates to:
  /// **'Search code or name'**
  String get searchAccountsHint;

  /// No description provided for @accountCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get accountCodeLabel;

  /// No description provided for @accountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountNameLabel;

  /// No description provided for @accountTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get accountTypeLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionLabel;

  /// No description provided for @activeLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeLabel;

  /// No description provided for @addAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'New account'**
  String get addAccountTitle;

  /// No description provided for @editAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get editAccountTitle;

  /// No description provided for @actionAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get actionAddAccount;

  /// No description provided for @actionDeactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get actionDeactivate;

  /// No description provided for @actionActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get actionActivate;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete {code} {name}? This can\'t be undone.'**
  String deleteAccountMessage(String code, String name);

  /// No description provided for @accountSaved.
  ///
  /// In en, this message translates to:
  /// **'Account saved'**
  String get accountSaved;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get accountDeleted;

  /// No description provided for @noAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No accounts match your search.'**
  String get noAccountsFound;

  /// No description provided for @accountCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 account} other{{count} accounts}}'**
  String accountCount(int count);

  /// No description provided for @roleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get roleLabel;

  /// No description provided for @roleOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get roleOwner;

  /// No description provided for @roleAccountant.
  ///
  /// In en, this message translates to:
  /// **'Accountant'**
  String get roleAccountant;

  /// No description provided for @roleViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get roleViewer;

  /// No description provided for @companyLabel.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get companyLabel;

  /// No description provided for @viewOnlyNotice.
  ///
  /// In en, this message translates to:
  /// **'You have view-only access.'**
  String get viewOnlyNotice;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device default'**
  String get languageSystem;

  /// Language name in its own language. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Language name in its own language. Do not translate.
  ///
  /// In en, this message translates to:
  /// **'Bahasa Melayu'**
  String get languageMalay;

  /// No description provided for @journalTitle.
  ///
  /// In en, this message translates to:
  /// **'General Journal'**
  String get journalTitle;

  /// No description provided for @navJournal.
  ///
  /// In en, this message translates to:
  /// **'Journal'**
  String get navJournal;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterDrafts.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get filterDrafts;

  /// No description provided for @filterPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted'**
  String get filterPosted;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @entryTypeGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get entryTypeGeneral;

  /// No description provided for @entryTypeAdjusting.
  ///
  /// In en, this message translates to:
  /// **'Adjusting'**
  String get entryTypeAdjusting;

  /// No description provided for @entryTypeClosing.
  ///
  /// In en, this message translates to:
  /// **'Closing'**
  String get entryTypeClosing;

  /// No description provided for @entryTypeReversing.
  ///
  /// In en, this message translates to:
  /// **'Reversing'**
  String get entryTypeReversing;

  /// No description provided for @reversedByLabel.
  ///
  /// In en, this message translates to:
  /// **'Reversed by {no}'**
  String reversedByLabel(String no);

  /// No description provided for @reversesLabel.
  ///
  /// In en, this message translates to:
  /// **'Reverses {no}'**
  String reversesLabel(String no);

  /// No description provided for @newEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'New journal entry'**
  String get newEntryTitle;

  /// No description provided for @editEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit draft'**
  String get editEntryTitle;

  /// No description provided for @actionNewEntry.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get actionNewEntry;

  /// No description provided for @actionSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get actionSaveDraft;

  /// No description provided for @actionPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get actionPost;

  /// No description provided for @actionReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse'**
  String get actionReverse;

  /// No description provided for @actionAddLine.
  ///
  /// In en, this message translates to:
  /// **'Add line'**
  String get actionAddLine;

  /// No description provided for @actionLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get actionLoadMore;

  /// No description provided for @entryDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get entryDateLabel;

  /// No description provided for @entryTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Entry type'**
  String get entryTypeLabel;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference (optional)'**
  String get referenceLabel;

  /// No description provided for @explanationLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get explanationLabel;

  /// No description provided for @explanationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Owner invested cash into the business'**
  String get explanationHint;

  /// No description provided for @journalLinesLabel.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get journalLinesLabel;

  /// No description provided for @accountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountLabel;

  /// No description provided for @selectAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Select account'**
  String get selectAccountHint;

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalLabel;

  /// No description provided for @differenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Out of balance by {amount}'**
  String differenceLabel(String amount);

  /// No description provided for @balancedLabel.
  ///
  /// In en, this message translates to:
  /// **'Balanced'**
  String get balancedLabel;

  /// No description provided for @postBlockerDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a description to post.'**
  String get postBlockerDescription;

  /// No description provided for @postBlockerIncompleteLine.
  ///
  /// In en, this message translates to:
  /// **'Each line needs an account and either a debit or a credit.'**
  String get postBlockerIncompleteLine;

  /// No description provided for @postBlockerTooFewLines.
  ///
  /// In en, this message translates to:
  /// **'Add at least two lines to post.'**
  String get postBlockerTooFewLines;

  /// No description provided for @postBlockerUnbalanced.
  ///
  /// In en, this message translates to:
  /// **'Total debits must equal total credits to post.'**
  String get postBlockerUnbalanced;

  /// No description provided for @validationAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid amount'**
  String get validationAmount;

  /// No description provided for @postEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Post this entry?'**
  String get postEntryTitle;

  /// No description provided for @postEntryMessage.
  ///
  /// In en, this message translates to:
  /// **'Posted entries can\'t be edited or deleted. To correct one later, reverse it.'**
  String get postEntryMessage;

  /// No description provided for @deleteDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete draft?'**
  String get deleteDraftTitle;

  /// No description provided for @deleteDraftMessage.
  ///
  /// In en, this message translates to:
  /// **'This draft will be removed.'**
  String get deleteDraftMessage;

  /// No description provided for @reverseEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Reverse {no}?'**
  String reverseEntryTitle(String no);

  /// No description provided for @reverseEntryMessage.
  ///
  /// In en, this message translates to:
  /// **'A new entry with debits and credits swapped will be posted on {date}.'**
  String reverseEntryMessage(DateTime date);

  /// No description provided for @actionChangeDate.
  ///
  /// In en, this message translates to:
  /// **'Change date'**
  String get actionChangeDate;

  /// No description provided for @reversalDateHelp.
  ///
  /// In en, this message translates to:
  /// **'Reversal date'**
  String get reversalDateHelp;

  /// No description provided for @entrySaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved'**
  String get entrySaved;

  /// No description provided for @entryPosted.
  ///
  /// In en, this message translates to:
  /// **'Posted as {no}'**
  String entryPosted(String no);

  /// No description provided for @entryReversed.
  ///
  /// In en, this message translates to:
  /// **'Reversal posted as {no}'**
  String entryReversed(String no);

  /// No description provided for @entryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Draft deleted'**
  String get entryDeleted;

  /// No description provided for @noEntries.
  ///
  /// In en, this message translates to:
  /// **'No journal entries yet.'**
  String get noEntries;

  /// No description provided for @noEntriesHint.
  ///
  /// In en, this message translates to:
  /// **'Record your first transaction with New entry.'**
  String get noEntriesHint;

  /// No description provided for @errorEntryNotBalanced.
  ///
  /// In en, this message translates to:
  /// **'Total debits must equal total credits.'**
  String get errorEntryNotBalanced;

  /// No description provided for @errorEntryNeedsTwoLines.
  ///
  /// In en, this message translates to:
  /// **'An entry needs at least two lines.'**
  String get errorEntryNeedsTwoLines;

  /// No description provided for @errorEntryAlreadyPosted.
  ///
  /// In en, this message translates to:
  /// **'This entry is already posted and can\'t be changed.'**
  String get errorEntryAlreadyPosted;

  /// No description provided for @errorEntryInactiveAccount.
  ///
  /// In en, this message translates to:
  /// **'One of the accounts is inactive. Activate it or choose another account.'**
  String get errorEntryInactiveAccount;

  /// No description provided for @errorFiscalYearClosed.
  ///
  /// In en, this message translates to:
  /// **'That date falls in a closed financial year.'**
  String get errorFiscalYearClosed;

  /// No description provided for @errorEntryAlreadyReversed.
  ///
  /// In en, this message translates to:
  /// **'This entry has already been reversed.'**
  String get errorEntryAlreadyReversed;

  /// No description provided for @errorEntryNotReversible.
  ///
  /// In en, this message translates to:
  /// **'Only posted general or adjusting entries can be reversed.'**
  String get errorEntryNotReversible;

  /// No description provided for @errorReversalBeforeOriginal.
  ///
  /// In en, this message translates to:
  /// **'The reversal can\'t be dated before the original entry.'**
  String get errorReversalBeforeOriginal;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @ledgerTitle.
  ///
  /// In en, this message translates to:
  /// **'General Ledger'**
  String get ledgerTitle;

  /// No description provided for @ledgerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each account\'s posted entries with a running balance'**
  String get ledgerSubtitle;

  /// No description provided for @trialBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Trial Balance'**
  String get trialBalanceTitle;

  /// No description provided for @trialBalanceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every account\'s balance as at a date; debits must equal credits'**
  String get trialBalanceSubtitle;

  /// No description provided for @fromDateLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromDateLabel;

  /// No description provided for @toDateLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toDateLabel;

  /// No description provided for @asOfDateLabel.
  ///
  /// In en, this message translates to:
  /// **'As at'**
  String get asOfDateLabel;

  /// No description provided for @asAtDate.
  ///
  /// In en, this message translates to:
  /// **'As at {date}'**
  String asAtDate(DateTime date);

  /// No description provided for @entryNoLabel.
  ///
  /// In en, this message translates to:
  /// **'Entry'**
  String get entryNoLabel;

  /// No description provided for @balanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balanceLabel;

  /// No description provided for @drShort.
  ///
  /// In en, this message translates to:
  /// **'Dr'**
  String get drShort;

  /// No description provided for @crShort.
  ///
  /// In en, this message translates to:
  /// **'Cr'**
  String get crShort;

  /// No description provided for @balanceBroughtForward.
  ///
  /// In en, this message translates to:
  /// **'Balance b/f'**
  String get balanceBroughtForward;

  /// No description provided for @balanceCarriedDown.
  ///
  /// In en, this message translates to:
  /// **'Balance c/d'**
  String get balanceCarriedDown;

  /// No description provided for @ledgerChooseAccount.
  ///
  /// In en, this message translates to:
  /// **'Choose an account to see its ledger.'**
  String get ledgerChooseAccount;

  /// No description provided for @ledgerNoActivity.
  ///
  /// In en, this message translates to:
  /// **'No posted entries in this period.'**
  String get ledgerNoActivity;

  /// No description provided for @adjustedLabel.
  ///
  /// In en, this message translates to:
  /// **'Adjusted'**
  String get adjustedLabel;

  /// No description provided for @unadjustedLabel.
  ///
  /// In en, this message translates to:
  /// **'Unadjusted'**
  String get unadjustedLabel;

  /// No description provided for @hideZeroBalancesLabel.
  ///
  /// In en, this message translates to:
  /// **'Hide zero balances'**
  String get hideZeroBalancesLabel;

  /// No description provided for @trialBalanceEmpty.
  ///
  /// In en, this message translates to:
  /// **'No posted entries up to this date.'**
  String get trialBalanceEmpty;

  /// No description provided for @trialBalanceAgrees.
  ///
  /// In en, this message translates to:
  /// **'Totals agree'**
  String get trialBalanceAgrees;

  /// No description provided for @trialBalanceDisagrees.
  ///
  /// In en, this message translates to:
  /// **'Totals differ by {amount}'**
  String trialBalanceDisagrees(String amount);

  /// No description provided for @abnormalBalanceHint.
  ///
  /// In en, this message translates to:
  /// **'Balance is on the opposite side to this account\'s normal balance'**
  String get abnormalBalanceHint;

  /// No description provided for @netProfit.
  ///
  /// In en, this message translates to:
  /// **'Net profit'**
  String get netProfit;

  /// No description provided for @netLoss.
  ///
  /// In en, this message translates to:
  /// **'Net loss'**
  String get netLoss;

  /// No description provided for @profitAndLossLabel.
  ///
  /// In en, this message translates to:
  /// **'Profit and loss'**
  String get profitAndLossLabel;

  /// No description provided for @financialPositionLabel.
  ///
  /// In en, this message translates to:
  /// **'Financial position'**
  String get financialPositionLabel;

  /// No description provided for @accountingEquation.
  ///
  /// In en, this message translates to:
  /// **'Assets = Liabilities + Equity + Net profit'**
  String get accountingEquation;

  /// No description provided for @recentEntriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent journal entries'**
  String get recentEntriesTitle;

  /// No description provided for @noPostedEntries.
  ///
  /// In en, this message translates to:
  /// **'No posted entries yet.'**
  String get noPostedEntries;

  /// No description provided for @skipLoginSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Opening the app…'**
  String get skipLoginSigningIn;

  /// No description provided for @skipLoginNotice.
  ///
  /// In en, this message translates to:
  /// **'Development mode: login is skipped and you are using an anonymous account.'**
  String get skipLoginNotice;

  /// No description provided for @anonymousUser.
  ///
  /// In en, this message translates to:
  /// **'Anonymous user'**
  String get anonymousUser;

  /// No description provided for @errorAnonymousDisabled.
  ///
  /// In en, this message translates to:
  /// **'Anonymous sign-ins are turned off in Supabase. Turn on \"Allow anonymous sign-ins\" under Authentication → Sign In / Providers, or set SKIP_LOGIN to false.'**
  String get errorAnonymousDisabled;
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
      <String>['en', 'ms'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ms':
      return AppLocalizationsMs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
