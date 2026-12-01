import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/update_daily_transaction_req_model.dart';

/// مصدر تعديل تفاصيل المعاملة في Firestore.
@singleton
class TransactionsDetailsFirestoreDataSource {
  TransactionsDetailsFirestoreDataSource(this._db);

  final FirebaseFirestore _db;

  Future<CustomerDailyReportModel> update({
    required UpdateTransactionDetailsReqModel updateTransactionDetailsReq,
    required int id,
  }) async {
    final ref = _db
        .collection(FirestoreCollections.transactions)
        .doc(id.toString());
    final snap = await ref.get();
    if (!snap.exists) return const CustomerDailyReportModel();
    final data = FirestoreDecoder.document(snap);
    final rows = (data['details'] as List<dynamic>? ?? []).map((raw) {
      final detail = Map<String, dynamic>.from(raw as Map);
      final price = (detail['price_at_time'] as num?)?.toDouble() ?? 0;
      final total = OperationValues.total(
        updateTransactionDetailsReq.weight,
        price,
        detail['discount'] ?? 0,
      );
      return <String, dynamic>{
        ...detail,
        'weight': updateTransactionDetailsReq.weight,
        'total': total,
      };
    }).toList();
    final amount = rows.fold<int>(
      0,
      (sum, row) => sum + ((row['total'] as num?)?.toInt() ?? 0),
    );
    await ref.update({
      'details': rows,
      'cage': updateTransactionDetailsReq.cage,
      'total_amount': amount,
      'updated_at': DateTime.now().toIso8601String(),
    });
    final customerId = (data['customer_id'] as num?)?.toInt() ?? 0;
    return OperationResponse.build(_db, customerId, null);
  }
}
