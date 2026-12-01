import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_id_allocator.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/price_discount_req_model.dart';

/// مصدر الخصومات السعرية في Firestore بنفس توقيع الـ API السابق.
@singleton
class PriceDiscountFirestoreDataSource {
  PriceDiscountFirestoreDataSource(this._db, this._ids);

  final FirebaseFirestore _db;
  final FirestoreIdAllocator _ids;

  Future<CustomerDailyReportModel> priceDiscount({
    required PriceDiscountReqModel priceDiscountReq,
  }) async {
    final id = await _ids.nextId(FirestoreCollections.priceDiscounts);
    final now = DateTime.now().toIso8601String();
    final ref = _db
        .collection(FirestoreCollections.priceDiscounts)
        .doc(id.toString());
    await ref.set({
      'id': id,
      'customer_id': priceDiscountReq.customerId,
      'product_id': priceDiscountReq.productId,
      'discount_value': priceDiscountReq.discountValue.round(),
      'created_at': now,
      'updated_at': now,
    });
    return OperationResponse.build(_db, priceDiscountReq.customerId, null);
  }
}
