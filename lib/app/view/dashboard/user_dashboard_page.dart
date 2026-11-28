import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/l10n.dart';
import '../../model/network/error_model.dart';
import '../../model/network/my_response.dart';
import '../../model/journal/journal_entry_model.dart';
import '../../utils/app_sizer.dart';
import '../../utils/constant.dart';
import '../../utils/responsive.dart';
import '../../viewmodel/dashboard/dashboard_view_model.dart';
import '../base_stateful_page.dart';
import 'widgets/summary_card.dart';
import 'widgets/recent_entry_tile.dart';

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
      await vm.load();
    });
  }

  @override
  ErrorModel? urgentError() => _urgentErrorObservable;

  @override
  PreferredSizeWidget? appbar() =>
      AppBar(title: Text(context.l10n.dashboardTitle));

  @override
  Widget body() {
    _urgentErrorObservable = context.select<DashboardViewModel, ErrorModel>(
      (vm) => vm.urgentError,
    );
    final response =
        context.select<DashboardViewModel, MyResponse<dynamic, dynamic>>(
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
        LayoutBuilder(
          builder: (context, constraints) {
            final size = WindowSize.fromWidth(constraints.maxWidth);
            return size.isExpanded
                ? _twoPaneLayout()
                : _singleColumnLayout(size, constraints.maxWidth);
          },
        ),
        if (isLoading) buildLoadingIndicator(),
      ],
    );
  }

  Future<void> _refresh() => context.read<DashboardViewModel>().load();

  /// Phones and portrait tablets: one scrolling column, capped at
  /// [Responsive.maxContentWidth] and centered.
  Widget _singleColumnLayout(WindowSize size, double width) {
    final gutter = AppSizer.sp16;
    final sidePadding =
        width > Responsive.maxContentWidth + gutter * 2 ? (width - Responsive.maxContentWidth) / 2 : gutter;
    return RefreshIndicator(
      onRefresh: _refresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(sidePadding, gutter, sidePadding, 0),
            sliver: SliverToBoxAdapter(child: _summary(size)),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(sidePadding, AppSizer.sp24, sidePadding, AppSizer.sp8),
            sliver: SliverToBoxAdapter(child: _recentHeader()),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(sidePadding, 0, sidePadding, gutter),
            // Same white card the two-pane layout uses, so rotating feels consistent.
            sliver: DecoratedSliver(
              decoration: BoxDecoration(
                color: CustomColors.surfaceDefault,
                borderRadius: BorderRadius.circular(AppSizer.sp12),
                border: Border.all(color: CustomColors.borderDefaultSub),
              ),
              sliver: SliverPadding(
                padding: EdgeInsets.symmetric(vertical: AppSizer.sp4),
                sliver: _recentList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Landscape tablets: summary pane on the left, recent entries on the right.
  Widget _twoPaneLayout() {
    final gutter = AppSizer.sp24;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1280),
        child: Padding(
          padding: EdgeInsets.all(gutter),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: AppSizer.sp320,
                child: SingleChildScrollView(child: _summary(WindowSize.expanded)),
              ),
              SizedBox(width: gutter),
              Expanded(
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            AppSizer.sp16,
                            AppSizer.sp16,
                            AppSizer.sp16,
                            AppSizer.sp8,
                          ),
                          sliver: SliverToBoxAdapter(child: _recentHeader()),
                        ),
                        _recentList(),
                        SliverToBoxAdapter(child: SizedBox(height: AppSizer.sp8)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Profit and loss, then financial position. Compact: headline on top,
  /// the other two side by side. Medium: three in a row. Expanded: stacked
  /// in the side pane.
  Widget _summary(WindowSize size) => Consumer<DashboardViewModel>(
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final state = vm.state;
          final spacing = AppSizer.sp12;
          final isLoss = state.netIncome < 0;

          final netIncome = SummaryCard(
            label: isLoss ? l10n.netLoss : l10n.netProfit,
            amount: state.netIncome.abs(),
            icon: Icons.account_balance_wallet_outlined,
            highlighted: true,
          );
          final revenue = SummaryCard(
            label: l10n.accountTypeRevenue,
            amount: state.revenue,
            icon: Icons.south_west_rounded,
            accentColor: CustomColors.iconSuccess,
            accentSurface: CustomColors.surfaceSuccessSubdued,
          );
          final expenses = SummaryCard(
            label: l10n.accountTypeExpense,
            amount: state.expenses,
            icon: Icons.north_east_rounded,
            accentColor: CustomColors.iconCritical,
            accentSurface: CustomColors.surfaceCriticalSubdued,
          );
          final assets = SummaryCard(
            label: l10n.accountTypeAsset,
            amount: state.assets,
            icon: Icons.inventory_2_outlined,
          );
          final liabilities = SummaryCard(
            label: l10n.accountTypeLiability,
            amount: state.liabilities,
            icon: Icons.credit_card_outlined,
            accentColor: CustomColors.iconWarning,
            accentSurface: CustomColors.surfaceWarningSubdued,
          );
          final equity = SummaryCard(
            label: l10n.accountTypeEquity,
            amount: state.equity,
            icon: Icons.person_outline,
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionTitle(l10n.profitAndLossLabel),
              _trio(size, netIncome, revenue, expenses, spacing),
              SizedBox(height: AppSizer.sp20),
              _sectionTitle(l10n.financialPositionLabel),
              _trio(size, assets, liabilities, equity, spacing),
              SizedBox(height: AppSizer.sp8),
              _equationCheck(state),
            ],
          );
        },
      );

  Widget _trio(WindowSize size, Widget first, Widget second, Widget third, double spacing) => switch (size) {
        WindowSize.compact => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              first,
              SizedBox(height: spacing),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: second),
                    SizedBox(width: spacing),
                    Expanded(child: third),
                  ],
                ),
              ),
            ],
          ),
        WindowSize.medium => IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: first),
                SizedBox(width: spacing),
                Expanded(child: second),
                SizedBox(width: spacing),
                Expanded(child: third),
              ],
            ),
          ),
        WindowSize.expanded => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [first, SizedBox(height: spacing), second, SizedBox(height: spacing), third],
          ),
      };

  Widget _sectionTitle(String text) => Padding(
        padding: EdgeInsets.only(bottom: AppSizer.sp8, left: AppSizer.sp2),
        child: Text(
          text,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: CustomColors.textSecondary,
              ),
        ),
      );

  /// Teaching aid: the accounting equation, checked against the ledger.
  Widget _equationCheck(DashboardState state) {
    final holds = state.equationHolds;
    return Row(
      children: [
        Icon(
          holds ? Icons.check_circle : Icons.error_outline,
          size: AppSizer.sp16,
          color: holds ? CustomColors.iconSuccess : CustomColors.iconCritical,
        ),
        SizedBox(width: AppSizer.sp6),
        Expanded(
          child: Text(
            context.l10n.accountingEquation,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: holds ? CustomColors.textSuccessNew : CustomColors.textCritcal,
                ),
          ),
        ),
      ],
    );
  }

  Widget _recentHeader() => Consumer<DashboardViewModel>(
        builder: (context, vm, _) {
          final l10n = context.l10n;
          final textTheme = Theme.of(context).textTheme;
          final lastUpdated = vm.state.lastUpdated;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.recentEntriesTitle,
                style: textTheme.titleSmall?.copyWith(color: CustomColors.textDefault),
              ),
              if (lastUpdated != null) ...[
                SizedBox(height: AppSizer.sp2),
                Text(
                  l10n.lastUpdated(lastUpdated),
                  style: textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
                ),
              ],
            ],
          );
        },
      );

  /// Hot path: rebuild only when the list instance changes. State is
  /// immutable, so a new list means new data.
  Widget _recentList() => Selector<DashboardViewModel, (List<JournalEntryModel>, bool)>(
        selector: (_, vm) => (vm.state.recentEntries, vm.state.lastUpdated != null),
        shouldRebuild: (prev, next) => !identical(prev.$1, next.$1) || prev.$2 != next.$2,
        builder: (context, data, _) {
          final (entries, loaded) = data;
          if (entries.isEmpty) {
            return SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(AppSizer.sp16),
                child: Text(
                  loaded ? context.l10n.noPostedEntries : '',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(color: CustomColors.textSecondary),
                ),
              ),
            );
          }
          return SliverList.separated(
            itemCount: entries.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) => RecentEntryTile(key: ValueKey(entries[i].id), entry: entries[i]),
          );
        },
      );
}
