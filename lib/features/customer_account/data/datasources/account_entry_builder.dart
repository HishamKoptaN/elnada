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
        id: _int(sale['id']),
        date: _date(sale['date']),
        amount: _int(sale['total_amount']),
        type: 'sale',
        description: 'مبيعات',
      ));
    }
    for (final payment in payments) {
      rows.add(_Row(
        id: _int(payment['id']),
        date: _date(payment['date']),
        amount: -_int(payment['amount']),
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

  /// يحوّل القيمة إلى عدد صحيح؛ القيم الناقصة أو غير الصالحة تصبح 0.
  static int _int(Object? value) {
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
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
