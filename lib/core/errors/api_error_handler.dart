import 'package:firebase_core/firebase_core.dart';
import 'package:logger/logger.dart';

import 'api_error_model.dart';
import 'firestore_error_handler.dart';

/// يوحّد تحويل أخطاء Firestore والأخطاء العامة إلى [ApiErrorModel].
class ApiErrorHandler {
  static final _logger = Logger(
    printer: PrettyPrinter(methodCount: 0, errorMethodCount: 5),
  );

  static ApiErrorModel handle({
    required dynamic error,
    StackTrace? stackTrace,
  }) {
    _logger.e('Error: $error', error: error, stackTrace: stackTrace);
    if (error is ApiErrorModel) return error;
    if (error is FirebaseException) {
      return FirestoreErrorHandler.handle(error);
    }
    if (error is String) {
      return ApiErrorModel(
        message: error,
        statusCode: 500,
        error: 'client_error',
      );
    }
    return const ApiErrorModel(
      message: 'حدث خطأ غير متوقع، حاول مرة أخرى',
      statusCode: 500,
      error: 'unexpected_error',
    );
  }
}
