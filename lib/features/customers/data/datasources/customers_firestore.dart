import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

import '../../../../core/firestore/firestore_collections.dart';
import '../../../../core/firestore/firestore_decoder.dart';
import '../../../../core/firestore/firestore_id_allocator.dart';
import '../models/create_customer_req_model.dart';
import '../models/customer_daily_report_res_model.dart';
import '../models/customer_daily_reports_res_model.dart';
import '../models/customer_statement_res_model.dart';
import 'aggregation/list/report_list_builder.dart';
import 'aggregation/report_builder.dart';
import 'aggregation/report_data.dart';
import 'report_id.dart';

/// مصدر بيانات العملاء والتقارير من Firestore بنفس توقيع
/// `CustomersApi` السابق، مع حساب الأرصدة من العمليات الخام محلياً.
@singleton
class CustomersFirestoreDataSource {
  CustomersFirestoreDataSource(this._firestore, this._idAllocator);

  final FirebaseFirestore _firestore;
  final FirestoreIdAllocator _idAllocator;

  Future<CustomerDailyReportsResModel> getCustomers({
    required String date,
    String? query,
  }) async {
    final data = await ReportData.load(_firestore, date);
    return ReportListBuilder(data).build(date, query);
  }

  Future<CustomerDailyReportDetailsResModel> getCustomerDailyReport({
    required int id,
  }) async {
    final report = ReportId.decode(id);
    final data = await ReportData.load(_firestore, report.date);
    return ReportBuilder(data).details(report.customerId, report.date);
  }

  Future<CustomerStatementReportDetailsResModel>
  getCustomerDailyReportStatement({required int id, int? days}) async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final data = await ReportData.load(_firestore, today);
    return ReportBuilder(data).statement(id, days ?? 2);
  }

  Future<CustomerDailyReportModel> create({
    required CreateCustomerModel createCustomer,
  }) async {
    final id = await _idAllocator.nextId(FirestoreCollections.customers);
    final now = DateTime.now().toIso8601String();
    await _firestore
        .collection(FirestoreCollections.customers)
        .doc(id.toString())
        .set({
      'id': id,
      'number': createCustomer.number,
      'name': createCustomer.name,
      'phone': '',
      'category': createCustomer.category,
      'created_at': now,
      'updated_at': now,
    });
    return CustomerDailyReportModel(
      id: ReportId.encode(
        id,
        DateFormat('yyyy-MM-dd').format(DateTime.now()),
      ),
      customer: CustomerModel(
        id: id,
        number: createCustomer.number,
        name: createCustomer.name,
        phone: '',
      ),
      yesterdayClosedBalance: 0,
      totalCollections: 0,
      closingBalance: 0,
    );
  }

  /// يحدّث تصنيف عميل موجود ويعيد مستند العميل المحدَّث.
  Future<CustomerModel> updateCategory({
    required int id,
    required String category,
  }) async {
    final ref = _firestore
        .collection(FirestoreCollections.customers)
        .doc(id.toString());
    await ref.update({
      'category': category,
      'updated_at': DateTime.now().toIso8601String(),
    });
    return CustomerModel.fromJson(FirestoreDecoder.document(await ref.get()));
  }
}
