import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';
import '../../../customers/data/datasources/operation_price.dart';
import '../../../customers/data/datasources/operation_response.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/update_daily_transaction_req_model.dart';

/// تحديث معاملة موجودة بالبحث عن عميل اليوموم المنتج.
class DailyTransactionsUpdater {
  const DailyTransactionsUpdater._();

  static Future<CustomerDailyReportModel> call(
    FirebaseFirestore db,
    UpdateDailyTransactionReqModel model,
  ) async {
    final date = OperationValues.day(model.date);
    final found = await db
        .collection(FirestoreCollections.transactions)
        .where('customer_id', isEqualTo: model.customerId)
        .where('date', isEqualTo: date)
        .limit(1)
        .get();
    if (found.docs.isEmpty) {
      return OperationResponse.build(db, model.customerId, model.date);
    }
    final doc = found.docs.first;
    final old = FirestoreDecoder.document(doc);
    final rows = old['details'] as List<dynamic>? ?? [];
    final productId = rows.isEmpty
        ? 0
        : ((rows.first as Map)['product_id'] as num).toInt();
    final price = await OperationPrice.forCustomer(
      db,
      model.customerId,
      productId,
      date,
    );
    final total = OperationValues.total(model.weight, price, model.discount);
    await doc.reference.update({
      'cage': model.cage,
      'total_amount': total,
      'details': [
        OperationValues.detail(
          productId,
          model.weight,
          price,
          model.discount,
          total,
        ),
      ],
      'updated_at': DateTime.now().toIso8601String(),
    });
    return OperationResponse.build(db, model.customerId, model.date);
  }
}
