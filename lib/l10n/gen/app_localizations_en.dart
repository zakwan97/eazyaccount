// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'EazyAccounting';

  @override
  String get dashboardTitle => 'Dashboard';

  @override
  String get accountTitle => 'Account';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageLabel => 'Language';

  @override
  String get actionSave => 'Save';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionRetry => 'Retry';

  @override
  String get income => 'Income';

  @override
  String get expense => 'Expense';

  @override
  String get balance => 'Balance';

  @override
  String get transactions => 'Transactions';

  @override
  String greeting(String name) {
    return 'Hello, $name';
  }

  @override
  String transactionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: 'No transactions',
    );
    return '$_temp0';
  }

  @override
  String amount(double value) {
    final intl.NumberFormat valueNumberFormat = intl.NumberFormat.currency(
        locale: localeName, symbol: 'RM ', decimalDigits: 2);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String lastUpdated(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Last updated $dateString';
  }

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get actionOk => 'OK';

  @override
  String get errorTitle => 'Error';

  @override
  String get sessionExpiredTitle => 'Session expired';

  @override
  String get sessionExpiredMessage =>
      'Your session has expired. Please log in again.';

  @override
  String get chartOfAccountsTitle => 'Chart of Accounts';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get profileTitle => 'Profile';

  @override
  String get loginTitle => 'Log in';

  @override
  String get loginSubtitle => 'Sign in to manage your company\'s books.';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Register first, then set up your company.';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get fullNameLabel => 'Full name';

  @override
  String get actionLogin => 'Log in';

  @override
  String get actionRegister => 'Create account';

  @override
  String get actionLogout => 'Log out';

  @override
  String get noAccountPrompt => 'Don\'t have an account?';

  @override
  String get actionSignUp => 'Sign up';

  @override
  String get haveAccountPrompt => 'Already have an account?';

  @override
  String get checkEmailTitle => 'Confirm your email';

  @override
  String checkEmailMessage(String email) {
    return 'We sent a confirmation link to $email. Open it, then log in.';
  }

  @override
  String get validationRequired => 'This field is required';

  @override
  String get validationEmail => 'Enter a valid email';

  @override
  String get validationPasswordLength => 'Use at least 8 characters';

  @override
  String get validationPasswordMatch => 'Passwords do not match';

  @override
  String get validationAccountCode =>
      'Use 1–20 letters, digits, dots or dashes';

  @override
  String get errorInvalidCredentials => 'Incorrect email or password.';

  @override
  String get errorEmailNotConfirmed =>
      'Please confirm your email before logging in.';

  @override
  String get errorEmailTaken => 'An account with this email already exists.';

  @override
  String get errorWeakPassword =>
      'This password is too weak. Try a longer one.';

  @override
  String get errorTooManyAttempts =>
      'Too many attempts. Please wait a moment and try again.';

  @override
  String get errorNetwork => 'Can\'t reach the server. Check your connection.';

  @override
  String get errorNoPermission => 'You don\'t have permission to do this.';

  @override
  String get errorAlreadyHasCompany => 'Your account already has a company.';

  @override
  String get errorAccountCodeTaken => 'Another account already uses this code.';

  @override
  String get errorAccountInUse =>
      'This account is used in journal entries. Deactivate it instead.';

  @override
  String get companySetupTitle => 'Set up your company';

  @override
  String get companySetupSubtitle =>
      'We\'ll create a standard chart of accounts that you can edit later.';

  @override
  String get companyNameLabel => 'Company name';

  @override
  String get registrationNoLabel => 'Registration no. (optional)';

  @override
  String get fiscalYearStartLabel => 'Financial year starts in';

  @override
  String get actionCreateCompany => 'Create company';

  @override
  String get companyLoadFailed => 'Couldn\'t load your company.';

  @override
  String get accountTypeAsset => 'Assets';

  @override
  String get accountTypeLiability => 'Liabilities';

  @override
  String get accountTypeEquity => 'Equity';

  @override
  String get accountTypeRevenue => 'Revenue';

  @override
  String get accountTypeExpense => 'Expenses';

  @override
  String get balanceDebit => 'Debit';

  @override
  String get balanceCredit => 'Credit';

  @override
  String get contraLabel => 'Contra';

  @override
  String get contraAccountLabel => 'Contra account';

  @override
  String normalBalanceHint(String side) {
    return 'Normal balance: $side';
  }

  @override
  String get inactiveLabel => 'Inactive';

  @override
  String get showInactiveLabel => 'Show inactive';

  @override
  String get searchAccountsHint => 'Search code or name';

  @override
  String get accountCodeLabel => 'Code';

  @override
  String get accountNameLabel => 'Account name';

  @override
  String get accountTypeLabel => 'Type';

  @override
  String get descriptionLabel => 'Description (optional)';

  @override
  String get activeLabel => 'Active';

  @override
  String get addAccountTitle => 'New account';

  @override
  String get editAccountTitle => 'Edit account';

  @override
  String get actionAddAccount => 'Add account';

  @override
  String get actionDeactivate => 'Deactivate';

  @override
  String get actionActivate => 'Activate';

  @override
  String get deleteAccountTitle => 'Delete account?';

  @override
  String deleteAccountMessage(String code, String name) {
    return 'Delete $code $name? This can\'t be undone.';
  }

  @override
  String get accountSaved => 'Account saved';

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get noAccountsFound => 'No accounts match your search.';

  @override
  String accountCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String get roleLabel => 'Role';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleAccountant => 'Accountant';

  @override
  String get roleViewer => 'Viewer';

  @override
  String get companyLabel => 'Company';

  @override
  String get viewOnlyNotice => 'You have view-only access.';

  @override
  String get languageSystem => 'Device default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageMalay => 'Bahasa Melayu';

  @override
  String get journalTitle => 'General Journal';

  @override
  String get navJournal => 'Journal';

  @override
  String get filterAll => 'All';

  @override
  String get filterDrafts => 'Drafts';

  @override
  String get filterPosted => 'Posted';

  @override
  String get statusDraft => 'Draft';

  @override
  String get entryTypeGeneral => 'General';

  @override
  String get entryTypeAdjusting => 'Adjusting';

  @override
  String get entryTypeClosing => 'Closing';

  @override
  String get entryTypeReversing => 'Reversing';

  @override
  String reversedByLabel(String no) {
    return 'Reversed by $no';
  }

  @override
  String reversesLabel(String no) {
    return 'Reverses $no';
  }

  @override
  String get newEntryTitle => 'New journal entry';

  @override
  String get editEntryTitle => 'Edit draft';

  @override
  String get actionNewEntry => 'New entry';

  @override
  String get actionSaveDraft => 'Save draft';

  @override
  String get actionPost => 'Post';

  @override
  String get actionReverse => 'Reverse';

  @override
  String get actionAddLine => 'Add line';

  @override
  String get actionLoadMore => 'Load more';

  @override
  String get entryDateLabel => 'Date';

  @override
  String get entryTypeLabel => 'Entry type';

  @override
  String get referenceLabel => 'Reference (optional)';

  @override
  String get explanationLabel => 'Description';

  @override
  String get explanationHint => 'e.g. Owner invested cash into the business';

  @override
  String get journalLinesLabel => 'Lines';

  @override
  String get accountLabel => 'Account';

  @override
  String get selectAccountHint => 'Select account';

  @override
  String get totalLabel => 'Total';

  @override
  String differenceLabel(String amount) {
    return 'Out of balance by $amount';
  }

  @override
  String get balancedLabel => 'Balanced';

  @override
  String get postBlockerDescription => 'Add a description to post.';

  @override
  String get postBlockerIncompleteLine =>
      'Each line needs an account and either a debit or a credit.';

  @override
  String get postBlockerTooFewLines => 'Add at least two lines to post.';

  @override
  String get postBlockerUnbalanced =>
      'Total debits must equal total credits to post.';

  @override
  String get validationAmount => 'Invalid amount';

  @override
  String get postEntryTitle => 'Post this entry?';

  @override
  String get postEntryMessage =>
      'Posted entries can\'t be edited or deleted. To correct one later, reverse it.';

  @override
  String get deleteDraftTitle => 'Delete draft?';

  @override
  String get deleteDraftMessage => 'This draft will be removed.';

  @override
  String reverseEntryTitle(String no) {
    return 'Reverse $no?';
  }

  @override
  String reverseEntryMessage(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'A new entry with debits and credits swapped will be posted on $dateString.';
  }

  @override
  String get actionChangeDate => 'Change date';

  @override
  String get reversalDateHelp => 'Reversal date';

  @override
  String get entrySaved => 'Draft saved';

  @override
  String entryPosted(String no) {
    return 'Posted as $no';
  }

  @override
  String entryReversed(String no) {
    return 'Reversal posted as $no';
  }

  @override
  String get entryDeleted => 'Draft deleted';

  @override
  String get noEntries => 'No journal entries yet.';

  @override
  String get noEntriesHint => 'Record your first transaction with New entry.';

  @override
  String get errorEntryNotBalanced => 'Total debits must equal total credits.';

  @override
  String get errorEntryNeedsTwoLines => 'An entry needs at least two lines.';

  @override
  String get errorEntryAlreadyPosted =>
      'This entry is already posted and can\'t be changed.';

  @override
  String get errorEntryInactiveAccount =>
      'One of the accounts is inactive. Activate it or choose another account.';

  @override
  String get errorFiscalYearClosed =>
      'That date falls in a closed financial year.';

  @override
  String get errorEntryAlreadyReversed =>
      'This entry has already been reversed.';

  @override
  String get errorEntryNotReversible =>
      'Only posted general or adjusting entries can be reversed.';

  @override
  String get errorReversalBeforeOriginal =>
      'The reversal can\'t be dated before the original entry.';

  @override
  String get navReports => 'Reports';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get ledgerTitle => 'General Ledger';

  @override
  String get ledgerSubtitle =>
      'Each account\'s posted entries with a running balance';

  @override
  String get trialBalanceTitle => 'Trial Balance';

  @override
  String get trialBalanceSubtitle =>
      'Every account\'s balance as at a date; debits must equal credits';

  @override
  String get fromDateLabel => 'From';

  @override
  String get toDateLabel => 'To';

  @override
  String get asOfDateLabel => 'As at';

  @override
  String asAtDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'As at $dateString';
  }

  @override
  String get entryNoLabel => 'Entry';

  @override
  String get balanceLabel => 'Balance';

  @override
  String get drShort => 'Dr';

  @override
  String get crShort => 'Cr';

  @override
  String get balanceBroughtForward => 'Balance b/f';

  @override
  String get balanceCarriedDown => 'Balance c/d';

  @override
  String get ledgerChooseAccount => 'Choose an account to see its ledger.';

  @override
  String get ledgerNoActivity => 'No posted entries in this period.';

  @override
  String get adjustedLabel => 'Adjusted';

  @override
  String get unadjustedLabel => 'Unadjusted';

  @override
  String get hideZeroBalancesLabel => 'Hide zero balances';

  @override
  String get trialBalanceEmpty => 'No posted entries up to this date.';

  @override
  String get trialBalanceAgrees => 'Totals agree';

  @override
  String trialBalanceDisagrees(String amount) {
    return 'Totals differ by $amount';
  }

  @override
  String get abnormalBalanceHint =>
      'Balance is on the opposite side to this account\'s normal balance';

  @override
  String get netProfit => 'Net profit';

  @override
  String get netLoss => 'Net loss';

  @override
  String get profitAndLossLabel => 'Profit and loss';

  @override
  String get financialPositionLabel => 'Financial position';

  @override
  String get accountingEquation => 'Assets = Liabilities + Equity + Net profit';

  @override
  String get recentEntriesTitle => 'Recent journal entries';

  @override
  String get noPostedEntries => 'No posted entries yet.';

  @override
  String get skipLoginSigningIn => 'Opening the app…';

  @override
  String get skipLoginNotice =>
      'Development mode: login is skipped and you are using an anonymous account.';

  @override
  String get anonymousUser => 'Anonymous user';

  @override
  String get errorAnonymousDisabled =>
      'Anonymous sign-ins are turned off in Supabase. Turn on \"Allow anonymous sign-ins\" under Authentication → Sign In / Providers, or set SKIP_LOGIN to false.';
}
