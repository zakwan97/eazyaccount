import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../model/journal/journal_entry_model.dart';
import '../../model/network/error_model.dart';
import '../../model/network/my_response.dart';
import '../../model/report/report_models.dart';
import '../../utils/app_sizer.dart';
import '../../utils/constant.dart';
import '../../utils/money.dart';
import '../../utils/responsive.dart';
import '../../viewmodel/company/company_view_model.dart';
import '../../viewmodel/report/ledger_view_model.dart';
import '../accounts/widgets/account_labels.dart';
import '../base_stateful_page.dart';
import '../journal/widgets/account_picker_field.dart';
import 'widgets/report_widgets.dart';

/// General ledger of one account: balance b/f, posted lines with a running
/// balance, balance c/d.
class LedgerPage extends BaseStatefulPage {
  const LedgerPage({super.key});

  /// Opens with its own VM, optionally for [accountId] up to [to].
  static Future<void> open(BuildContext context, {String? accountId, DateTime? to}) async {
    final company = context.read<CompanyViewModel>().state.company;
    if (company == null) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
          create: (_) => LedgerViewModel(
            companyId: company.id,
            fiscalYearStartMonth: company.fiscalYearStartMonth,
            accountId: accountId,
            to: to,
          ),
          child: const LedgerPage(),
        ),
      ),
    );
  }

  @override
  State<LedgerPage> createState() => _LedgerPageState();
}

class _LedgerPageState extends BaseStatefulState<LedgerPage> {
  ErrorModel? _urgentErrorObservable;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<LedgerViewModel>().start();
    });
  }

  @override
  ErrorModel? urgentError() => _urgentErrorObservable;

  @override
  PreferredSizeWidget? appbar() => AppBar(title: Text(context.l10n.ledgerTitle));

  @override
  Widget body() {
    _urgentErrorObservable = context.select<LedgerViewModel, ErrorModel>((vm) => vm.urgentError);
    final response = context.select<LedgerViewModel, MyResponse<dynamic, dynamic>>((vm) => vm.response);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || response.status != ResponseStatus.ERROR) return;
      showErrorAlertDialog<void>(response: response);
      context.read<LedgerViewModel>().consumed();
    });

    final isLoading = context.select<LedgerViewModel, bool>((vm) => vm.state.isLoading);

    return Stack(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final compact = WindowSize.fromWidth(constraints.maxWidth).isCompact;
            return RefreshIndicator(
              onRefresh: () => context.read<LedgerViewModel>().refresh(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(AppSizer.sp16),
                children: [
                  ResponsiveCenter(
                    maxWidth: 1000,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _filters(compact),
                        SizedBox(height: AppSizer.sp16),
                        _ledger(compact),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        if (isLoading) buildLoadingIndicator(),
      ],
    );
  }

  Widget _filters(bool compact) => Consumer<LedgerViewModel>(
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final state = vm.state;
          final picker = AccountPickerField(
            accounts: state.accounts,
            selected: state.account,
            onSelected: (a) => vm.selectAccount(a.id),
          );
          final from = DateField(
            label: l10n.fromDateLabel,
            value: state.from,
            onChanged: (d) => vm.setRange(d, state.to),
          );
          final to = DateField(
            label: l10n.toDateLabel,
            value: state.to,
            onChanged: (d) => vm.setRange(state.from, d),
          );
          final gap = SizedBox(width: AppSizer.sp12, height: AppSizer.sp12);
          return Card(
            child: Padding(
              padding: EdgeInsets.all(AppSizer.sp16),
              child: compact
                  ? Column(children: [
                      picker,
                      gap,
                      Row(children: [Expanded(child: from), gap, Expanded(child: to)]),
                    ])
                  : Row(children: [
                      Expanded(flex: 2, child: picker),
                      gap,
                      Expanded(child: from),
                      gap,
                      Expanded(child: to),
                    ]),
            ),
          );
        },
      );

  Widget _ledger(bool compact) => Consumer<LedgerViewModel>(
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final textTheme = Theme.of(context).textTheme;
          final state = vm.state;
          final account = state.account;
          final ledger = state.ledger;

          if (account == null) {
            return Padding(
              padding: EdgeInsets.all(AppSizer.sp24),
              child: Text(
                l10n.ledgerChooseAccount,
                textAlign: TextAlign.center,
                style: textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
              ),
            );
          }
          if (ledger == null) return const SizedBox.shrink();

          final locale = Localizations.localeOf(context).toLanguageTag();
          final dateFmt = DateFormat.yMMMd(locale);
          final amountWidth = compact ? AppSizer.sp90 : AppSizer.sp110;

          return Card(
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: EdgeInsets.all(AppSizer.sp16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Account heading, as on a ledger sheet.
                  Text(
                    '${account.code}  ${account.name}',
                    style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '${account.type.label(context)} · ${l10n.normalBalanceHint(account.normalBalance.label(context))}',
                    style: textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
                  ),
                  SizedBox(height: AppSizer.sp12),
                  if (compact)
                    ..._compactRows(ledger, dateFmt, locale, amountWidth)
                  else
                    ..._tableRows(ledger, dateFmt, locale, amountWidth),
                ],
              ),
            ),
          );
        },
      );

  /// Tablet: Date | Entry | Description | Debit | Credit | Balance.
  List<Widget> _tableRows(LedgerModel ledger, DateFormat dateFmt, String locale, double w) {
    final l10n = context.l10n;
    final dateW = AppSizer.sp100, noW = AppSizer.sp80;

    Widget row({
      required String date,
      required String no,
      required String description,
      String debit = '',
      String credit = '',
      required String balance,
      bool bold = false,
    }) =>
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizer.sp6),
          child: Row(
            children: [
              SizedBox(width: dateW, child: Text(date, style: Theme.of(context).textTheme.labelMedium)),
              SizedBox(
                width: noW,
                child: Text(no,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontFamily: FontFamily.robotoMono.family,
                          color: CustomColors.textPrimary,
                        )),
              ),
              Expanded(
                child: Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                      ),
                ),
              ),
              AmountCell(debit, width: w),
              AmountCell(credit, width: w),
              AmountCell(balance, width: w + AppSizer.sp20, bold: true),
            ],
          ),
        );

    return [
      Row(children: [
        ColumnHeading(l10n.entryDateLabel, width: dateW, alignEnd: false),
        ColumnHeading(l10n.entryNoLabel, width: noW, alignEnd: false),
        Expanded(child: ColumnHeading(l10n.explanationLabel, alignEnd: false)),
        ColumnHeading(l10n.balanceDebit, width: w),
        ColumnHeading(l10n.balanceCredit, width: w),
        ColumnHeading(l10n.balanceLabel, width: w + AppSizer.sp20),
      ]),
      const Divider(),
      row(
        date: dateFmt.format(context.read<LedgerViewModel>().state.from),
        no: '',
        description: l10n.balanceBroughtForward,
        balance: formatBalance(context, ledger.openingBalance),
        bold: true,
      ),
      for (final line in ledger.lines)
        row(
          date: dateFmt.format(line.date),
          no: formatEntryNo(line.entryNo),
          description: line.description,
          debit: line.debit > 0 ? Money.format(line.debit, locale) : '',
          credit: line.credit > 0 ? Money.format(line.credit, locale) : '',
          balance: formatBalance(context, line.balance),
        ),
      const Divider(),
      row(
        date: dateFmt.format(context.read<LedgerViewModel>().state.to),
        no: '',
        description: l10n.balanceCarriedDown,
        debit: Money.format(ledger.periodDebit, locale),
        credit: Money.format(ledger.periodCredit, locale),
        balance: formatBalance(context, ledger.closingBalance),
        bold: true,
      ),
      if (ledger.lines.isEmpty) _noActivity(),
    ];
  }

  /// Phone: one block per line, amount and running balance on the right.
  List<Widget> _compactRows(LedgerModel ledger, DateFormat dateFmt, String locale, double w) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;

    Widget summary(String label, int balance) => Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizer.sp8),
          child: Row(children: [
            Expanded(child: Text(label, style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700))),
            AmountCell(formatBalance(context, balance), width: w + AppSizer.sp30, bold: true),
          ]),
        );

    return [
      summary(l10n.balanceBroughtForward, ledger.openingBalance),
      const Divider(height: 1),
      for (final line in ledger.lines) ...[
        Padding(
          padding: EdgeInsets.symmetric(vertical: AppSizer.sp8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(line.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: textTheme.labelMedium),
                    Text(
                      '${dateFmt.format(line.date)} · ${formatEntryNo(line.entryNo)}',
                      style: textTheme.labelSmall?.copyWith(color: CustomColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AmountCell(
                    line.debit > 0
                        ? '${Money.format(line.debit, locale)} ${l10n.drShort}'
                        : '${Money.format(line.credit, locale)} ${l10n.crShort}',
                    width: w + AppSizer.sp30,
                  ),
                  AmountCell(
                    formatBalance(context, line.balance),
                    width: w + AppSizer.sp30,
                    color: CustomColors.textSecondary,
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
      if (ledger.lines.isEmpty) _noActivity(),
      summary(l10n.balanceCarriedDown, ledger.closingBalance),
    ];
  }

  Widget _noActivity() => Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizer.sp12),
        child: Text(
          context.l10n.ledgerNoActivity,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
        ),
      );
}
