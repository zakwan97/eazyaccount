# Graph Report - upsi_accounting  (2026-12-13)

## Corpus Check
- 274 files · ~155,149 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 67 file(s) not represented in the graph (top: (none) 10, .xml 9, .ttf 9)

## Summary
- 6083 nodes · 8489 edges · 190 communities (165 shown, 25 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 26 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d953b317`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- L10n Base Strings
- L10n English Strings
- L10n Malay Strings
- Color Constants
- Spacing Sizer
- Statement Models
- Auth Pages & Gates
- Custom Text Field
- Report Models
- package:flutter/material.dart
- POS ViewModel
- Company Setup Gate
- Sales Models
- ../../../l10n/l10n.dart
- Util Helpers
- Sell & Checkout Pages
- Journal Entry Model
- journal_page.dart
- Sales Tests
- Journal Entry Form VM
- Inventory Tests
- Team Tests
- Guided Entry VM
- Spend & Expense Categories UI
- Onboarding VM
- Expense Tests
- macOS Runner & Plugins
- Account Model & Enums
- Buy Stock VM
- Dashboard VM
- Expense Form VM
- Journal Form Page
- Financial Statements Pages
- Alert Dialog Widget
- Stock VM
- Shop Tests
- Year-End Closing VM
- Expenses List VM
- Linux Runner
- Inventory Models
- Report PDF Export
- Date Picker & Journal Tests
- Accounts & Report Page Tests
- Owner Money VM
- Account Form Dialog
- Account Gate & Admin Home
- Expanded Button Widget
- App Bootstrap & L10n
- Report Widgets
- ../model/network/error_model.dart
- Windows CI Workflow
- Expense Models
- Period & Closing Tests
- Admin Tests
- home_shell.dart
- Journal List VM
- Journal Repository
- Statement Sheets
- Dashboard & Shell Tests
- User Dashboard Page
- Period Report VM
- Auth & Company Tests
- Chart of Accounts Page
- Stock Page
- Chart of Accounts VM
- Company VM
- Model & PDF Tests
- Ledger VM
- Admin Users Page
- Private Widget States
- Journal Line Row
- Members & Audit Log VMs
- Theme & Field Label
- Form Fields
- Trial Balance VM
- Report/Admin/Auth Services
- Responsive Layout
- Error Model
- Recipe VM
- Payment Methods VM
- guided_entry_page.dart
- Account Repository & Service
- Win32 Window Impl
- Report VM Tests
- Inventory Widgets
- Windows Flutter Window
- Auth VM
- Expense Categories VM
- Menu Page
- Admin Users VM
- Expense Form Page
- Team Models
- Ledger Page
- Company Model & Permissions
- Team Repository & Service
- BaseServices
- Members Page
- Admin Account VM
- Money Field
- Stock Count VM
- Journal VM Tests
- Onboarding Page
- Build Info & System UI
- Journal Entry Card
- App Init & Supabase
- Admin Models
- Inventory Repository
- Buy Stock Page
- Chart of Accounts Tests
- Pubspec Dependencies
- Auth Repository
- Report Repository
- Sales Services
- Trial Balance Page
- Year-End Closing Page
- Products VM
- Win32 Window API
- Spend Widgets
- Payment Method Model
- expense_categories_page.dart
- More Page Hub
- BurgerBoss Plan: UI & RPCs
- Windows Runner Main
- Sales Repository
- Expense Services
- Shared Private Widgets
- Audit Log Page
- MVVM Pattern Doc
- Expense Repository
- BurgerBoss Plan: Ops Tables
- MyResponse Wrapper
- Sales Report VM
- Inventory Services
- Account Tile
- Summary Card
- BurgerBoss Plan: Chart of Accounts
- Money Utility
- Native CMake Build
- Shop Repository
- Web Manifest
- Account Labels
- Admin Repository
- Expense Labels
- Journal Services
- Launcher Icons Config
- Win32 Message Types
- Project Toolchain Rules
- Windows Plugin Registrant
- String & Validator Extensions
- Pubspec Flutter Assets
- ProductCategoryModel
- Pubspec Metadata
- BurgerBoss Plan: Screens
- Date Helpers
- AppLocalizations Delegate
- Shop Labels
- App Config Flags
- Web Icon Config
- Lint Options
- Dev Dependencies
- Windows Icon Config
- Win32 Point
- Win32 Size
- Android MainActivity
- Number Formatting Ext
- JSON Parsing Ext
- Fake Account Repositories
- owner_money_page.dart
- sales_pages_test.dart
- Admin Access Test Script
- Web Entry Bootstrap
- iOS Launch Assets
- Project README
- app_date_picker.dart
- with_controllers.dart
- int?
- SaleStatus
- JournalRepository
- receipts_permission/run.sh

## God Nodes (most connected - your core abstractions)
1. `CompanyViewModel` - 93 edges
2. `BaseStatefulState` - 39 edges
3. `BaseStatefulPage` - 38 edges
4. `AuthViewModel` - 34 edges
5. `ErrorModel` - 31 edges
6. `BaseViewModel` - 30 edges
7. `Win32Window` - 27 edges
8. `PosViewModel` - 17 edges
9. `AccountRepository` - 17 edges
10. `AccountViewModel` - 17 edges

## Surprising Connections (you probably didn't know these)
- `Migration B: operations core tables` --conceptually_related_to--> `supabase/migrations applied in filename order`  [INFERRED]
  docs/burgerboss_plan.md → CLAUDE.md
- `APPLY_STANDARD_SETTINGS (Windows)` --semantically_similar_to--> `APPLY_STANDARD_SETTINGS (Linux)`  [INFERRED] [semantically similar]
  windows/CMakeLists.txt → linux/CMakeLists.txt
- `flutter_assemble target (Windows)` --semantically_similar_to--> `flutter_assemble target (Linux)`  [INFERRED] [semantically similar]
  windows/flutter/CMakeLists.txt → linux/flutter/CMakeLists.txt
- `gen-l10n en/ms localization` --semantically_similar_to--> `context.l10n / S.current strings`  [INFERRED] [semantically similar]
  CLAUDE.md → docs/viewmodel_provider_pattern.md
- `FakeReportRepository` --inherits--> `ReportRepository`  [EXTRACTED]
  test/viewmodel/report_view_models_test.dart → lib/app/repository/report_repository.dart

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Operational RPCs that post journal entries** — docs_burgerboss_plan_record_sale, docs_burgerboss_plan_void_sale, docs_burgerboss_plan_record_expense, docs_burgerboss_plan_record_stock_purchase, docs_burgerboss_plan_record_stock_adjustment, docs_burgerboss_plan_record_owner_transaction, docs_burgerboss_plan_setup_opening_balances [EXTRACTED 1.00]
- **MVVM layer stack (View-ViewModel-Repository-Services-MyResponse)** — docs_viewmodel_provider_pattern_base_stateful_page, docs_viewmodel_provider_pattern_base_view_model, docs_viewmodel_provider_pattern_repository_layer, docs_viewmodel_provider_pattern_base_services, docs_viewmodel_provider_pattern_my_response [EXTRACTED 1.00]
- **Windows native build pipeline** — windows_cmakelists_upsi_accounting_project, windows_runner_cmakelists_runner_executable, windows_flutter_cmakelists_flutter_wrapper_app, windows_flutter_cmakelists_flutter_assemble [EXTRACTED 1.00]

## Communities (190 total, 25 thin omitted)

### Community 0 - "L10n Base Strings"
Cohesion: 0.00
Nodes (696): abnormalBalanceHint, accountCodeLabel, accountCount, accountDeleted, accountDisabledMessage, accountDisabledReason, accountDisabledTitle, accountGroupLabel (+688 more)

### Community 1 - "L10n English Strings"
Cohesion: 0.00
Nodes (688): abnormalBalanceHint, accountCodeLabel, accountCount, accountDeleted, accountDisabledMessage, accountDisabledReason, accountDisabledTitle, accountGroupLabel (+680 more)

### Community 2 - "L10n Malay Strings"
Cohesion: 0.00
Nodes (688): abnormalBalanceHint, accountCodeLabel, accountCount, accountDeleted, accountDisabledMessage, accountDisabledReason, accountDisabledTitle, accountGroupLabel (+680 more)

### Community 3 - "Color Constants"
Cohesion: 0.01
Nodes (144): actionButtonBg, actionCriticalDefault, actionCriticalDisabled, actionCriticalHovered, actionCriticalPressed, actionPrimaryDefault, actionPrimaryDisabled, actionPrimaryHovered (+136 more)

### Community 4 - "Spacing Sizer"
Cohesion: 0.02
Nodes (92): AppSizer, none, sp1, sp10, sp100, sp105, sp11, sp110 (+84 more)

### Community 5 - "Statement Models"
Cohesion: 0.03
Nodes (71): accountId, activity, adjusted, adjustment, amount, asOf, balances, capitalBeforeProfit (+63 more)

### Community 6 - "Auth Pages & Gates"
Cohesion: 0.03
Nodes (60): providerAssets, build, child, AuthGate, _AuthGateState, _AutoSignInPage, build, createState (+52 more)

### Community 7 - "Custom Text Field"
Cohesion: 0.03
Nodes (56): CustomTextFormFieldTheme, autoCorrect, autofillHints, autofocus, autoFormatLeadingDecimal, autoValidateMode, _border, build (+48 more)

### Community 8 - "Report Models"
Cohesion: 0.03
Nodes (60): accountId, _activity, amount, asOf, assets, balance, broughtDown, cashIn (+52 more)

### Community 9 - "package:flutter/material.dart"
Cohesion: 0.05
Nodes (31): JournalEntryModel, build, entry, onTap, RecentEntryTile, build, HubItem, HubList (+23 more)

### Community 10 - "POS ViewModel"
Cohesion: 0.05
Nodes (56): accounts, _act, add, addPayment, cardPayout, checkout, clearCart, companyId (+48 more)

### Community 11 - "Company Setup Gate"
Cohesion: 0.06
Nodes (41): body, build, CompanyGate, _CompanyGateState, _CompanyLoadPage, _CompanyLoadPageState, createState, initState (+33 more)

### Community 12 - "Sales Models"
Cohesion: 0.04
Nodes (46): accountId, amount, average, CartLine, categoryId, count, date, discount (+38 more)

### Community 13 - "../../../l10n/l10n.dart"
Cohesion: 0.08
Nodes (20): appbar, body, createState, _push, appbar, createState, _roleLabel, _systemLanguage (+12 more)

### Community 14 - "Util Helpers"
Cohesion: 0.04
Nodes (46): copyToClipboard, decimalPlace, formatBytesInBinary, formatBytesInDecimal, formatLeadingDecimal, fromJson, getBaseCurrencyAmount, getDecimalStringPattern (+38 more)

### Community 15 - "Sell & Checkout Pages"
Cohesion: 0.06
Nodes (38): appbar, body, CheckoutPage, _CheckoutPageState, _complete, createState, open, _paymentsVersion (+30 more)

### Community 16 - "Journal Entry Model"
Cohesion: 0.05
Nodes (39): accountCode, accountId, accountName, canReverse, copyWith, credit, date, debit (+31 more)

### Community 17 - "journal_page.dart"
Cohesion: 0.13
Nodes (16): appbar, body, _confirm, createState, _entries, _filters, floatingActionButton, initState (+8 more)

### Community 18 - "Sales Tests"
Cohesion: 0.07
Nodes (26): acct, beef, burgers, cardM, cashM, cheese, fries, getCategories (+18 more)

### Community 19 - "Journal Entry Form VM"
Cohesion: 0.07
Nodes (40): accounts, addLine, companyId, _accounts, _existingId, isEdit, _journal, loadAccounts (+32 more)

### Community 20 - "Inventory Tests"
Cohesion: 0.05
Nodes (31): company, ensureVisible, load, main, _pump, pumpAndSettle, pumpWidget, tap (+23 more)

### Community 21 - "Team Tests"
Cohesion: 0.05
Nodes (26): main, c, ensureVisible, load, main, _pump, pumpAndSettle, pumpWidget (+18 more)

### Community 22 - "Guided Entry VM"
Cohesion: 0.05
Nodes (36): GuidedTemplateLabel, _account, _accounts, amount, canSave, _cash, companyId, creditAllowed (+28 more)

### Community 23 - "Spend & Expense Categories UI"
Cohesion: 0.13
Nodes (19): appbar, body, build, _cancel, _canEdit, createState, _details, floatingActionButton (+11 more)

### Community 24 - "Onboarding VM"
Cohesion: 0.08
Nodes (35): _accounts, back, code, companyId, finish, group, matches, next (+27 more)

### Community 25 - "Expense Tests"
Cohesion: 0.06
Nodes (27): company, ensureVisible, load, main, _pump, pumpAndSettle, pumpWidget, tap (+19 more)

### Community 26 - "macOS Runner & Plugins"
Cohesion: 0.06
Nodes (17): app_links, Cocoa, file_selector_macos, Flutter, FlutterMacOS, Foundation, AppDelegate, RunnerTests (+9 more)

### Community 27 - "Account Model & Enums"
Cohesion: 0.06
Nodes (28): AccountDraft, AccountModel, activity, code, copyWith, credit, defaultActivity, defaultFor (+20 more)

### Community 28 - "Buy Stock VM"
Cohesion: 0.09
Nodes (30): accounts, addItem, companyId, _accounts, _inventory, removeLine, save, setCost (+22 more)

### Community 29 - "Dashboard VM"
Cohesion: 0.10
Nodes (31): PeriodActivityModel, _inventory, _journal, load, recentCount, _reports, reset, _state (+23 more)

### Community 30 - "Expense Form VM"
Cohesion: 0.09
Nodes (29): accounts, companyId, _accounts, _expenses, save, setAmount, setCategory, setDate (+21 more)

### Community 31 - "Journal Form Page"
Cohesion: 0.08
Nodes (23): appbar, body, _bottomBar, _confirmPost, createState, _description, _descriptionFocus, dispose (+15 more)

### Community 32 - "Financial Statements Pages"
Cohesion: 0.06
Nodes (32): appbar, body, createState, dispose, FinancialStatementsPage, _FinancialStatementsPageState, initialTab, initState (+24 more)

### Community 33 - "Alert Dialog Widget"
Cohesion: 0.06
Nodes (30): actions, build, _buildActions, _buildBody, _buildHeader, cancelButtonText, cancelButtonTheme, _canConfirm (+22 more)

### Community 34 - "Stock VM"
Cohesion: 0.09
Nodes (30): accounts, _act, companyId, _accounts, _inventory, load, movements, paySupplier (+22 more)

### Community 35 - "Shop Tests"
Cohesion: 0.07
Nodes (21): c, company, ensureVisible, load, main, _pump, pumpAndSettle, pumpWidget (+13 more)

### Community 36 - "Year-End Closing VM"
Cohesion: 0.09
Nodes (28): _accounts, capitalCode, close, companyId, incomeSummaryCode, _loadPreview, _reports, selectYear (+20 more)

### Community 37 - "Expenses List VM"
Cohesion: 0.09
Nodes (29): accounts, expenses, _act, companyId, _accounts, _expenses, load, moveMonth (+21 more)

### Community 38 - "Linux Runner"
Cohesion: 0.08
Nodes (13): fl_register_plugins(), main(), my_application_activate(), my_application_class_init(), my_application_dispose(), my_application_init(), my_application_local_command_line(), my_application_new() (+5 more)

### Community 39 - "Inventory Models"
Cohesion: 0.06
Nodes (29): accountId, avgUnitCost, copyWith, count, date, format, fromJson, id (+21 more)

### Community 40 - "Report PDF Export"
Cohesion: 0.06
Nodes (29): _balance, _check, companyName, _date, _document, financialStatements, _grey, _highlight (+21 more)

### Community 41 - "Date Picker & Journal Tests"
Cohesion: 0.09
Nodes (16): _amount, company, ensureVisible, enterText, field, load, main, _pickAccount (+8 more)

### Community 42 - "Accounts & Report Page Tests"
Cohesion: 0.12
Nodes (9): company, companyRepo, load, main, _pump, pumpAndSettle, pumpWidget, role (+1 more)

### Community 43 - "Owner Money VM"
Cohesion: 0.09
Nodes (28): accountName, _accounts, companyId, credit, debit, EntryPreviewLine, save, setAmount (+20 more)

### Community 44 - "Account Form Dialog"
Cohesion: 0.07
Nodes (28): CashFlowActivity, account, AccountFormDialog, _AccountFormDialogState, build, _cashFlowActivity, _code, _codeFocus (+20 more)

### Community 45 - "Account Gate & Admin Home"
Cohesion: 0.09
Nodes (24): AdminHomePage, badge, build, _ChoiceCard, hint, icon, onTap, _openUsers (+16 more)

### Community 46 - "Expanded Button Widget"
Cohesion: 0.07
Nodes (26): ExpandedButtonTheme, backgroundColor, borderColor, build, _controller, createState, disable, dispose (+18 more)

### Community 47 - "App Bootstrap & L10n"
Cohesion: 0.07
Nodes (13): buildTransitions, CustomPageRouteTwo, customTransitionDuration, fullscreenDialog, transitionDuration, AppLocalizationsX, current, l10n (+5 more)

### Community 48 - "Report Widgets"
Cohesion: 0.07
Nodes (29): alignEnd, amount, asOf, bold, build, color, doubleRule, failText (+21 more)

### Community 49 - "../model/network/error_model.dart"
Cohesion: 0.09
Nodes (24): ErrorModel, appbar, body, createState, initState, open, _save, _signedRm (+16 more)

### Community 50 - "Windows CI Workflow"
Cohesion: 0.07
Nodes (28): runs-on, steps, timeout-minutes, concurrency, cancel-in-progress, group, SUPABASE_PUBLISHABLE_KEY, SUPABASE_URL (+20 more)

### Community 51 - "Expense Models"
Cohesion: 0.06
Nodes (31): accountId, amount, bytes, categoryId, contentType, date, ExpenseCategoryModel, ExpenseStatus (+23 more)

### Community 52 - "Period & Closing Tests"
Cohesion: 0.08
Nodes (15): company, load, main, _period, _pump, pumpAndSettle, pumpWidget, capital (+7 more)

### Community 53 - "Admin Tests"
Cohesion: 0.08
Nodes (17): ensureVisible, main, _pump, pumpAndSettle, pumpWidget, tap, _tap, account (+9 more)

### Community 54 - "home_shell.dart"
Cohesion: 0.12
Nodes (10): build, createState, HomeShell, _HomeShellState, _index, _page, _roleTabs, _Tab (+2 more)

### Community 55 - "Journal List VM"
Cohesion: 0.11
Nodes (23): deleteDraft, load, loadMore, post, _repository, reset, reverse, setFilter (+15 more)

### Community 56 - "Journal Repository"
Cohesion: 0.09
Nodes (20): EntryType, date, deleteDraft, description, getEntries, getEntry, id, JournalFilter (+12 more)

### Community 57 - "Statement Sheets"
Cohesion: 0.09
Nodes (25): bold, cashFlows, changesInEquity, doubleRule, financialPosition, indent, inner, l10n (+17 more)

### Community 58 - "Dashboard & Shell Tests"
Cohesion: 0.08
Nodes (14): company, journal, load, main, pumpAndSettle, _pumpAt, pumpWidget, sizes (+6 more)

### Community 59 - "User Dashboard Page"
Cohesion: 0.09
Nodes (20): appbar, body, _buyStock, createState, initState, _monthCard, _ownerMoney, _recentList (+12 more)

### Community 60 - "Period Report VM"
Cohesion: 0.10
Nodes (23): CashFlowStatement, FinancialStatements, WorksheetModel, _clampToYear, companyId, fiscalYearStartMonth, load, _repository (+15 more)

### Community 61 - "Auth & Company Tests"
Cohesion: 0.08
Nodes (22): CompanyRepository, anonymousCalls, anonymousResult, changes, createCompany, createResult, _dummy, FakeCompanyRepository (+14 more)

### Community 62 - "Chart of Accounts Page"
Cohesion: 0.07
Nodes (29): appbar, body, ChartOfAccountsPage, _ChartOfAccountsPageState, _confirmDelete, createState, dispose, floatingActionButton (+21 more)

### Community 63 - "Stock Page"
Cohesion: 0.12
Nodes (21): appbar, body, build, _buy, _can, _canEdit, _count, createState (+13 more)

### Community 64 - "Chart of Accounts VM"
Cohesion: 0.11
Nodes (22): delete, _finishSave, load, loadTemplates, _repository, reset, save, setActive (+14 more)

### Community 65 - "Company VM"
Cohesion: 0.12
Nodes (19): create, join, load, _repository, reset, _state, _updateState, can (+11 more)

### Community 66 - "Model & PDF Tests"
Cohesion: 0.06
Nodes (15): main, expectPdf, main, adjustedRows, main, tb, unadjustedRows, yearEnd (+7 more)

### Community 67 - "Ledger VM"
Cohesion: 0.11
Nodes (22): LedgerModel, accounts, companyId, _accounts, _load, refresh, _reports, selectAccount (+14 more)

### Community 68 - "Admin Users Page"
Cohesion: 0.10
Nodes (23): _actionLabel, actions, _actionsFor, appbar, body, build, _confirm, createState (+15 more)

### Community 69 - "Private Widget States"
Cohesion: 0.15
Nodes (16): _DisableDialog, _DisableDialogState, QtyField, _QtyFieldState, _AccountPickerSheet, _AccountPickerSheetState, ExportPdfButton, _ExportPdfButtonState (+8 more)

### Community 70 - "Journal Line Row"
Cohesion: 0.09
Nodes (22): JournalLineDraft, account, accounts, _amountField, build, compact, createState, _credit (+14 more)

### Community 71 - "Members & Audit Log VMs"
Cohesion: 0.09
Nodes (19): TeamRepository, GetOrNull, companyId, entries, isLoading, load, _team, companyId (+11 more)

### Community 72 - "Theme & Field Label"
Cohesion: 0.09
Nodes (13): AppTheme, defaultTheme, getDefaultInputBorder, getErrorInputBorder, build, fieldInfo, FieldLabel, FieldLabelNew (+5 more)

### Community 73 - "Form Fields"
Cohesion: 0.09
Nodes (21): accountCode, appFieldTextStyle, appInputDecoration, build, child, chipLabelStyle, code, _email (+13 more)

### Community 74 - "Trial Balance VM"
Cohesion: 0.13
Nodes (19): TrialBalanceModel, companyId, load, _repository, setAsOf, setHideZero, setMode, _state (+11 more)

### Community 75 - "Report/Admin/Auth Services"
Cohesion: 0.09
Nodes (20): listUsers, myAccount, setAdmin, setStatus, acceptInvite, createCompany, getMyMembership, _membersTable (+12 more)

### Community 76 - "Responsive Layout"
Cohesion: 0.09
Nodes (16): build, child, designSize, expanded, fontSizeResolver, fromWidth, isCompact, isExpanded (+8 more)

### Community 77 - "Error Model"
Cohesion: 0.10
Nodes (19): code, errorMessage, errorMessageOf, forbidden, hashCode, HttpErrorCode, isUrgent, none (+11 more)

### Community 78 - "Recipe VM"
Cohesion: 0.10
Nodes (19): ProductModel, add, companyId, cost, costOf, _inventory, isLoading, isSaving (+11 more)

### Community 79 - "Payment Methods VM"
Cohesion: 0.12
Nodes (17): ShopRepository, accounts, companyId, _accounts, load, _save, setAccount, setActive (+9 more)

### Community 80 - "guided_entry_page.dart"
Cohesion: 0.06
Nodes (32): BaseStatefulPage, BaseStatefulState, BooksPage, _BooksPageState, appbar, body, createState, dispose (+24 more)

### Community 81 - "Account Repository & Service"
Cohesion: 0.10
Nodes (17): AccountTemplateModel, createAccount, deleteAccount, getAccounts, getTemplates, _mapError, _services, setActive (+9 more)

### Community 82 - "Win32 Window Impl"
Cohesion: 0.13
Nodes (7): Win32Window::Destroy(), EnableNonClientDpiScaling, Scale(), Win32Window::Win32Window(), WindowClassRegistrar, class_registered_, instance_

### Community 83 - "Report VM Tests"
Cohesion: 0.09
Nodes (17): cashFlowResult, closeFiscalYear, closeResult, fiscalYears, getCashFlow, getFiscalYears, getLedger, getPeriodActivity (+9 more)

### Community 84 - "Inventory Widgets"
Cohesion: 0.10
Nodes (20): MovementKind, StockUnit, build, _c, createState, dispose, hint, initial (+12 more)

### Community 85 - "Windows Flutter Window"
Cohesion: 0.11
Nodes (6): FlutterWindow::OnDestroy(), FlutterWindow, flutter_controller_, FlutterWindow::FlutterWindow(), project_, Win32Window::OnDestroy()

### Community 86 - "Auth VM"
Cohesion: 0.10
Nodes (16): dispose, email, fullName, _isLoggingOut, _isSignedIn, _isSubmitting, login, logout (+8 more)

### Community 87 - "Expense Categories VM"
Cohesion: 0.15
Nodes (16): ExpenseRepository, accounts, companyId, _accounts, _expenses, load, save, _state (+8 more)

### Community 88 - "Menu Page"
Cohesion: 0.13
Nodes (15): appbar, body, _canEdit, closed, createState, _editCategory, _editProduct, floatingActionButton (+7 more)

### Community 89 - "Admin Users VM"
Cohesion: 0.10
Nodes (19): AccountStatus, AccountStatusLabel, _act, approve, countOf, disable, enable, filter (+11 more)

### Community 90 - "Expense Form Page"
Cohesion: 0.13
Nodes (17): appbar, body, createState, dispose, ExpenseFormPage, _ExpenseFormPageState, _formKey, _hasCamera (+9 more)

### Community 91 - "Team Models"
Cohesion: 0.11
Nodes (17): MemberRole, action, actorEmail, at, AuditLogModel, code, details, email (+9 more)

### Community 92 - "Ledger Page"
Cohesion: 0.13
Nodes (16): appbar, body, _compactRows, createState, _filters, initState, _ledger, LedgerPage (+8 more)

### Community 93 - "Company Model & Permissions"
Cohesion: 0.11
Nodes (17): assignable, can, canEditBooks, company, CompanyModel, currency, fiscalYearStartMonth, fromJson (+9 more)

### Community 94 - "Team Repository & Service"
Cohesion: 0.11
Nodes (15): createInvite, getAuditLogs, getInvites, getMembers, _mapError, removeMember, _services, setRole (+7 more)

### Community 95 - "BaseServices"
Cohesion: 0.14
Nodes (12): acceptInvite, createCompany, getMyMembership, _services, AdminServices, AuthServices, BaseServices, CompanyServices (+4 more)

### Community 96 - "Members Page"
Cohesion: 0.13
Nodes (17): appbar, body, _canManage, createState, floatingActionButton, initState, _invite, _MemberAction (+9 more)

### Community 97 - "Admin Account VM"
Cohesion: 0.11
Nodes (13): _account, backToAdminMenu, enterDashboard, _inDashboard, isAdmin, _isLoading, load, _loadFailed (+5 more)

### Community 98 - "Money Field"
Cohesion: 0.12
Nodes (15): autofocus, build, _controller, createState, dispose, enabled, hint, initialCents (+7 more)

### Community 99 - "Stock Count VM"
Cohesion: 0.11
Nodes (15): InventoryRepository, companyId, counted, difference, differenceValue, _inventory, isLoading, isSaving (+7 more)

### Community 100 - "Journal VM Tests"
Cohesion: 0.11
Nodes (15): JournalEntryDraft, deleteDraft, entry, getEntries, lastDraft, lastPost, main, nextNo (+7 more)

### Community 101 - "Onboarding Page"
Cohesion: 0.14
Nodes (15): _amounts, appbar, body, build, createState, _fieldLabel, initState, OnboardingPage (+7 more)

### Community 102 - "Build Info & System UI"
Cohesion: 0.12
Nodes (11): BuildInfoChecker, getBuildInfo, getNavigationInfo, isButtonNavigationEnabled, _logger, printBuildInfo, printNavigationInfo, applyDefault (+3 more)

### Community 103 - "Journal Entry Card"
Cohesion: 0.12
Nodes (15): _actions, _Amount, background, build, color, entry, EntryAction, isBusy (+7 more)

### Community 104 - "App Init & Supabase"
Cohesion: 0.10
Nodes (13): init, initialize, _logger, _supabaseKey, _supabaseUrl, authStateChanges, signIn, signInAnonymously (+5 more)

### Community 105 - "Admin Models"
Cohesion: 0.12
Nodes (14): AccountModel, companyName, displayName, email, fromJson, fullName, isAdmin, json (+6 more)

### Community 106 - "Inventory Repository"
Cohesion: 0.12
Nodes (15): InventoryItemModel, StockMovementModel, getItems, getMovements, getRecipes, _mapError, paySupplier, Recipes (+7 more)

### Community 107 - "Buy Stock Page"
Cohesion: 0.14
Nodes (15): appbar, body, BuyStockPage, _BuyStockPageState, createState, dispose, _formKey, initState (+7 more)

### Community 108 - "Chart of Accounts Tests"
Cohesion: 0.12
Nodes (14): cash, createAccount, deleteAccount, deleteResult, getAccounts, lastCompanyId, list, main (+6 more)

### Community 109 - "Pubspec Dependencies"
Cohesion: 0.12
Nodes (17): dependencies, cupertino_calendar_picker, cupertino_icons, flutter, flutter_localizations, flutter_screenutil_plus, image, image_picker (+9 more)

### Community 110 - "Auth Repository"
Cohesion: 0.12
Nodes (12): AuthRepository, email, isSignedIn, _mapAuthError, _services, signedInChanges, signIn, signInAnonymously (+4 more)

### Community 111 - "Report Repository"
Cohesion: 0.12
Nodes (12): TrialBalanceRow, FiscalYearModel, closeFiscalYear, getCashFlow, getFiscalYears, getLedger, getPeriodActivity, getTrialBalance (+4 more)

### Community 112 - "Sales Services"
Cohesion: 0.12
Nodes (15): _categories, _categoryColumns, getCategories, getProducts, getSales, _productColumns, _products, recordCardPayout (+7 more)

### Community 113 - "Trial Balance Page"
Cohesion: 0.18
Nodes (14): appbar, body, createState, _filters, initState, _modeLabel, open, _row (+6 more)

### Community 114 - "Year-End Closing Page"
Cohesion: 0.17
Nodes (13): _accountDropdown, appbar, body, _close, _content, createState, initState, open (+5 more)

### Community 115 - "Products VM"
Cohesion: 0.17
Nodes (13): companyId, load, _sales, saveCategory, saveProduct, _state, _updateState, categories (+5 more)

### Community 116 - "Win32 Window API"
Cohesion: 0.15
Nodes (8): FlutterWindow::OnCreate(), Win32Window::GetClientArea(), Win32Window::OnCreate(), Win32Window::Show(), Win32Window, child_content_, quit_on_close_, window_handle_

### Community 117 - "Spend Widgets"
Cohesion: 0.13
Nodes (13): build, category, CategoryBreakdown, expense, ExpenseTile, month, MonthSwitcher, onMove (+5 more)

### Community 118 - "Payment Method Model"
Cohesion: 0.15
Nodes (12): accountId, copyWith, fromJson, id, isActive, json, kind, name (+4 more)

### Community 119 - "expense_categories_page.dart"
Cohesion: 0.15
Nodes (13): appbar, body, _canEdit, createState, _edit, ExpenseCategoriesPage, _ExpenseCategoriesPageState, floatingActionButton (+5 more)

### Community 120 - "More Page Hub"
Cohesion: 0.15
Nodes (4): appbar, createState, MorePage, _MorePageState

### Community 121 - "BurgerBoss Plan: UI & RPCs"
Cohesion: 0.15
Nodes (10): Accounting entry expandable panel, BurgerBoss migration plan, account_ledger / trial_balance / close_fiscal_year RPCs, 8-character invite code, journal_entries.source_type / source_id, Migration C: roles and RLS role matrix, Milestones M1-M6, period_activity() RPC (+2 more)

### Community 122 - "Windows Runner Main"
Cohesion: 0.18
Nodes (4): wWinMain(), CreateAndAttachConsole(), GetCommandLineArguments(), Utf8FromUtf16()

### Community 123 - "Sales Repository"
Cohesion: 0.14
Nodes (12): getCategories, getProducts, getSales, _mapError, recordCardPayout, recordSale, refundSale, salesReport (+4 more)

### Community 124 - "Expense Services"
Cohesion: 0.14
Nodes (13): _categories, _categoryColumns, createCategory, _expenses, getCategories, getExpenses, payExpense, receiptsBucket (+5 more)

### Community 125 - "Shared Private Widgets"
Cohesion: 0.14
Nodes (13): _UserTile, AppProviders, StockPage, AmountCell, BalanceCheck, ColumnHeading, DateField, FiscalPeriodSelector (+5 more)

### Community 126 - "Audit Log Page"
Cohesion: 0.11
Nodes (15): App, build, home, appbar, AuditLogPage, _AuditLogPageState, body, createState (+7 more)

### Community 127 - "MVVM Pattern Doc"
Cohesion: 0.24
Nodes (9): BaseServices / callAPI, BaseStatefulPage, BaseViewModel, Dashboard feature (reference implementation), MyResponse result wrapper, providerAssets() / AppProviders, Repository layer, statusCodeOf / ErrorModel (+1 more)

### Community 128 - "Expense Repository"
Cohesion: 0.15
Nodes (10): ExpenseModel, getCategories, getExpenses, _mapError, payExpense, receiptUrl, recordExpense, saveCategory (+2 more)

### Community 129 - "BurgerBoss Plan: Ops Tables"
Cohesion: 0.23
Nodes (12): audit_logs, expense_categories / expenses, Migration B: operations core tables, receipts storage bucket, record_expense RPC, record_owner_transaction RPC, record_sale RPC, record_stock_adjustment RPC (+4 more)

### Community 130 - "MyResponse Wrapper"
Cohesion: 0.15
Nodes (7): _data, _error, isComplete, isError, MyResponse, ResponseStatus, _status

### Community 131 - "Sales Report VM"
Cohesion: 0.12
Nodes (12): SalesReportModel, SalesRepository, DateTimeParsing, companyId, isLoading, load, month, moveMonth (+4 more)

### Community 132 - "Inventory Services"
Cohesion: 0.15
Nodes (12): getItems, getMovements, getRecipes, _itemColumns, _items, paySupplier, recordCount, recordPurchase (+4 more)

### Community 133 - "Account Tile"
Cohesion: 0.18
Nodes (9): account, AccountAction, AccountTile, background, build, color, label, onAction (+1 more)

### Community 134 - "Summary Card"
Cohesion: 0.18
Nodes (9): accentColor, accentSurface, amount, build, footnote, highlighted, icon, label (+1 more)

### Community 135 - "BurgerBoss Plan: Chart of Accounts"
Cohesion: 0.18
Nodes (11): account_subtype enum, account_templates library, Burger-shop starter chart of accounts, cash_flow_activity enum, cash_flow_statement RPC (direct method), Migration A: account classification, seed_default_accounts(), StatementSheet rows (lib/app/utils/statement_sheets.dart) (+3 more)

### Community 136 - "Money Utility"
Cohesion: 0.17
Nodes (9): format, fromJson, _input, maxCents, Money, parse, parseSigned, toInput (+1 more)

### Community 137 - "Native CMake Build"
Cohesion: 0.24
Nodes (12): APPLY_STANDARD_SETTINGS (Linux), Linux runner project (upsi_accounting binary), flutter_assemble target (Linux), flutter interface library (libflutter_linux_gtk), list_prepend, APPLY_STANDARD_SETTINGS (Windows), Windows upsi_accounting project, flutter_assemble target (Windows) (+4 more)

### Community 138 - "Shop Repository"
Cohesion: 0.18
Nodes (8): completeOnboarding, getPaymentMethods, json, _mapError, OwnerMoneyKind, recordOwnerTransaction, _services, updatePaymentMethod

### Community 139 - "Web Manifest"
Cohesion: 0.18
Nodes (10): background_color, description, display, icons, name, orientation, prefer_related_applications, short_name (+2 more)

### Community 141 - "Account Labels"
Cohesion: 0.20
Nodes (8): AccountSubtype, AccountType, BalanceSide, AccountSubtypeLabel, AccountTypeLabel, BalanceSideLabel, label, section

### Community 142 - "Admin Repository"
Cohesion: 0.17
Nodes (9): AppUserModel, AdminRepository, getMyAccount, getUsers, _mapError, _services, setAdmin, setStatus (+1 more)

### Community 143 - "Expense Labels"
Cohesion: 0.33
Nodes (3): expenseIcons, iconData, label

### Community 144 - "Journal Services"
Cohesion: 0.20
Nodes (9): deleteDraft, _entries, getEntries, getEntry, JournalServices, postEntry, reverseEntry, saveEntry (+1 more)

### Community 145 - "Launcher Icons Config"
Cohesion: 0.20
Nodes (10): flutter_launcher_icons, adaptive_icon_background, adaptive_icon_foreground, android, image_path, ios, macos, remove_alpha_ios (+2 more)

### Community 147 - "Project Toolchain Rules"
Cohesion: 0.25
Nodes (6): graphify skill (/graphify trigger), gen-l10n en/ms localization, graphify knowledge graph usage rules, supabase/migrations applied in filename order, upsi_accounting project instructions, context.l10n / S.current strings

### Community 149 - "String & Validator Extensions"
Cohesion: 0.25
Nodes (7): CustomTextInputFormatter, EmailValidator, NullableStringExtensions, NumberParsing, StringCasingExtension, StringCurrencyConversion, StringDateTimeParsing

### Community 150 - "Pubspec Flutter Assets"
Cohesion: 0.25
Nodes (8): flutter, fonts, generate, uses-material-design, asset, family, fonts, weight

### Community 152 - "Pubspec Metadata"
Cohesion: 0.29
Nodes (6): description, environment, sdk, name, publish_to, version

### Community 153 - "BurgerBoss Plan: Screens"
Cohesion: 0.33
Nodes (6): Books (accountant tools area), Guided manual entries, Onboarding (replaces company setup), Sell (POS) screen, setup_opening_balances RPC, UI navigation tabs (Home/Sell/Spend/Stock/More)

### Community 154 - "Date Helpers"
Cohesion: 0.33
Nodes (5): dateOnly, Dates, fiscalYearStart, today, toJson

### Community 155 - "AppLocalizations Delegate"
Cohesion: 0.33
Nodes (5): AppLocalizations, _AppLocalizationsDelegate, AppLocalizationsEn, AppLocalizationsMs, of

### Community 156 - "Shop Labels"
Cohesion: 0.22
Nodes (6): EntrySource, PaymentKind, EntrySourceLabel, icon, label, PaymentKindLabel

### Community 157 - "App Config Flags"
Cohesion: 0.40
Nodes (3): AppConfig, skipLogin, stockEnabled

### Community 158 - "Web Icon Config"
Cohesion: 0.40
Nodes (5): web, background_color, generate, image_path, theme_color

### Community 159 - "Lint Options"
Cohesion: 0.50
Nodes (3): include, linter, rules

### Community 160 - "Dev Dependencies"
Cohesion: 0.50
Nodes (4): dev_dependencies, flutter_lints, flutter_test, sdk

### Community 161 - "Windows Icon Config"
Cohesion: 0.50
Nodes (4): windows, generate, icon_size, image_path

### Community 162 - "Win32 Point"
Cohesion: 0.50
Nodes (3): Point, x, y

### Community 163 - "Win32 Size"
Cohesion: 0.50
Nodes (3): Size, height, width

### Community 167 - "Fake Account Repositories"
Cohesion: 0.67
Nodes (3): AccountRepository, FakeAccountRepository, FakeEquityAccounts

### Community 169 - "owner_money_page.dart"
Cohesion: 0.15
Nodes (15): appbar, body, createState, dispose, _formKey, initState, _note, open (+7 more)

### Community 170 - "sales_pages_test.dart"
Cohesion: 0.12
Nodes (9): company, ensureVisible, load, main, _pump, pumpAndSettle, pumpWidget, tap (+1 more)

### Community 184 - "app_date_picker.dart"
Cohesion: 0.20
Nodes (7): anchor, box, first, initial, last, picked, showAppDatePicker

### Community 185 - "with_controllers.dart"
Cohesion: 0.29
Nodes (7): build, _controllers, createState, dispose, initial, WithControllers, _WithControllersState

## Knowledge Gaps
- **4408 isolated node(s):** `abnormalBalanceHint`, `accountCodeLabel`, `accountCount`, `accountDeleted`, `accountDisabledMessage` (+4403 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 4823 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **25 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `CompanyViewModel` connect `Company Setup Gate` to `Auth Pages & Gates`, `package:flutter/material.dart`, `../../../l10n/l10n.dart`, `Sell & Checkout Pages`, `Spend & Expense Categories UI`, `Journal Form Page`, `Financial Statements Pages`, `owner_money_page.dart`, `../model/network/error_model.dart`, `Stock Page`, `Company VM`, `Private Widget States`, `guided_entry_page.dart`, `Menu Page`, `Expense Form Page`, `Ledger Page`, `Members Page`, `Onboarding Page`, `Buy Stock Page`, `Trial Balance Page`, `Year-End Closing Page`, `expense_categories_page.dart`, `Shared Private Widgets`, `Audit Log Page`?**
  _High betweenness centrality (0.024) - this node is a cross-community bridge._
- **What connects `abnormalBalanceHint`, `accountCodeLabel`, `accountCount` to the rest of the system?**
  _4408 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `L10n Base Strings` be split into smaller, more focused modules?**
  _Cohesion score 0.002849002849002849 - nodes in this community are weakly interconnected._
- **Why does `AppLocalizations` connect `AppLocalizations Delegate` to `Report PDF Export`, `Statement Sheets`, `L10n Base Strings`?**
  _High betweenness centrality (0.006) - this node is a cross-community bridge._
- **Should `L10n English Strings` be split into smaller, more focused modules?**
  _Cohesion score 0.002898550724637681 - nodes in this community are weakly interconnected._
- **Why does `Win32Window` connect `Win32 Window API` to `Win32 Point`, `Win32 Size`, `Windows Runner Headers`, `Win32 Window Impl`, `Win32 Message Types`, `Windows Flutter Window`?**
  _High betweenness centrality (0.005) - this node is a cross-community bridge._
- **Should `L10n Malay Strings` be split into smaller, more focused modules?**
  _Cohesion score 0.002902757619738752 - nodes in this community are weakly interconnected._