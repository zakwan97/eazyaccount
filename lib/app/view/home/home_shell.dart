import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../utils/constant.dart';
import '../../utils/responsive.dart';
import '../accounts/chart_of_accounts_page.dart';
import '../dashboard/user_dashboard_page.dart';
import '../journal/journal_page.dart';
import '../profile/profile_page.dart';
import '../reports/reports_page.dart';

/// Signed-in shell: bottom navigation on phones, a side rail on wider screens.
/// Add a destination here for each new module (journal, ledger, …).
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const List<Widget> _pages = [
    UserDashboardPage(),
    JournalPage(),
    ReportsPage(),
    ChartOfAccountsPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final destinations = [
      (Icons.dashboard_outlined, Icons.dashboard, l10n.dashboardTitle),
      (Icons.menu_book_outlined, Icons.menu_book, l10n.navJournal),
      (Icons.assessment_outlined, Icons.assessment, l10n.navReports),
      (Icons.account_tree_outlined, Icons.account_tree, l10n.navAccounts),
      (Icons.person_outline, Icons.person, l10n.profileTitle),
    ];
    // Keep every tab alive so switching doesn't reload or lose scroll position.
    final content = IndexedStack(index: _index, children: _pages);

    return LayoutBuilder(
      builder: (context, constraints) {
        if (WindowSize.fromWidth(constraints.maxWidth).isCompact) {
          return Scaffold(
            body: content,
            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed, // 4+ items would default to "shifting"
              currentIndex: _index,
              onTap: (i) => setState(() => _index = i),
              selectedItemColor: CustomColors.actionPrimaryDefault,
              unselectedItemColor: CustomColors.iconDefault,
              items: [
                for (final (icon, selected, label) in destinations)
                  BottomNavigationBarItem(icon: Icon(icon), activeIcon: Icon(selected), label: label),
              ],
            ),
          );
        }
        return Scaffold(
          body: Row(
            children: [
              NavigationRail(
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                labelType: NavigationRailLabelType.all,
                selectedIconTheme: const IconThemeData(color: CustomColors.actionPrimaryDefault),
                selectedLabelTextStyle: const TextStyle(color: CustomColors.actionPrimaryDefault),
                unselectedIconTheme: const IconThemeData(color: CustomColors.iconDefault),
                destinations: [
                  for (final (icon, selected, label) in destinations)
                    NavigationRailDestination(
                      icon: Icon(icon),
                      selectedIcon: Icon(selected),
                      label: Text(label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: content),
            ],
          ),
        );
      },
    );
  }
}
