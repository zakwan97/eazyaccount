import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/l10n.dart';
import '../model/company/company_model.dart';
import '../model/network/my_response.dart';
import '../service/company_services.dart';

class CompanyRepository {
  CompanyRepository({CompanyServices? services}) : _services = services ?? CompanyServices();

  final CompanyServices _services;

  /// Completes with null when the user hasn't set up a company yet.
  Future<MyResponse<MembershipModel?, dynamic>> getMyMembership() async {
    final res = await _services.getMyMembership();
    if (res.status != ResponseStatus.COMPLETE) {
      return MyResponse.error(res.error ?? S.current.errorGeneric);
    }
    final data = res.data;
    if (data == null) return MyResponse.complete(null);
    if (data is! Map<String, dynamic>) return MyResponse.error(S.current.errorGeneric);
    final membership = MembershipModel.fromJson(data);
    if (membership == null) return MyResponse.error(S.current.errorGeneric);
    return MyResponse.complete(membership);
  }

  /// Completes with the new company id.
  Future<MyResponse<String, dynamic>> createCompany({
    required String name,
    String? registrationNo,
    required int fiscalYearStartMonth,
  }) async {
    final regNo = registrationNo?.trim();
    final res = await _services.createCompany(
      name: name.trim(),
      registrationNo: regNo == null || regNo.isEmpty ? null : regNo,
      fiscalYearStartMonth: fiscalYearStartMonth,
    );
    if (res.status != ResponseStatus.COMPLETE) {
      final error = res.error;
      if (error is PostgrestException && error.message == 'already_has_company') {
        return MyResponse.error(S.current.errorAlreadyHasCompany);
      }
      return MyResponse.error(error ?? S.current.errorGeneric);
    }
    final id = res.data;
    if (id is! String || id.isEmpty) return MyResponse.error(S.current.errorGeneric);
    return MyResponse.complete(id);
  }
}
