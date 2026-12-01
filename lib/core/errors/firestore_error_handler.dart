import 'package:firebase_core/firebase_core.dart';

import 'api_error_model.dart';

/// يترجم أخطاء Firestore إلى [ApiErrorModel] المعتمد في التطبيق.
class FirestoreErrorHandler {
  const FirestoreErrorHandler._();

  static ApiErrorModel handle(FirebaseException error) {
    final code = error.code;
    return switch (code) {
      'permission-denied' => ApiErrorModel(
          message: 'ليس لديك صلاحية للوصول إلى هذه البيانات',
          statusCode: 403,
          error: code,
        ),
      'unavailable' || 'network-request-failed' => ApiErrorModel(
          message: 'تعذّر الاتصال بخادم البيانات، تحقق من الإنترنت',
          statusCode: 0,
          error: code,
        ),
      'deadline-exceeded' => ApiErrorModel(
          message: 'استغرق الاتصال بالخادم وقتاً أطول من المتوقع',
          statusCode: 408,
          error: code,
        ),
      'not-found' => ApiErrorModel(
          message: 'البيانات المطلوبة غير موجودة',
          statusCode: 404,
          error: code,
        ),
      'already-exists' => ApiErrorModel(
          message: 'هذا السجل موجود بالفعل',
          statusCode: 409,
          error: code,
        ),
      'resource-exhausted' => ApiErrorModel(
          message: 'تم تجاوز حد الطلبات المسموح، حاول لاحقاً',
          statusCode: 429,
          error: code,
        ),
      _ => ApiErrorModel(
          message: error.message ?? 'حدث خطأ غير متوقع في قاعدة البيانات',
          statusCode: 500,
          error: code,
        ),
    };
  }
}
