import '../../model/network/my_response.dart';
import '../../model/transaction/transaction_model.dart';
import '../../repository/dashboard_repository.dart';
import '../base_view_model.dart';

part 'dashboard_state.dart';

class DashboardViewModel extends BaseViewModel {
  DashboardViewModel({DashboardRepository? repository})
      : _repository = repository ?? DashboardRepository();

  final DashboardRepository _repository;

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

  Future<void> loadTransactions() async {
    if (_state.isLoading) return;
    _updateState(_state.copyWith(isLoading: true));

    final res = await _repository.getTransactions();

    if (res.status == ResponseStatus.COMPLETE) {
      _updateState(_state.copyWith(
        isLoading: false,
        transactions: res.data ?? const [],
        lastUpdated: DateTime.now(),
      ));
    } else {
      _state = _state.copyWith(isLoading: false); // no notify: notify() below rebuilds once
      notify(res);
    }
  }
}
