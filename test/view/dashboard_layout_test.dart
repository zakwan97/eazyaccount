import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:upsi_accounting/app/view/app.dart';
import 'package:upsi_accounting/app/view/dashboard/user_dashboard_page.dart';
import 'package:upsi_accounting/app/view/dashboard/widgets/recent_entry_tile.dart';
import 'package:upsi_accounting/app/view/dashboard/widgets/summary_card.dart';
import 'package:upsi_accounting/app/viewmodel/auth/auth_view_model.dart';
import 'package:upsi_accounting/app/viewmodel/dashboard/dashboard_view_model.dart';

import '../viewmodel/auth_and_company_view_model_test.dart' show FakeAuthRepository;
import '../viewmodel/journal_view_models_test.dart' show FakeJournalRepository, entry;
import '../viewmodel/report_view_models_test.dart' show FakeReportRepository;

Future<void> _pumpAt(WidgetTester tester, Size size) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final journal = FakeJournalRepository()
    ..pageOne = [
      entry('1', no: 2, date: DateTime(2026, 11, 3)),
      entry('2', no: 1, date: DateTime(2026, 11, 2)),
    ];

  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => AuthViewModel(repository: FakeAuthRepository())),
      ChangeNotifierProvider(
        create: (_) => DashboardViewModel(
          companyId: () => 'c1',
          reportRepository: FakeReportRepository(),
          journalRepository: journal,
        ),
      ),
    ],
    child: const App(home: UserDashboardPage()),
  ));
  await tester.pumpAndSettle();
}

void main() {
  // Note: AppSizer values are static and freeze on first access, so every
  // case here renders with the scale of the first one (phone).
  const sizes = {
    'phone': Size(390, 844),
    'tablet portrait': Size(820, 1180),
    'tablet landscape': Size(1180, 820),
  };

  for (final MapEntry(key: name, value: size) in sizes.entries) {
    testWidgets('dashboard lays out without overflow on $name', (tester) async {
      await _pumpAt(tester, size);
      expect(tester.takeException(), isNull);
      expect(find.byType(SummaryCard), findsNWidgets(6));
      expect(find.text('Net profit'), findsOneWidget);
      expect(find.text('Recent journal entries'), findsOneWidget);
      // Lazily built: on a phone the second tile is below the fold.
      await tester.scrollUntilVisible(find.text('JE-0001 · Nov 2, 2026'), 200,
          scrollable: find.byType(Scrollable).last);
      expect(find.byType(RecentEntryTile), findsNWidgets(2));
      expect(find.text('Assets = Liabilities + Equity + Net profit'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    });
  }

  testWidgets('summary cards share one row per section on tablet portrait', (tester) async {
    await _pumpAt(tester, const Size(820, 1180));
    final ys = tester.widgetList(find.byType(SummaryCard)).map((w) => tester.getTopLeft(find.byWidget(w)).dy).toSet();
    expect(ys, hasLength(2));
  });

  testWidgets('tablet landscape uses two panes', (tester) async {
    await _pumpAt(tester, const Size(1180, 820));
    final card = tester.getTopLeft(find.byType(SummaryCard).first);
    final header = tester.getTopLeft(find.text('Recent journal entries'));
    expect(header.dx, greaterThan(card.dx + 200));
  });
}
