part of 'dashboard_view_model.dart';

class DashboardState {
  /// Lets [copyWith] set a nullable field back to null.
  static const Object _sentinel = Object();

  const DashboardState({
    this.transactions = const [],
    this.isLoading = false,
    this.lastUpdated,
  });

  final List<TransactionModel> transactions;
  final bool isLoading;
  final DateTime? lastUpdated;

  double get totalIncome => _sumOf(TransactionType.income);
  double get totalExpense => _sumOf(TransactionType.expense);
  double get balance => totalIncome - totalExpense;

  double _sumOf(TransactionType type) => transactions
      .where((t) => t.type == type)
      .fold(0, (sum, t) => sum + t.amount);

  DashboardState copyWith({
    List<TransactionModel>? transactions,
    bool? isLoading,
    Object? lastUpdated = _sentinel,
  }) =>
      DashboardState(
        transactions: transactions ?? this.transactions,
        isLoading: isLoading ?? this.isLoading,
        lastUpdated: identical(lastUpdated, _sentinel)
            ? this.lastUpdated
            : lastUpdated as DateTime?,
      );
}
