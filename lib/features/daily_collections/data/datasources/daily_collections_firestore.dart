import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';
import '../../../../../core/firestore/firestore_id_allocator.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/create_daily_collection_req_model.dart';
import '../models/update_daily_collection_req_model.dart';

/// مصدر تحصيلات اليوم في Firestore بنفس توقيع الـ API السابق.
@singleton
class DailyCollectionsFirestoreDataSource {
  DailyCollectionsFirestoreDataSource(this._db, this._ids);

  final FirebaseFirestore _db;
  final FirestoreIdAllocator _ids;

  Future<CustomerDailyReportModel> create({
    required CreateDailyCollectionReqModel createDailyCollectionReqModel,
  }) async {
    final id = await _ids.nextId(FirestoreCollections.collections);
    final now = DateTime.now().toIso8601String();
    final ref = _db
        .collection(FirestoreCollections.collections)
        .doc(id.toString());
    await ref.set({
      'id': id,
      'customer_id': createDailyCollectionReqModel.customerId,
      'date': OperationValues.day(createDailyCollectionReqModel.date),
      'amount': createDailyCollectionReqModel.amount,
      'notes': '',
      'created_at': now,
      'updated_at': now,
    });
    return OperationResponse.build(
      _db,
      createDailyCollectionReqModel.customerId,
      createDailyCollectionReqModel.date,
    );
  }

  Future<CustomerDailyReportModel> update({
    required UpdateDailyCollectionReqModel updateDailyCollectionReqModel,
    required int id,
  }) async {
    final ref = _db
        .collection(FirestoreCollections.collections)
        .doc(id.toString());
    await ref.update({
      'amount': updateDailyCollectionReqModel.amount,
      'updated_at': DateTime.now().toIso8601String(),
    });
    final data = FirestoreDecoder.document(await ref.get());
    final customerId = (data['customer_id'] as num?)?.toInt() ?? 0;
    return OperationResponse.build(_db, customerId, null);
  }
}
