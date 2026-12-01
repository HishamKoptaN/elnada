import 'package:cloud_firestore/cloud_firestore.dart';

/// يحوّل مستندات Firestore إلى خرائط صالحة لـ `fromJson`.
///
/// الـ Models الحالية تقرأ التواريخ كنصوص ISO-8601، بينما
/// يعيد Firestore كائنات [Timestamp]، فيتم تحويلها هنا.
class FirestoreDecoder {
  const FirestoreDecoder._();

  /// يفك ترميز مستند Firestore كاملاً إلى خريطة.
  static Map<String, dynamic> document(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    return fromMap(doc.data() ?? <String, dynamic>{});
  }

  /// يفك ترميز خريطة عمومية مع تحويل القيم المتداخلة.
  static Map<String, dynamic> fromMap(Map<String, dynamic> data) {
    return data.map((key, value) => MapEntry(key, _convert(value)));
  }

  static Object? _convert(Object? value) {
    if (value is Timestamp) {
      return value.toDate().toIso8601String();
    }
    if (value is Map) {
      return fromMap(Map<String, dynamic>.from(value));
    }
    if (value is List) {
      return value.map(_convert).toList();
    }
    return value;
  }
}
