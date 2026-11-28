import '../../l10n/l10n.dart';
import '../model/network/my_response.dart';
import '../model/report/report_models.dart';
import '../service/report_services.dart';
import '../utils/dates.dart';

class ReportRepository {
  ReportRepository({ReportServices? services}) : _services = services ?? ReportServices();

  final ReportServices _services;

  Future<MyResponse<LedgerModel, dynamic>> getLedger({
    required String accountId,
    required DateTime from,
    required DateTime to,
  }) async {
    final res = await _services.getLedger(accountId: accountId, from: Dates.toJson(from), to: Dates.toJson(to));
    if (!res.isComplete) return MyResponse.error(res.error ?? S.current.errorGeneric);
    final data = res.data;
    if (data is! Map<String, dynamic>) return MyResponse.error(S.current.errorGeneric);
    return MyResponse.complete(LedgerModel.fromJson(data));
  }

  Future<MyResponse<TrialBalanceModel, dynamic>> getTrialBalance({
    required String companyId,
    required DateTime asOf,
    bool includeAdjusting = true,
    bool includeClosing = true,
  }) async {
    final res = await _services.getTrialBalance(
      companyId: companyId,
      asOf: Dates.toJson(asOf),
      includeAdjusting: includeAdjusting,
      includeClosing: includeClosing,
    );
    if (!res.isComplete) return MyResponse.error(res.error ?? S.current.errorGeneric);
    final data = res.data;
    if (data is! List) return MyResponse.error(S.current.errorGeneric);
    return MyResponse.complete(TrialBalanceModel(
      asOf: asOf,
      rows: data
          .whereType<Map<String, dynamic>>()
          .map(TrialBalanceRow.fromJson)
          .whereType<TrialBalanceRow>()
          .toList(),
    ));
  }
}
