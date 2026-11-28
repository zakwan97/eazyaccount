/// Debit or credit (`balance_side` in Postgres).
enum BalanceSide {
  debit,
  credit;

  static BalanceSide fromJson(Object? value) =>
      value == 'credit' ? BalanceSide.credit : BalanceSide.debit;

  String toJson() => name;

  BalanceSide get opposite => this == debit ? credit : debit;
}

/// The five account classes (`account_type` in Postgres), in statement order.
enum AccountType {
  asset,
  liability,
  equity,
  revenue,
  expense;

  /// Null for a value this app doesn't know.
  static AccountType? tryFromJson(Object? value) => switch (value) {
        'asset' => AccountType.asset,
        'liability' => AccountType.liability,
        'equity' => AccountType.equity,
        'revenue' => AccountType.revenue,
        'expense' => AccountType.expense,
        _ => null,
      };

  String toJson() => name;

  /// Assets and expenses increase on the debit side; the rest on the credit side.
  BalanceSide get normalBalance =>
      this == asset || this == expense ? BalanceSide.debit : BalanceSide.credit;
}

/// A row of the `accounts` table (one line of the chart of accounts).
class AccountModel {
  const AccountModel({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    required this.normalBalance,
    this.description,
    this.isActive = true,
  });

  final String id;
  final String code;
  final String name;
  final AccountType type;
  final BalanceSide normalBalance;
  final String? description;
  final bool isActive;

  /// Balance opposite to its type, e.g. Accumulated Depreciation, Drawings.
  bool get isContra => normalBalance != type.normalBalance;

  /// Returns null for rows whose type this app doesn't know.
  static AccountModel? fromJson(Map<String, dynamic> json) {
    final type = AccountType.tryFromJson(json['type']);
    if (type == null) return null;
    final description = json['description'];
    return AccountModel(
      id: json['id']?.toString() ?? '',
      code: json['code']?.toString() ?? '',
      name: json['name'] is String ? json['name'] as String : '',
      type: type,
      normalBalance: json['normal_balance'] == null
          ? type.normalBalance
          : BalanceSide.fromJson(json['normal_balance']),
      description: description is String && description.isNotEmpty ? description : null,
      isActive: json['is_active'] is bool ? json['is_active'] as bool : true,
    );
  }

  AccountModel copyWith({bool? isActive}) => AccountModel(
        id: id,
        code: code,
        name: name,
        type: type,
        normalBalance: normalBalance,
        description: description,
        isActive: isActive ?? this.isActive,
      );
}

/// What the account form submits, for both create and edit.
class AccountDraft {
  const AccountDraft({
    required this.code,
    required this.name,
    required this.type,
    required this.isContra,
    this.description,
    this.isActive = true,
  });

  final String code;
  final String name;
  final AccountType type;
  final bool isContra;
  final String? description;
  final bool isActive;

  BalanceSide get normalBalance =>
      isContra ? type.normalBalance.opposite : type.normalBalance;

  /// Columns for insert/update. `company_id` is added by the service on insert.
  Map<String, dynamic> toJson() {
    final desc = description?.trim();
    return {
      'code': code.trim(),
      'name': name.trim(),
      'type': type.toJson(),
      'normal_balance': normalBalance.toJson(),
      'description': desc == null || desc.isEmpty ? null : desc,
      'is_active': isActive,
    };
  }
}
