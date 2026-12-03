import 'package:abujena_dawajen/core/errors/api_error_handler.dart';
import 'package:abujena_dawajen/core/errors/api_error_model.dart';
import 'package:abujena_dawajen/core/errors/app_error_handler.dart';
import 'package:abujena_dawajen/core/errors/failures.dart';
import 'package:abujena_dawajen/core/errors/firebase_failures.dart' show FirebaseFailure;
import 'package:flutter_test/flutter_test.dart';

class _FakeFirebaseFailure extends FirebaseFailure {
  const _FakeFirebaseFailure(String message, String code)
      : super(message: message, code: code);
}

void main() {
  group('AppErrorHandler', () {
    test('toFailure maps String', () {
      final f = AppErrorHandler.toFailure('خطأ');
      expect(f, isA<ServerFailure>());
      expect(f.errorMessage, 'خطأ');
    });

    test('toFailure maps unknown error', () {
      expect(AppErrorHandler.toFailure(Object()).errorMessage, 'Unexpected error occurred');
    });

    test('toFailure maps FirebaseFailure', () {
      final f = AppErrorHandler.toFailure(const _FakeFirebaseFailure('فشل', 'x'));
      expect(f.errorMessage, 'فشل');
    });

    test('toApiError maps String to 500 client_error', () {
      final e = AppErrorHandler.toApiError(' خطأ ');
      expect(e.statusCode, 500);
      expect(e.error, 'client_error');
      expect(e.message, ' خطأ ');
    });

    test('toApiError maps FirebaseFailure to 400', () {
      final e = AppErrorHandler.toApiError(const _FakeFirebaseFailure('فشل', 'code-x'));
      expect(e.statusCode, 400);
      expect(e.error, 'code-x');
    });

    test('toApiError maps unknown to unexpected_error', () {
      final e = AppErrorHandler.toApiError(Object());
      expect(e.statusCode, 500);
      expect(e.error, 'unexpected_error');
    });

    test('toMessage uses Failure.errorMessage', () {
      expect(AppErrorHandler.toMessage(const Failure.networkFailure(message: 'شبكة')), 'شبكة');
    });

    test('toMessage uses arabic fallback for unknown', () {
      expect(AppErrorHandler.toMessage(Object()), 'حدث خطأ غير متوقع، حاول مرة أخرى');
    });
  });

  group('ApiErrorHandler', () {
    test('returns same model when input is ApiErrorModel', () {
      const e = ApiErrorModel(message: 'موجود', statusCode: 403);
      expect(ApiErrorHandler.handle(error: e), same(e));
    });

    test('maps String to client_error', () {
      final e = ApiErrorHandler.handle(error: 'سلسلة');
      expect(e.error, 'client_error');
      expect(e.statusCode, 500);
    });

    test('maps unknown to arabic fallback', () {
      expect(ApiErrorHandler.handle(error: Object()).message, 'حدث خطأ غير متوقع، حاول مرة أخرى');
    });
  });
}
