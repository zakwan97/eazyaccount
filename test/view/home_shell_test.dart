import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:upsi_accounting/app/model/company/company_model.dart';
import 'package:upsi_accounting/app/model/network/my_response.dart';
import 'package:upsi_accounting/app/view/app.dart';
import 'package:upsi_accounting/app/view/home/home_shell.dart';
import 'package:upsi_accounting/app/viewmodel/accounts/chart_of_accounts_view_model.dart';
import 'package:upsi_accounting/app/viewmodel/auth/auth_view_model.dart';
import 'package:upsi_accounting/app/viewmodel/company/company_view_model.dart';
import 'package:upsi_accounting/app/viewmodel/dashboard/dashboard_view_model.dart';
import 'package:upsi_accounting/app/viewmodel/journal/journal_view_model.dart';

import '../viewmodel/auth_and_company_view_model_test.dart' show FakeAuthRepository, FakeCompanyRepository;
import '../viewmodel/chart_of_accounts_view_model_test.dart' show FakeAccountRepository;
import '../viewmodel/journal_view_models_test.dart' show FakeJournalRepository;
import '../viewmodel/report_view_models_test.dart' show FakeReportRepository;

Future<void> _pump(WidgetTester tester, Size size) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final company = CompanyViewModel(
    repository: FakeCompanyRepository()
      ..membership = MyResponse.complete(const MembershipModel(
        company: CompanyModel(id: 'c1', name: 'Kedai Ali', registrationNo: '202601000001'),
        role: MemberRole.owner,
      )),
  );
  await company.load();

  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: company),
      ChangeNotifierProvider(
        create: (_) => DashboardViewModel(
          companyId: () => 'c1',
          reportRepository: FakeReportRepository(),
          journalRepository: FakeJournalRepository(),
        ),
      ),
      ChangeNotifierProvider(
        create: (_) => ChartOfAccountsViewModel(companyId: () => 'c1', repository: FakeAccountRepository()),
      ),
      ChangeNotifierProvider(
        create: (_) => JournalViewModel(companyId: () => 'c1', repository: FakeJournalRepository()),
      ),
      ChangeNotifierProvider(create: (_) => AuthViewModel(repository: FakeAuthRepository())),
    ],
    child: const App(home: HomeShell()),
  ));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('phone uses bottom navigation and every tab renders', (tester) async {
    await _pump(tester, const Size(390, 844));
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    await tester.tap(find.text('Journal'));
    await tester.pumpAndSettle();
    expect(find.text('General Journal'), findsOneWidget);
    expect(find.text('No journal entries yet.'), findsOneWidget);

    await tester.tap(find.text('Reports').last);
    await tester.pumpAndSettle();
    expect(find.text('General Ledger'), findsOneWidget);
    expect(find.text('Trial Balance'), findsOneWidget);

    await tester.tap(find.text('Accounts'));
    await tester.pumpAndSettle();
    expect(find.text('Chart of Accounts'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Kedai Ali'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tablet uses a navigation rail', (tester) async {
    await _pump(tester, const Size(1180, 820));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
