import '../../../../../daily_collections/data/models/collection_model.dart';
import '../../../../../daily_transactions/data/models/transaction_model.dart';
import '../../../models/customer_daily_report_res_model.dart'
    show ProductOrderModel;
import '../../../models/customer_daily_reports_res_model.dart'
    show ProductModel;
import '../../product_lookup.dart';

/// يحوّل عمليات اليوم إلى نماذج تفاصيل التقرير.
class ReportDetailsValues {
  const ReportDetailsValues._();

  static List<DailyTransactionModel> transactions(
    List<Map<String, dynamic>> rows,
    int customerId,
    String date,
    Map<int, ProductModel> products,
  ) {
    return rows
        .where(
          (row) =>
              (row['customer_id'] as num?)?.toInt() == customerId &&
              row['date'] == date,
        )
        .map((row) {
          final details = (row['details'] as List<dynamic>? ?? [])
              .map(
                (raw) => ProductLookup.withProduct(
                  Map<String, dynamic>.from(raw as Map),
                  products,
                ),
              )
              .toList();
          return DailyTransactionModel.fromJson(
            Map<String, dynamic>.from(row)..['details'] = details,
          );
        })
        .toList();
  }

  static List<CollectionModel> collections(
    List<Map<String, dynamic>> rows,
    int customerId,
    String date,
  ) {
    return rows
        .where(
          (row) =>
              (row['customer_id'] as num?)?.toInt() == customerId &&
              row['date'] == date,
        )
        .map(CollectionModel.fromJson)
        .toList();
  }

  static List<ProductOrderModel> orders(
    List<Map<String, dynamic>> rows,
    int customerId,
    String date,
  ) {
    final counts = <int, int>{};
    for (final row in rows) {
      if ((row['customer_id'] as num?)?.toInt() != customerId ||
          row['date'] != date) {
        continue;
      }
      final id = (row['product_id'] as num).toInt();
      counts[id] = (counts[id] ?? 0) + (row['count'] as num).toInt();
    }
    return counts.entries
        .map((e) => ProductOrderModel(productId: e.key, totalCount: e.value))
        .toList();
  }
}
