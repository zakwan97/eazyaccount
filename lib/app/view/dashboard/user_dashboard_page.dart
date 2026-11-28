import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../model/network/error_model.dart';
import '../../model/network/my_response.dart';
import '../../model/transaction/transaction_model.dart';
import '../../viewmodel/dashboard/dashboard_view_model.dart';
import '../base_stateful_page.dart';
import 'widgets/summary_card.dart';
import 'widgets/transaction_tile.dart';

class UserDashboardPage extends BaseStatefulPage {
  const UserDashboardPage({super.key});

  @override
  State<UserDashboardPage> createState() => _UserDashboardPageState();
}

class _UserDashboardPageState extends BaseStatefulState<UserDashboardPage> {
  ErrorModel? _urgentErrorObservable;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final vm = context.read<DashboardViewModel>();
      vm.reset(); // global VM: start each visit fresh
      await vm.loadTransactions();
    });
  }

  @override
  ErrorModel? urgentError() => _urgentErrorObservable;

  @override
  PreferredSizeWidget? appbar() => AppBar(title: Text(context.l10n.dashboardTitle));

  @override
  Widget body() {
    _urgentErrorObservable = context.select<DashboardViewModel, ErrorModel>(
      (vm) => vm.urgentError,
    );
    final response = context.select<DashboardViewModel, MyResponse<dynamic, dynamic>>(
      (vm) => vm.response,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final vm = context.read<DashboardViewModel>();
      if (response.status == ResponseStatus.COMPLETE) {
        vm.consumed();
      } else if (response.status == ResponseStatus.ERROR) {
        showErrorAlertDialog<void>(response: response);
        vm.consumed(); // prevents re-showing on the next rebuild
      }
    });

    final isLoading = context.select<DashboardViewModel, bool>(
      (vm) => vm.state.isLoading,
    );

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: () => context.read<DashboardViewModel>().loadTransactions(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _summary()),
              _transactionList(),
            ],
          ),
        ),
        if (isLoading) buildLoadingIndicator(),
      ],
    );
  }

  Widget _summary() => Consumer<DashboardViewModel>(
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final state = vm.state;
          final lastUpdated = state.lastUpdated;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SummaryCard(label: l10n.balance, amount: state.balance),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SummaryCard(label: l10n.income, amount: state.totalIncome),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SummaryCard(label: l10n.expense, amount: state.totalExpense),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.transactionCount(state.transactions.length),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (lastUpdated != null)
                  Text(
                    l10n.lastUpdated(lastUpdated),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
              ],
            ),
          );
        },
      );

  /// Hot path: rebuild only when the list instance changes. State is
  /// immutable, so a new list means new data.
  Widget _transactionList() => Selector<DashboardViewModel, List<TransactionModel>>(
        selector: (_, vm) => vm.state.transactions,
        shouldRebuild: (prev, next) => !identical(prev, next),
        builder: (context, transactions, _) => SliverList.builder(
          itemCount: transactions.length,
          itemBuilder: (_, i) => TransactionTile(
            key: ValueKey(transactions[i].id),
            transaction: transactions[i],
          ),
        ),
      );
}
