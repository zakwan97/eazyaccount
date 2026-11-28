part of 'chart_of_accounts_view_model.dart';

class ChartOfAccountsState {
  const ChartOfAccountsState({
    this.accounts = const [],
    this.isLoading = false,
    this.isSaving = false,
    this.hasLoaded = false,
    this.query = '',
    this.showInactive = false,
  });

  /// Every account of the company, sorted by code.
  final List<AccountModel> accounts;
  final bool isLoading;
  final bool isSaving;
  final bool hasLoaded;

  /// Search text matched against code and name.
  final String query;
  final bool showInactive;

  /// Accounts after search and the inactive filter, grouped by type in
  /// statement order. Types with no matching account are left out.
  Map<AccountType, List<AccountModel>> get groups {
    final q = query.trim().toLowerCase();
    final result = <AccountType, List<AccountModel>>{};
    for (final type in AccountType.values) {
      final matches = accounts
          .where((a) =>
              a.type == type &&
              (showInactive || a.isActive) &&
              (q.isEmpty || a.code.toLowerCase().contains(q) || a.name.toLowerCase().contains(q)))
          .toList();
      if (matches.isNotEmpty) result[type] = matches;
    }
    return result;
  }

  ChartOfAccountsState copyWith({
    List<AccountModel>? accounts,
    bool? isLoading,
    bool? isSaving,
    bool? hasLoaded,
    String? query,
    bool? showInactive,
  }) =>
      ChartOfAccountsState(
        accounts: accounts ?? this.accounts,
        isLoading: isLoading ?? this.isLoading,
        isSaving: isSaving ?? this.isSaving,
        hasLoaded: hasLoaded ?? this.hasLoaded,
        query: query ?? this.query,
        showInactive: showInactive ?? this.showInactive,
      );
}
