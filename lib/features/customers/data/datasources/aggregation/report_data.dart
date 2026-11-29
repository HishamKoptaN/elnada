import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';

/// يقرأ جميع العمليات الخام اللازمة لحساب التقارير من Firestore.
class ReportData {
  ReportData._({
    required this.customers,
    required this.products,
    required this.prices,
    required this.transactions,
    required this.collections,
    required this.orders,
    required this.returns,
    required this.discounts,
    required this.canInsertPreviusDayData,
  });

  final List<Map<String, dynamic>> customers;
  final List<Map<String, dynamic>> products;
  final List<Map<String, dynamic>> prices;
  final List<Map<String, dynamic>> transactions;
  final List<Map<String, dynamic>> collections;
  final List<Map<String, dynamic>> orders;
  final List<Map<String, dynamic>> returns;
  final List<Map<String, dynamic>> discounts;
  final bool canInsertPreviusDayData;

  static Future<ReportData> load(FirebaseFirestore db, String date) async {
    final settings = await db
        .collection(FirestoreCollections.settings)
        .doc('current')
        .get();
    return ReportData._(
      customers: await _all(db, FirestoreCollections.customers),
      products: await _all(db, FirestoreCollections.products),
      prices: await _byDate(db, FirestoreCollections.productDailyPrices, date),
      transactions: await _all(db, FirestoreCollections.transactions),
      collections: await _all(db, FirestoreCollections.collections),
      orders: await _all(db, FirestoreCollections.orders),
      returns: await _all(db, FirestoreCollections.returns),
      discounts: await _all(db, FirestoreCollections.priceDiscounts),
      canInsertPreviusDayData:
          settings.data()?['can_insert_previus_day_data'] as bool? ?? false,
    );
  }

  static Future<List<Map<String, dynamic>>> _all(
    FirebaseFirestore db,
    String name,
  ) async {
    final snap = await db.collection(name).get();
    return snap.docs.map(FirestoreDecoder.document).toList();
  }

  static Future<List<Map<String, dynamic>>> _byDate(
    FirebaseFirestore db,
    String name,
    String date,
  ) async {
    final snap = await db.collection(name).where('date', isEqualTo: date).get();
    return snap.docs.map(FirestoreDecoder.document).toList();
  }
}
