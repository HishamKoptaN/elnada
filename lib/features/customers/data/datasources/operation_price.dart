import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';

/// يجلب سعر المنتج ليوم العملية مع الرجوع لأحدث سعر متاح.
class OperationPrice {
  const OperationPrice._();

  static Future<double> forDay(
    FirebaseFirestore db,
    int productId,
    String date,
  ) async {
    final collection = db.collection(FirestoreCollections.productDailyPrices);
    final today = await collection
        .where('product_id', isEqualTo: productId)
        .where('date', isEqualTo: date)
        .limit(1)
        .get();
    if (today.docs.isNotEmpty) {
      final price = FirestoreDecoder.document(today.docs.first)['price'];
      if (price is num) return price.toDouble();
    }
    final latest = await collection
        .where('product_id', isEqualTo: productId)
        .orderBy('date', descending: true)
        .limit(1)
        .get();
    if (latest.docs.isEmpty) return 0;
    final price = FirestoreDecoder.document(latest.docs.first)['price'];
    return price is num ? price.toDouble() : 0;
  }
}
