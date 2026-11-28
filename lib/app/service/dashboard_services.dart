import '../model/network/my_response.dart';
import 'base_services.dart';

class DashboardServices extends BaseServices {
  DashboardServices({super.client});

  static const String _transactionsTable = 'transactions';

  Future<MyResponse<dynamic, dynamic>> getTransactions({int limit = 50}) =>
      callAPI(
        (client) => client
            .from(_transactionsTable)
            .select()
            .order('transaction_date', ascending: false)
            .limit(limit),
      );
}
