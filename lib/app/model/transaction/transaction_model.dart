enum TransactionType {
  income,
  expense,
  unknown;

  static TransactionType fromJson(Object? value) => switch (value) {
        'income' => TransactionType.income,
        'expense' => TransactionType.expense,
        _ => TransactionType.unknown,
      };

  String toJson() => name;
}

/// A row of the `transactions` table.
class TransactionModel {
  const TransactionModel({
    required this.id,
    required this.amount,
    required this.type,
    this.description = '',
    this.date,
  });

  final String id;
  final double amount;
  final TransactionType type;
  final String description;
  final DateTime? date;

  /// Supabase returns `numeric` as a JSON number, but accept strings too.
  static double _toDouble(Object? v) => switch (v) {
        num n => n.toDouble(),
        String s => double.tryParse(s) ?? 0,
        _ => 0,
      };

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    final rawDate = json['transaction_date'];
    return TransactionModel(
      id: json['id']?.toString() ?? '',
      amount: _toDouble(json['amount']),
      type: TransactionType.fromJson(json['type']),
      description: json['description'] is String ? json['description'] as String : '',
      date: rawDate is String ? DateTime.tryParse(rawDate) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'amount': amount,
        'type': type.toJson(),
        'description': description,
        if (date != null) 'transaction_date': date?.toIso8601String(),
      };
}
