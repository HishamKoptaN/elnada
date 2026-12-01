import 'package:abujena_dawajen/core/firestore/firestore_decoder.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FirestoreDecoder', () {
    test('fromMap returns empty for empty input', () {
      expect(FirestoreDecoder.fromMap(const {}), isEmpty);
    });

    test('converts Timestamp to ISO-8601 string', () {
      final dt = DateTime.utc(2026, 12, 1, 10, 30);
      final out = FirestoreDecoder.fromMap({'created_at': Timestamp.fromDate(dt)});
      expect(out['created_at'], Timestamp.fromDate(dt).toDate().toIso8601String());
    });

    test('converts nested maps recursively', () {
      final out = FirestoreDecoder.fromMap(const {
        'a': {'b': 1, 'c': {'d': 2}},
      });
      expect(out['a'], {'b': 1, 'c': {'d': 2}});
    });

    test('converts lists and nested timestamps', () {
      final dt = DateTime.utc(2026, 1, 2);
      final out = FirestoreDecoder.fromMap({
        'items': [1, 'x', {'t': Timestamp.fromDate(dt)}],
      });
      expect((out['items'] as List).length, 3);
      expect((out['items'] as List)[0], 1);
      expect(((out['items'] as List)[2] as Map)['t'], Timestamp.fromDate(dt).toDate().toIso8601String());
    });

    test('leaves scalars unchanged', () {
      final out = FirestoreDecoder.fromMap(const {
        'n': 5,
        'd': 1.5,
        's': 'text',
        'b': true,
        'null': null,
      });
      expect(out['n'], 5);
      expect(out['d'], 1.5);
      expect(out['s'], 'text');
      expect(out['b'], true);
      expect(out['null'], isNull);
    });
  });
}
