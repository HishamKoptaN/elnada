import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_id_allocator.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/create_daily_order_req_model.dart';
import '../models/update_daily_orders_req_model.dart';

/// مصدر طلبات اليوم في Firestore بنفس توقيع الـ API السابق.
@singleton
class DailyOrdersFirestoreDataSource {
  DailyOrdersFirestoreDataSource(this._db, this._ids);

  final FirebaseFirestore _db;
  final FirestoreIdAllocator _ids;

  Future<CustomerDailyReportModel> create({
    required CreateDailyOrderReqModel createDailyOrderReq,
  }) async {
    final id = await _ids.nextId(FirestoreCollections.orders);
    final now = DateTime.now().toIso8601String();
    await _db.collection(FirestoreCollections.orders).doc(id.toString()).set({
      'id': id,
      'customer_id': createDailyOrderReq.customerId,
      'product_id': createDailyOrderReq.productId,
      'count': createDailyOrderReq.count,
      'date': OperationValues.day(null),
      'created_at': now,
      'updated_at': now,
    });
    return OperationResponse.build(
      _db,
      createDailyOrderReq.customerId,
      null,
    );
  }

  Future<CustomerDailyReportModel> update({
    required UpdateDailyOrderReqModel updateDailyOrderReq,
  }) async {
    final found = await _db
        .collection(FirestoreCollections.orders)
        .where('customer_id', isEqualTo: updateDailyOrderReq.customerId)
        .where('product_id', isEqualTo: updateDailyOrderReq.productId)
        .where('date', isEqualTo: OperationValues.day(null))
        .limit(1)
        .get();
    if (found.docs.isNotEmpty) {
      await found.docs.first.reference.update({
        'count': updateDailyOrderReq.count,
        'updated_at': DateTime.now().toIso8601String(),
      });
    }
    return OperationResponse.build(
      _db,
      updateDailyOrderReq.customerId,
      null,
    );
  }
}
