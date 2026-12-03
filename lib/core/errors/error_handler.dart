import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import 'api_error_handler.dart';

class AppErrorHandler {
  static void handleError(dynamic error, StackTrace? stackTrace) {
    if (kDebugMode) {
      debugPrint('Error: $error');
      debugPrint('Stack trace: $stackTrace');
    }
    if (kReleaseMode) {
      // TODO: Integrate with Firebase Crashlytics or similar service
    }
  }

  /// Gets a user-friendly error message from any type of error.
  static String getErrorMessage(dynamic error) {
    if (error is FirebaseException) {
      return ApiErrorHandler.handle(error: error).message ??
          'حدث خطأ في قاعدة البيانات';
    }
    if (error is String) return error;
    if (error is FormatException) return 'تنسيق البيانات غير صالح';
    if (error is TypeError) return 'خطأ في نوع البيانات';
    return 'حدث خطأ غير متوقع';
  }
}

class ErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorWidget({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              message,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
