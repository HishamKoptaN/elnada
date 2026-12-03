import 'package:abujena_dawajen/features/customer_account/domain/entities/customer_account_entity.dart';
import 'package:abujena_dawajen/features/customer_account/domain/services/customer_account_csv_exporter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final account = CustomerAccountEntity(
    customerId: 7,
    netBalance: 50,
    totalSales: 100,
    totalPayments: 50,
    entries: [
      AccountEntryEntity(
        id: 1,
        type: 'sale',
        date: DateTime.utc(2026, 12, 1),
        amount: 100,
        balanceAfter: 100,
        description: 'مبيعات, نقداً',
      ),
      AccountEntryEntity(
        id: 2,
        type: 'payment',
        date: DateTime.utc(2026, 12, 2),
        amount: -50,
        balanceAfter: 50,
        description: 'تحصيل "كاش"',
      ),
    ],
  );

  test('exports summary + header + rows', () {
    final csv = CustomerAccountCsvExporter.export(account);
    expect(csv, contains('netBalance,50'));
    expect(csv, contains('totalSales,100'));
    expect(csv, contains('totalPayments,50'));
    expect(csv, contains('id,type,date,amount,balanceAfter,description'));
    expect(csv, contains('1,sale,2026-12-01T00:00:00.000Z,100,100'));
    expect(csv, contains('2,payment,2026-12-02T00:00:00.000Z,-50,50'));
  });

  test('escapes commas and quotes', () {
    final csv = CustomerAccountCsvExporter.export(account);
    expect(csv, contains('"مبيعات, نقداً"'));
    expect(csv, contains('"تحصيل ""كاش"""'));
  });
}
