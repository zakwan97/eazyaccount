import '../../utils/money.dart';
import '../account/account_model.dart';
import '../journal/journal_entry_model.dart';

/// All balances in sen, signed debit-positive (debit − credit).
/// Display with `formatBalance` (absolute value + Dr/Cr).

/// One posted line in an account's ledger.
class LedgerLine {
  const LedgerLine({
    required this.entryId,
    required this.entryNo,
    required this.date,
    required this.description,
    required this.type,
    required this.debit,
    required this.credit,
    required this.balance,
    this.reference,
  });

  final String entryId;
  final int entryNo;
  final DateTime date;
  final String description;
  final String? reference;
  final EntryType type;
  final int debit;
  final int credit;

  /// Running balance after this line, including the opening balance.
  final int balance;

  static LedgerLine? fromJson(Map<String, dynamic> json) {
    final rawDate = json['entry_date'];
    final date = rawDate is String ? DateTime.tryParse(rawDate) : null;
    final no = json['entry_no'];
    if (date == null || no is! int) return null;
    final reference = json['reference'];
    return LedgerLine(
      entryId: json['entry_id']?.toString() ?? '',
      entryNo: no,
      date: date,
      description: json['description'] is String ? json['description'] as String : '',
      reference: reference is String && reference.isNotEmpty ? reference : null,
      type: EntryType.fromJson(json['entry_type']),
      debit: Money.fromJson(json['debit']),
      credit: Money.fromJson(json['credit']),
      balance: Money.fromJson(json['balance']),
    );
  }
}

/// An account's ledger for a date range.
class LedgerModel {
  const LedgerModel({
    required this.openingBalance,
    required this.closingBalance,
    this.lines = const [],
  });

  /// Balance brought forward from before the range.
  final int openingBalance;

  /// Balance at the end of the range.
  final int closingBalance;
  final List<LedgerLine> lines;

  int get periodDebit => lines.fold(0, (sum, l) => sum + l.debit);
  int get periodCredit => lines.fold(0, (sum, l) => sum + l.credit);

  factory LedgerModel.fromJson(Map<String, dynamic> json) {
    final rawLines = json['lines'];
    return LedgerModel(
      openingBalance: Money.fromJson(json['opening_balance']),
      closingBalance: Money.fromJson(json['closing_balance']),
      lines: rawLines is List
          ? rawLines.whereType<Map<String, dynamic>>().map(LedgerLine.fromJson).whereType<LedgerLine>().toList()
          : const [],
    );
  }
}

/// One account in the trial balance.
class TrialBalanceRow {
  const TrialBalanceRow({
    required this.accountId,
    required this.code,
    required this.name,
    required this.type,
    required this.normalBalance,
    required this.totalDebit,
    required this.totalCredit,
    required this.balance,
  });

  final String accountId;
  final String code;
  final String name;
  final AccountType type;
  final BalanceSide normalBalance;
  final int totalDebit;
  final int totalCredit;

  /// Debit − credit.
  final int balance;

  /// What the trial balance prints in its Debit / Credit columns.
  int get debitColumn => balance > 0 ? balance : 0;
  int get creditColumn => balance < 0 ? -balance : 0;

  /// Balance on the side opposite to the account's normal balance, e.g. a
  /// cash account in credit. Worth a second look in coursework.
  bool get isAbnormal =>
      (balance > 0 && normalBalance == BalanceSide.credit) || (balance < 0 && normalBalance == BalanceSide.debit);

  static TrialBalanceRow? fromJson(Map<String, dynamic> json) {
    final type = AccountType.tryFromJson(json['type']);
    if (type == null) return null;
    return TrialBalanceRow(
      accountId: json['account_id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      name: json['name'] is String ? json['name'] as String : '',
      type: type,
      normalBalance: json['normal_balance'] == null
          ? type.normalBalance
          : BalanceSide.fromJson(json['normal_balance']),
      totalDebit: Money.fromJson(json['total_debit']),
      totalCredit: Money.fromJson(json['total_credit']),
      balance: Money.fromJson(json['balance']),
    );
  }
}

/// The trial balance as at a date, in account code order.
class TrialBalanceModel {
  const TrialBalanceModel({required this.asOf, this.rows = const []});

  final DateTime asOf;
  final List<TrialBalanceRow> rows;

  int get totalDebit => rows.fold(0, (sum, r) => sum + r.debitColumn);
  int get totalCredit => rows.fold(0, (sum, r) => sum + r.creditColumn);

  /// Always true when the journal is double-entry; shown as a check.
  bool get isBalanced => totalDebit == totalCredit;

  /// Sum of balances of one type, signed so the normal side is positive
  /// (assets 5,000 Dr → 5,000; liabilities 2,000 Cr → 2,000).
  int totalOf(AccountType type) {
    final sum = rows.where((r) => r.type == type).fold(0, (s, r) => s + r.balance);
    return type.normalBalance == BalanceSide.debit ? sum : -sum;
  }

  int get assets => totalOf(AccountType.asset);
  int get liabilities => totalOf(AccountType.liability);
  int get equity => totalOf(AccountType.equity);
  int get revenue => totalOf(AccountType.revenue);
  int get expenses => totalOf(AccountType.expense);

  /// Revenue − expenses not yet closed to capital.
  int get netIncome => revenue - expenses;
}
