import 'package:intl/intl.dart';

import '../../models/customer_daily_report_res_model.dart';
import '../../models/customer_statement_res_model.dart';
import '../product_lookup.dart';
import '../report_id.dart';
import 'details/report_details_values.dart';
import 'report_data.dart';
import 'report_values.dart';

/// يبني تفاصيل تقرير يوم واحد وكشف حساب العميل من البيانات الخام.
class ReportBuilder {
  ReportBuilder(this.data);

  final ReportData data;

  CustomerDailyReportDetailsResModel details(int customerId, String date) {
    final products = ProductLookup.map(data.products);
    return CustomerDailyReportDetailsResModel(
      id: ReportId.encode(customerId, date),
      yesterdayClosedBalance: _balance(customerId, date, inclusive: false),
      transactions: ReportDetailsValues.transactions(
        data.transactions,
        customerId,
        date,
        products,
      ),
      totalTransactionsAmount: _sales(customerId, date),
      collections: ReportDetailsValues.collections(
        data.collections,
        customerId,
        date,
      ),
      orders: ReportDetailsValues.orders(data.orders, customerId, date),
      closingBalance: _balance(customerId, date),
      createdAt: date,
    );
  }

  CustomerStatementReportDetailsResModel statement(int customerId, int days) {
    final now = DateTime.now();
    final end = DateTime(now.year, now.month, now.day);
    final start = end.subtract(Duration(days: days - 1));
    final dates = List<DateTime>.generate(
      days,
      (i) => start.add(Duration(days: i)),
    ).reversed.map(DateFormat('yyyy-MM-dd').format).toList();
    return CustomerStatementReportDetailsResModel(
      period: PeriodModel(from: start, to: end),
      data: dates.map((date) => details(customerId, date)).toList(),
    );
  }

  int _sales(int customerId, String date) =>
      ReportValues.salesUpTo(data.transactions, customerId, date);

  int _balance(int customerId, String date, {bool inclusive = true}) {
    final sales = ReportValues.salesUpTo(
      data.transactions,
      customerId,
      date,
      inclusive: inclusive,
    );
    final collected = ReportValues.collectionsUpTo(
      data.collections,
      customerId,
      date,
      inclusive: inclusive,
    );
    return sales - collected;
  }
}
