import 'package:flutter/material.dart';

import '../../../../l10n/l10n.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({required this.label, required this.amount, super.key});

  final String label;
  final double amount;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(context.l10n.amount(amount), style: textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
