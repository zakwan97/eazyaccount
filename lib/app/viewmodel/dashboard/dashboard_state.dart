part of 'dashboard_view_model.dart';

class DashboardState {
  /// Lets [copyWith] set a nullable field back to null.
  static const Object _sentinel = Object();

  const DashboardState({
    this.trialBalance,
    this.recentEntries = const [],
    this.isLoading = false,
    this.lastUpdated,
  });

  /// Trial balance as at today: the source of every figure below.
  final TrialBalanceModel? trialBalance;

  /// Latest posted entries, newest first.
  final List<JournalEntryModel> recentEntries;
  final bool isLoading;
  final DateTime? lastUpdated;

  // All in sen, positive on the normal side.
  int get revenue => trialBalance?.revenue ?? 0;
  int get expenses => trialBalance?.expenses ?? 0;
  int get netIncome => trialBalance?.netIncome ?? 0;
  int get assets => trialBalance?.assets ?? 0;
  int get liabilities => trialBalance?.liabilities ?? 0;
  int get equity => trialBalance?.equity ?? 0;

  /// Assets = Liabilities + Equity + (Revenue − Expenses). Holds whenever
  /// the journal is double-entry; the dashboard shows it as a check.
  bool get equationHolds => assets == liabilities + equity + netIncome;

  DashboardState copyWith({
    Object? trialBalance = _sentinel,
    List<JournalEntryModel>? recentEntries,
    bool? isLoading,
    Object? lastUpdated = _sentinel,
  }) =>
      DashboardState(
        trialBalance:
            identical(trialBalance, _sentinel) ? this.trialBalance : trialBalance as TrialBalanceModel?,
        recentEntries: recentEntries ?? this.recentEntries,
        isLoading: isLoading ?? this.isLoading,
        lastUpdated: identical(lastUpdated, _sentinel) ? this.lastUpdated : lastUpdated as DateTime?,
      );
}
