import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/l10n.dart';
import '../../../model/transaction/transaction_model.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({required this.transaction, super.key});

  final TransactionModel transaction;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isIncome = transaction.type == TransactionType.income;
    final date = transaction.date;
    return ListTile(
      leading: Icon(isIncome ? Icons.arrow_downward : Icons.arrow_upward),
      title: Text(
        transaction.description.isNotEmpty
            ? transaction.description
            : (isIncome ? l10n.income : l10n.expense),
      ),
      subtitle: date != null
          ? Text(DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag()).format(date))
          : null,
      trailing: Text(l10n.amount(transaction.amount)),
    );
  }
}
