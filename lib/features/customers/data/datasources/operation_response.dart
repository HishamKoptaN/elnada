import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_decoder.dart';
import '../models/customer_daily_reports_res_model.dart';
import 'report_id.dart';

/// يبني استجابة العملية بالصيغة التي تتوقعها الواجهة (تقرير العميل).
class OperationResponse {
  const OperationResponse._();

  static Future<CustomerDailyReportModel> build(
    FirebaseFirestore db,
    int customerId,
    DateTime? date,
  ) async {
    final dateString = DateFormat('yyyy-MM-dd').format(date ?? DateTime.now());
    final snap = await db
        .collection(FirestoreCollections.customers)
        .doc(customerId.toString())
        .get();
    return CustomerDailyReportModel(
      id: ReportId.encode(customerId, dateString),
      customer: CustomerModel.fromJson(FirestoreDecoder.document(snap)),
      yesterdayClosedBalance: 0,
      totalCollections: 0,
      closingBalance: 0,
    );
  }
}
