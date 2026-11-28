import 'package:flutter/widgets.dart';

import '../../../../l10n/l10n.dart';
import '../../../model/account/account_model.dart';

extension AccountTypeLabel on AccountType {
  String label(BuildContext context) {
    final l10n = context.l10n;
    return switch (this) {
      AccountType.asset => l10n.accountTypeAsset,
      AccountType.liability => l10n.accountTypeLiability,
      AccountType.equity => l10n.accountTypeEquity,
      AccountType.revenue => l10n.accountTypeRevenue,
      AccountType.expense => l10n.accountTypeExpense,
    };
  }
}

extension BalanceSideLabel on BalanceSide {
  String label(BuildContext context) =>
      this == BalanceSide.debit ? context.l10n.balanceDebit : context.l10n.balanceCredit;
}
