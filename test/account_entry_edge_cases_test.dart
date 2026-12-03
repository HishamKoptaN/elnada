import 'package:abujena_dawajen/features/customer_account/data/datasources/account_entry_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccountEntryBuilder edge cases', () {
    test('string numeric values are parsed safely', () {
      final entries = AccountEntryBuilder.build(
        const [
          {'id': '1', 'date': '2026-01-01', 'total_amount': '100'},
        ],
        const [
          {'id': '2', 'date': '2026-01-02', 'amount': '40'},
        ],
      );
      expect(entries.first.amount, -40);
      expect(entries.last.amount, 100);
      expect(entries.first.balanceAfter, 60);
      expect(entries.last.balanceAfter, 100);
    });

    test('non-numeric values default to zero', () {
      final entries = AccountEntryBuilder.build(
        const [
          {'id': 1, 'date': '2026-01-01', 'total_amount': 'abc'},
        ],
        const [
          {'id': 2, 'date': '2026-01-02', 'amount': 'xyz'},
        ],
      );
      expect(entries.every((e) => e.amount == 0), isTrue);
    });

    test('same date keeps sale before payment after sorting', () {
      final entries = AccountEntryBuilder.build(
        const [
          {'id': 1, 'date': '2026-01-01', 'total_amount': 50},
        ],
        const [
          {'id': 2, 'date': '2026-01-01', 'amount': 20},
        ],
      );
      expect(entries.length, 2);
      expect(entries.first.balanceAfter, 30);
      expect(entries.last.balanceAfter, 50);
    });
  });
}
