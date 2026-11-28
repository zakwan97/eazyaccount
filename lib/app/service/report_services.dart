import '../model/network/my_response.dart';
import 'base_services.dart';

/// Read-only reports computed in Postgres from posted journal lines.
class ReportServices extends BaseServices {
  ReportServices({super.client});

  /// Dates are `yyyy-MM-dd`.
  Future<MyResponse<dynamic, dynamic>> getLedger({
    required String accountId,
    required String from,
    required String to,
  }) =>
      callAPI((client) => client.rpc('account_ledger', params: {
            'p_account_id': accountId,
            'p_from': from,
            'p_to': to,
          }));

  Future<MyResponse<dynamic, dynamic>> getTrialBalance({
    required String companyId,
    required String asOf,
    required bool includeAdjusting,
    required bool includeClosing,
  }) =>
      callAPI((client) => client.rpc('trial_balance', params: {
            'p_company_id': companyId,
            'p_as_of': asOf,
            'p_include_adjusting': includeAdjusting,
            'p_include_closing': includeClosing,
          }));
}
