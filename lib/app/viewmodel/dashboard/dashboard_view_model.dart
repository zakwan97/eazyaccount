import '../../../l10n/l10n.dart';
import '../../model/journal/journal_entry_model.dart';
import '../../model/network/my_response.dart';
import '../../model/report/report_models.dart';
import '../../repository/journal_repository.dart';
import '../../repository/report_repository.dart';
import '../../utils/dates.dart';
import '../base_view_model.dart';

part 'dashboard_state.dart';

class DashboardViewModel extends BaseViewModel {
  /// [companyId] is resolved lazily from `CompanyViewModel`.
  DashboardViewModel({
    required String? Function() companyId,
    ReportRepository? reportRepository,
    JournalRepository? journalRepository,
  })  : _companyId = companyId,
        _reports = reportRepository ?? ReportRepository(),
        _journal = journalRepository ?? JournalRepository();

  static const int recentCount = 5;

  final String? Function() _companyId;
  final ReportRepository _reports;
  final JournalRepository _journal;

  DashboardState _state = const DashboardState();
  DashboardState get state => _state;

  void _updateState(DashboardState newState) {
    _state = newState;
    notifyListeners();
  }

  /// This VM is app-wide, so the page calls this on entry to drop data
  /// left over from a previous visit or user.
  void reset() {
    consumed();
    _updateState(const DashboardState());
  }

  /// Trial balance as at today and the latest posted entries, in parallel.
  Future<void> load() async {
    final companyId = _companyId();
    if (_state.isLoading) return;
    if (companyId == null) {
      notify(MyResponse.error(S.current.errorGeneric));
      return;
    }
    _updateState(_state.copyWith(isLoading: true));

    final (tb, recent) = await (
      _reports.getTrialBalance(companyId: companyId, asOf: Dates.today()),
      _journal.getEntries(companyId: companyId, filter: JournalFilter.posted),
    ).wait;

    if (tb.isComplete && recent.isComplete) {
      _updateState(_state.copyWith(
        isLoading: false,
        trialBalance: tb.data,
        recentEntries: (recent.data ?? const []).take(recentCount).toList(),
        lastUpdated: DateTime.now(),
      ));
    } else {
      _state = _state.copyWith(
          isLoading: false); // no notify: notify() below rebuilds once
      notify(tb.isComplete ? recent : tb);
    }
  }
}
