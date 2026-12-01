import 'package:intl/intl.dart';

/// قيم مشتركة بين مصادر العمليات اليومية.
class OperationValues {
  const OperationValues._();

  /// صيغة التاريخ المستخدمة في استعلامات Firestore.
  static String day(DateTime? date) =>
      DateFormat('yyyy-MM-dd').format(date ?? DateTime.now());

  /// إجمالي التفصيل بعد خصم السعر.
  static int total(double weight, double price, num discount) =>
      (weight * price - discount).round();

  /// تفصيل عملية بصيغة يقرأها بنّاء التقرير.
  static Map<String, dynamic> detail(
    int productId,
    double weight,
    double price,
    num discount,
    int total,
  ) {
    return {
      'product_id': productId,
      'weight': weight,
      'price_at_time': price,
      'discount': discount,
      'total': total,
    };
  }
}
