import '../../../models/customer_daily_reports_res_model.dart';
import '../../product_lookup.dart';
import '../../report_id.dart';
import '../report_data.dart';
import '../report_values.dart';
import 'report_list_extras.dart';
import 'report_list_values.dart';

/// يبني قائمة التقارير اليومية للعملاء بعد حساب أرصدتهم ومجاميعهم.
class ReportListBuilder {
  ReportListBuilder(this.data);

  final ReportData data;

  CustomerDailyReportsResModel build(String date, String? query) {
    final products = ProductLookup.map(data.products);
    return CustomerDailyReportsResModel(
      canInsertPreviusDayData: data.canInsertPreviusDayData,
      productDailyPrices: data.prices.map((price) {
        final id = (price['product_id'] as num).toInt();
        return ProductPriceModel(
          product: products[id],
          productDailyprice: ProductDailyPriceModel.fromJson(price),
        );
      }).toList(),
      customerDailyReports: data.customers
          .where((customer) => _matches(customer, query))
          .map((customer) => _report(customer, date, products))
          .toList(),
    );
  }

  CustomerDailyReportModel _report(
    Map<String, dynamic> customer,
    String date,
    Map<int, ProductModel> products,
  ) {
    final id = (customer['id'] as num).toInt();
    final opening = ReportValues.salesUpTo(
          data.transactions,
          id,
          date,
          inclusive: false,
        ) -
        ReportValues.collectionsUpTo(
          data.collections,
          id,
          date,
          inclusive: false,
        );
    final closing = ReportValues.salesUpTo(data.transactions, id, date) -
        ReportValues.collectionsUpTo(data.collections, id, date);
    return CustomerDailyReportModel(
      id: ReportId.encode(id, date),
      customer: CustomerModel.fromJson(customer),
      yesterdayClosedBalance: opening,
      totalCollections: ReportListValues.collected(data.collections, id, date),
      closingBalance: closing,
      productDailyTotals: ReportListValues.totals(data.transactions, id, date),
      returns: ReportListExtras.returns(data.returns, id, date, products),
      productOrders: ReportListExtras.orders(data.orders, id, date),
      priceDiscounts: ReportListExtras.discounts(
        data.discounts,
        id,
        products,
      ),
    );
  }

  bool _matches(Map<String, dynamic> customer, String? query) {
    if (query == null || query.trim().isEmpty) return true;
    final needle = query.trim().toLowerCase();
    final name = (customer['name'] as String? ?? '').toLowerCase();
    final number = customer['number']?.toString() ?? '';
    return name.contains(needle) || number.contains(needle);
  }
}
