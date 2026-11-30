import '../models/customer_account_model.dart';

/// يحوّل المعاملات والتحصيلات إلى قيود حسابية مرتبة بالتاريخ.
class AccountEntryBuilder {
  const AccountEntryBuilder._();

  static List<AccountEntryModel> build(
    List<Map<String, dynamic>> sales,
    List<Map<String, dynamic>> payments,
  ) {
    final rows = <_Row>[];
    for (final sale in sales) {
      rows.add(_Row(
        id: (sale['id'] as num?)?.toInt() ?? 0,
        date: _date(sale['date']),
        amount: (sale['total_amount'] as num?)?.toInt() ?? 0,
        type: 'sale',
        description: 'مبيعات',
      ));
    }
    for (final payment in payments) {
      rows.add(_Row(
        id: (payment['id'] as num?)?.toInt() ?? 0,
        date: _date(payment['date']),
        amount: -((payment['amount'] as num?)?.toInt() ?? 0),
        type: 'payment',
        description: 'تحصيل',
      ));
    }
    rows.sort((a, b) => a.date.compareTo(b.date));
    var balance = 0;
    final entries = <AccountEntryModel>[];
    for (final row in rows) {
      balance += row.amount;
      entries.add(AccountEntryModel(
        id: row.id,
        type: row.type,
        date: row.date,
        amount: row.amount,
        balanceAfter: balance,
        description: row.description,
      ));
    }
    return entries.reversed.toList();
  }

  static DateTime _date(Object? value) =>
      DateTime.tryParse(value?.toString() ?? '') ?? DateTime(1970);
}

class _Row {
  const _Row({
    required this.id,
    required this.date,
    required this.amount,
    required this.type,
    required this.description,
  });

  final int id;
  final DateTime date;
  final int amount;
  final String type;
  final String description;
}
