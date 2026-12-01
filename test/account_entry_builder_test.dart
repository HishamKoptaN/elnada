import 'package:abujena_dawajen/features/customer_account/data/datasources/account_entry_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccountEntryBuilder', () {
    test('empty input returns empty list', () {
      expect(AccountEntryBuilder.build(const [], const []), isEmpty);
    });

    test('sales add and payments subtract, sorted by date', () {
      final entries = AccountEntryBuilder.build(
        const [
          {'id': 1, 'date': '2026-12-02', 'total_amount': 100},
          {'id': 2, 'date': '2026-12-01', 'total_amount': 50},
        ],
        const [
          {'id': 3, 'date': '2026-12-03', 'amount': 30},
        ],
      );

      // المرتبة عكسياً بالأحدث أولاً
      expect(entries.first.type, 'payment'); // الأحدث 2026-12-03
      expect(entries.first.amount, -30);
      expect(entries.length, 3);

      // تحقق الرصيد المتحرك من الأقدم إلى الأحدث
      final chronological = entries.reversed.toList();
      expect(chronological[0].balanceAfter, 50); // +50
      expect(chronological[1].balanceAfter, 150); // +50 +100
      expect(chronological[2].balanceAfter, 120); // +50 +100 -30
    });

    test('missing amounts default to zero', () {
      final entries = AccountEntryBuilder.build(
        const [
          {'id': 1, 'date': '2026-12-01'}, // no total_amount
          {'id': 2, 'date': 'bad-date'}, // invalid date + no total_amount
        ],
        const [],
      );
      expect(entries.length, 2);
      for (final e in entries) {
        expect(e.amount, 0);
      }
    });
  });
}
