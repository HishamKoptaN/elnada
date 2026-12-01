import 'package:abujena_dawajen/features/customers/data/datasources/report_id.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ReportId', () {
    test('encode combines customer id and date', () {
      expect(ReportId.encode(42, '2026-12-01'), 42 * 100000000 + 20261201);
      expect(ReportId.encode(0, '1970-01-01'), 19700101);
    });

    test('decode restores customer id and date', () {
      final r = ReportId.decode(42 * 100000000 + 20261201);
      expect(r.customerId, 42);
      expect(r.date, '2026-12-01');
    });

    test('encode/decode roundtrip', () {
      final id = ReportId.encode(123, '2025-03-07');
      final r = ReportId.decode(id);
      expect(r.customerId, 123);
      expect(r.date, '2025-03-07');
    });

    test('decode pads short digits to 8', () {
      final r = ReportId.decode(5 * 100000000 + 19700101);
      expect(r.date, '1970-01-01');
      expect(r.customerId, 5);
    });
  });
}
