import 'package:abujena_dawajen/core/errors/api_error_model.dart';
import 'package:abujena_dawajen/core/errors/firestore_error_handler.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_test/flutter_test.dart';

ApiErrorModel handle(String code, [String? message]) =>
    FirestoreErrorHandler.handle(FirebaseException(plugin: 'firestore', code: code, message: message));

void main() {
  group('FirestoreErrorHandler', () {
    test('permission-denied maps to 403 with arabic message', () {
      final e = handle('permission-denied');
      expect(e.statusCode, 403);
      expect(e.error, 'permission-denied');
      expect(e.message, contains('صلاحية'));
    });

    test('network errors map to status 0', () {
      for (final code in ['unavailable', 'network-request-failed']) {
        expect(handle(code).statusCode, 0);
      }
    });

    test('deadline-exceeded maps to 408', () {
      expect(handle('deadline-exceeded').statusCode, 408);
    });

    test('not-found maps to 404', () {
      expect(handle('not-found').statusCode, 404);
    });

    test('already-exists maps to 409', () {
      expect(handle('already-exists').statusCode, 409);
    });

    test('resource-exhausted maps to 429', () {
      expect(handle('resource-exhausted').statusCode, 429);
    });

    test('unknown code maps to 500 with message', () {
      final e = handle('unknown-code', 'تفصيل الخطأ');
      expect(e.statusCode, 500);
      expect(e.message, 'تفصيل الخطأ');
      expect(e.error, 'unknown-code');
    });

    test('unknown code without message uses fallback', () {
      expect(handle('x').message, contains('قاعدة البيانات'));
    });
  });
}
