import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_id_allocator.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/return_product_weight_model.dart';

/// مصدر مرتجعات الوزن في Firestore بنفس توقيع الـ API السابق.
@singleton
class ReturnProductsFirestoreDataSource {
  ReturnProductsFirestoreDataSource(this._db, this._ids);

  final FirebaseFirestore _db;
  final FirestoreIdAllocator _ids;

  Future<CustomerDailyReportModel> returnWeight({
    required ReturnProductWeightReqModel returnProductWeightReq,
  }) async {
    final id = await _ids.nextId(FirestoreCollections.returns);
    final now = DateTime.now().toIso8601String();
    final ref = _db.collection(FirestoreCollections.returns).doc(id.toString());
    await ref.set({
      'id': id,
      'detail_id': returnProductWeightReq.id,
      'customer_id': returnProductWeightReq.customerId,
      'product_id': returnProductWeightReq.productId,
      'weight': returnProductWeightReq.weight,
      'date': OperationValues.day(returnProductWeightReq.date),
      'created_at': now,
      'updated_at': now,
    });
    return OperationResponse.build(
      _db,
      returnProductWeightReq.customerId,
      returnProductWeightReq.date,
    );
  }
}
