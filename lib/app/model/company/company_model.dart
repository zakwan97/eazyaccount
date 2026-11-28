/// The signed-in user's role in a company (`member_role` in Postgres).
enum MemberRole {
  owner,
  accountant,
  viewer,
  unknown;

  static MemberRole fromJson(Object? value) => switch (value) {
        'owner' => MemberRole.owner,
        'accountant' => MemberRole.accountant,
        'viewer' => MemberRole.viewer,
        _ => MemberRole.unknown,
      };

  /// Matches the `accounts_insert/update/delete` RLS policies.
  bool get canEditBooks => this == MemberRole.owner || this == MemberRole.accountant;
}

/// A row of the `companies` table.
class CompanyModel {
  const CompanyModel({
    required this.id,
    required this.name,
    this.registrationNo,
    this.currency = 'MYR',
    this.fiscalYearStartMonth = 1,
  });

  final String id;
  final String name;
  final String? registrationNo;
  final String currency;

  /// 1 = January.
  final int fiscalYearStartMonth;

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    final month = json['fiscal_year_start_month'];
    final regNo = json['registration_no'];
    final currency = json['currency'];
    return CompanyModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] is String ? json['name'] as String : '',
      registrationNo: regNo is String && regNo.isNotEmpty ? regNo : null,
      currency: currency is String && currency.isNotEmpty ? currency.trim() : 'MYR',
      fiscalYearStartMonth: month is int && month >= 1 && month <= 12 ? month : 1,
    );
  }
}

/// The signed-in user's company together with their role in it.
class MembershipModel {
  const MembershipModel({required this.company, required this.role});

  final CompanyModel company;
  final MemberRole role;

  /// Parses a `company_members` row selected as `role, companies(*)`.
  /// Returns null when the embedded company is missing.
  static MembershipModel? fromJson(Map<String, dynamic> json) {
    final company = json['companies'];
    if (company is! Map<String, dynamic>) return null;
    return MembershipModel(
      company: CompanyModel.fromJson(company),
      role: MemberRole.fromJson(json['role']),
    );
  }
}
