import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/l10n.dart';
import '../../../model/journal/journal_entry_model.dart';
import '../../../utils/app_sizer.dart';
import '../../../utils/constant.dart';

/// A posted entry in the dashboard's recent list: number, date,
/// description and amount.
class RecentEntryTile extends StatelessWidget {
  const RecentEntryTile({required this.entry, super.key});

  final JournalEntryModel entry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final no = entry.entryNo;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizer.sp16, vertical: AppSizer.sp10),
      child: Row(
        children: [
          Container(
            width: AppSizer.sp40,
            height: AppSizer.sp40,
            decoration: BoxDecoration(
              color: CustomColors.surfacePrimarySubdued,
              borderRadius: BorderRadius.circular(AppSizer.sp10),
            ),
            child: Icon(Icons.receipt_long_outlined, size: AppSizer.sp20, color: CustomColors.iconPrimary),
          ),
          SizedBox(width: AppSizer.sp12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: CustomColors.textDefault,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  [if (no != null) formatEntryNo(no), DateFormat.yMMMd(locale).format(entry.date)].join(' · '),
                  style: textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSizer.sp12),
          Text(
            context.l10n.amount(entry.totalDebit / 100),
            style: textTheme.labelLarge?.copyWith(
              color: CustomColors.textDefault,
              fontWeight: FontWeight.w700,
              fontFamily: FontFamily.robotoMono.family,
            ),
          ),
        ],
      ),
    );
  }
}
