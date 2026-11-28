import '../../l10n/l10n.dart';
import '../model/network/my_response.dart';
import '../model/transaction/transaction_model.dart';
import '../service/dashboard_services.dart';

class DashboardRepository {
  DashboardRepository({DashboardServices? services})
      : _services = services ?? DashboardServices();

  final DashboardServices _services;

  Future<MyResponse<List<TransactionModel>, dynamic>> getTransactions({
    int limit = 50,
  }) async {
    final res = await _services.getTransactions(limit: limit);
    if (res.status != ResponseStatus.COMPLETE) {
      // Keep the original Supabase exception so BaseViewModel can spot 401/403.
      return MyResponse.error(res.error ?? S.current.errorGeneric);
    }
    final data = res.data;
    if (data is! List) return MyResponse.error(S.current.errorGeneric);
    try {
      return MyResponse.complete(
        data
            .whereType<Map<String, dynamic>>()
            .map(TransactionModel.fromJson)
            .toList(),
      );
    } catch (_) {
      return MyResponse.error(S.current.errorGeneric);
    }
  }
}
