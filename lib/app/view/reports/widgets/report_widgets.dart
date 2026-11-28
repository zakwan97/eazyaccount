import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../l10n/l10n.dart';
import '../../../utils/app_sizer.dart';
import '../../../utils/constant.dart';
import '../../../utils/money.dart';
import '../../widgets/form_fields.dart';

/// A debit-positive balance as `1,250.00 Dr` / `300.00 Cr`, or `0.00`.
String formatBalance(BuildContext context, int balance) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final amount = Money.format(balance.abs(), locale);
  if (balance == 0) return amount;
  return '$amount ${balance > 0 ? context.l10n.drShort : context.l10n.crShort}';
}

/// Tappable date shown like a text field.
class DateField extends StatelessWidget {
  const DateField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.firstDate,
    this.lastDate,
    super.key,
  });

  final String label;
  final DateTime value;
  final ValueChanged<DateTime> onChanged;
  final DateTime? firstDate;
  final DateTime? lastDate;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    return InkWell(
      borderRadius: BorderRadius.circular(AppSizer.sp8),
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: value,
          firstDate: firstDate ?? DateTime(2000),
          lastDate: lastDate ?? DateTime(2100),
        );
        if (picked != null) onChanged(picked);
      },
      child: InputDecorator(
        decoration: appInputDecoration(label: label, suffixIcon: const Icon(Icons.calendar_today_outlined)),
        child: Text(DateFormat.yMMMd(locale).format(value), style: Theme.of(context).textTheme.labelLarge),
      ),
    );
  }
}

/// Fixed-width, right-aligned figure that shrinks rather than wraps.
class AmountCell extends StatelessWidget {
  const AmountCell(this.text, {required this.width, this.bold = false, this.color, super.key});

  final String text;
  final double width;
  final bool bold;
  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: width,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerRight,
          child: Text(
            text,
            maxLines: 1,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontFamily: FontFamily.robotoMono.family,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                  color: color ?? CustomColors.textDefault,
                ),
          ),
        ),
      );
}

/// Small grey column heading, right-aligned for amount columns.
class ColumnHeading extends StatelessWidget {
  const ColumnHeading(this.text, {this.width, this.alignEnd = true, super.key});

  final String text;
  final double? width;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      textAlign: alignEnd ? TextAlign.right : TextAlign.left,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: CustomColors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
    );
    return width == null ? label : SizedBox(width: width, child: label);
  }
}

/// Green "totals agree" / red "totals differ" line under a report.
class BalanceCheck extends StatelessWidget {
  const BalanceCheck({required this.ok, required this.okText, required this.failText, super.key});

  final bool ok;
  final String okText;
  final String failText;

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(
            ok ? Icons.check_circle : Icons.error_outline,
            size: AppSizer.sp16,
            color: ok ? CustomColors.iconSuccess : CustomColors.iconCritical,
          ),
          SizedBox(width: AppSizer.sp6),
          Expanded(
            child: Text(
              ok ? okText : failText,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: ok ? CustomColors.textSuccessNew : CustomColors.textCritcal,
                  ),
            ),
          ),
        ],
      );
}
