import 'package:abujena_dawajen/features/customer_account/domain/entities/customer_account_entity.dart';
import 'package:abujena_dawajen/features/customer_account/domain/services/customer_account_pdf_exporter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('export returns non-empty PDF bytes', () async {
    final account = CustomerAccountEntity(
      customerId: 7,
      entries: [
        AccountEntryEntity(
          id: 1,
          type: 'sale',
          date: DateTime.utc(2026, 12, 1),
          amount: 100,
          balanceAfter: 100,
          description: 'Sales',
        ),
      ],
      netBalance: 100,
      totalSales: 100,
      totalPayments: 0,
    );
    final bytes = await CustomerAccountPdfExporter.export(account, title: 'Statement');
    expect(bytes, isNotEmpty);
    expect(String.fromCharCodes(bytes.take(4)), '%PDF');
  });

  test('Arabic content renders when Cairo font is available', () async {
    final account = CustomerAccountEntity(
      customerId: 1,
      entries: const [],
      netBalance: 0,
      totalSales: 0,
      totalPayments: 0,
    );
    final bytes = await CustomerAccountPdfExporter.export(
      account,
      title: 'كشف حساب',
    );
    expect(bytes, isNotEmpty);
  });
}
