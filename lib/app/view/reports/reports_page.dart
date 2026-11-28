import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../utils/app_sizer.dart';
import '../../utils/constant.dart';
import '../../utils/responsive.dart';
import '../base_stateful_page.dart';
import 'ledger_page.dart';
import 'trial_balance_page.dart';

/// Entry point to every report. Phase 4 adds the worksheet and statements.
class ReportsPage extends BaseStatefulPage {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends BaseStatefulState<ReportsPage> {
  @override
  PreferredSizeWidget? appbar() => AppBar(title: Text(context.l10n.reportsTitle));

  @override
  Widget body() {
    final l10n = context.l10n;
    final reports = [
      (Icons.menu_book_outlined, l10n.ledgerTitle, l10n.ledgerSubtitle, () => LedgerPage.open(context)),
      (Icons.balance_outlined, l10n.trialBalanceTitle, l10n.trialBalanceSubtitle, () => TrialBalancePage.open(context)),
    ];
    return ListView(
      padding: EdgeInsets.all(AppSizer.sp16),
      children: [
        ResponsiveCenter(
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final (i, (icon, title, subtitle, onTap)) in reports.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    leading: Icon(icon, color: CustomColors.iconPrimary),
                    title: Text(title, style: Theme.of(context).textTheme.labelLarge),
                    subtitle: Text(
                      subtitle,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: onTap,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
