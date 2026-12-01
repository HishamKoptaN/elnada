import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';
import '../../domain/entities/customer_category.dart';

/// يجلب سعر المنتج حسب يوم العملية وتصنيف العميل.
class OperationPrice {
  const OperationPrice._();

  /// سعر الجملة لليوم، مع الرجوع لأحدث سعر متاح.
  static Future<double> forDay(
    FirebaseFirestore db,
    int productId,
    String date,
  ) => _lookup(db, productId, date, 'price');

  /// سعر القطاعي لليوم إن وُجد، وإلا سعر الجملة.
  static Future<double> segmentForDay(
    FirebaseFirestore db,
    int productId,
    String date,
  ) async {
    final value = await _lookup(db, productId, date, 'segment_price');
    return value > 0 ? value : forDay(db, productId, date);
  }

  /// يختار السعر تلقائياً من تصنيف العميل.
  static Future<double> forCustomer(
    FirebaseFirestore db,
    int customerId,
    int productId,
    String date,
  ) async {
    final snap = await db
        .collection(FirestoreCollections.customers)
        .doc(customerId.toString())
        .get();
    final category = snap.data()?['category'] as String?;
    if (CustomerCategory.isSegment(category)) {
      return segmentForDay(db, productId, date);
    }
    return forDay(db, productId, date);
  }

  static Future<double> _lookup(
    FirebaseFirestore db,
    int productId,
    String date,
    String field,
  ) async {
    final collection = db.collection(FirestoreCollections.productDailyPrices);
    final today = await collection
        .where('product_id', isEqualTo: productId)
        .where('date', isEqualTo: date)
        .limit(1)
        .get();
    if (today.docs.isNotEmpty) {
      final value = FirestoreDecoder.document(today.docs.first)[field];
      if (value is num) return value.toDouble();
    }
    final latest = await collection
        .where('product_id', isEqualTo: productId)
        .orderBy('date', descending: true)
        .limit(1)
        .get();
    if (latest.docs.isEmpty) return 0;
    final value = FirestoreDecoder.document(latest.docs.first)[field];
    return value is num ? value.toDouble() : 0;
  }
}
