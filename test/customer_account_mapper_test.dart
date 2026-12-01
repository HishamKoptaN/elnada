import 'package:abujena_dawajen/features/customer_account/data/mappers/customer_account_mapper.dart';
import 'package:abujena_dawajen/features/customer_account/data/models/customer_account_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final entry = AccountEntryModel(
    id: 1,
    type: 'sale',
    date: DateTime(2026, 12, 1),
    amount: 100,
    balanceAfter: 100,
    description: 'مبيعات',
  );

  test('AccountEntryModel maps to entity', () {
    final e = entry.toEntity();
    expect(e.id, 1);
    expect(e.type, 'sale');
    expect(e.amount, 100);
    expect(e.balanceAfter, 100);
    expect(e.description, 'مبيعات');
  });

  test('CustomerAccountModel maps to entity with totals', () {
    final model = CustomerAccountModel(
      customerId: 7,
      entries: [entry],
      netBalance: 100,
      totalSales: 100,
      totalPayments: 0,
    );
    final entity = model.toEntity();
    expect(entity.customerId, 7);
    expect(entity.entries.length, 1);
    expect(entity.netBalance, 100);
    expect(entity.totalSales, 100);
    expect(entity.totalPayments, 0);
  });
}
