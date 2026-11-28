part of 'trial_balance_view_model.dart';

class TrialBalanceState {
  const TrialBalanceState({
    required this.asOf,
    this.adjusted = true,
    this.hideZero = true,
    this.model,
    this.isLoading = false,
  });

  final DateTime asOf;

  /// False shows the unadjusted trial balance (no adjusting entries).
  final bool adjusted;

  /// Hide accounts whose activity nets to zero.
  final bool hideZero;
  final TrialBalanceModel? model;
  final bool isLoading;

  List<TrialBalanceRow> get visibleRows {
    final rows = model?.rows ?? const <TrialBalanceRow>[];
    return hideZero ? rows.where((r) => r.balance != 0).toList() : rows;
  }

  TrialBalanceState copyWith({
    DateTime? asOf,
    bool? adjusted,
    bool? hideZero,
    TrialBalanceModel? model,
    bool? isLoading,
  }) =>
      TrialBalanceState(
        asOf: asOf ?? this.asOf,
        adjusted: adjusted ?? this.adjusted,
        hideZero: hideZero ?? this.hideZero,
        model: model ?? this.model,
        isLoading: isLoading ?? this.isLoading,
      );
}
