import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_id_allocator.dart';
import '../../../customers/data/datasources/operation_price.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/create_daily_transaction_req_model.dart';
import '../models/update_daily_transaction_req_model.dart';
import 'daily_transactions_firestore_update.dart';

/// مصدر معاملات اليوم في Firestore بنفس توقيع الـ API السابق.
@singleton
class DailyTransactionsFirestoreDataSource {
  DailyTransactionsFirestoreDataSource(this._db, this._ids);

  final FirebaseFirestore _db;
  final FirestoreIdAllocator _ids;

  Future<CustomerDailyReportModel> create({
    required CreateDailyTransactionReqModel createDailyTransactionReqModel,
  }) async {
    final date = OperationValues.day(createDailyTransactionReqModel.date);
    final price = await OperationPrice.forCustomer(
      _db,
      createDailyTransactionReqModel.customerId,
      createDailyTransactionReqModel.productId,
      date,
    );
    final total = OperationValues.total(
      createDailyTransactionReqModel.weight,
      price,
      createDailyTransactionReqModel.discount ?? 0,
    );
    final id = await _ids.nextId(FirestoreCollections.transactions);
    final now = DateTime.now().toIso8601String();
    final ref = _db
        .collection(FirestoreCollections.transactions)
        .doc(id.toString());
    await ref.set({
      'id': id,
      'customer_id': createDailyTransactionReqModel.customerId,
      'date': date,
      'cage': createDailyTransactionReqModel.cage,
      'total_amount': total,
      'details': [
        OperationValues.detail(
          createDailyTransactionReqModel.productId,
          createDailyTransactionReqModel.weight,
          price,
          createDailyTransactionReqModel.discount ?? 0,
          total,
        ),
      ],
      'created_at': now,
      'updated_at': now,
    });
    return OperationResponse.build(
      _db,
      createDailyTransactionReqModel.customerId,
      createDailyTransactionReqModel.date,
    );
  }

  Future<CustomerDailyReportModel> update({
    required UpdateDailyTransactionReqModel updateDailyTransactionReq,
  }) =>
      DailyTransactionsUpdater.call(_db, updateDailyTransactionReq);
}
