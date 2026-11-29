import '../../../models/customer_daily_reports_res_model.dart';

/// مجاميع التحصيلات والمبيعات اليومية لعميل واحد.
class ReportListValues {
  const ReportListValues._();

  static int collected(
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
        .fold<int>(
          0,
          (sum, row) => sum + ((row['amount'] as num?)?.toInt() ?? 0),
        );
  }

  static List<ProductDailyTotalModel> totals(
    List<Map<String, dynamic>> transactions,
    int customerId,
    String date,
  ) {
    final weights = <int, double>{};
    final amounts = <int, int>{};
    for (final tx in transactions) {
      if ((tx['customer_id'] as num?)?.toInt() != customerId ||
          tx['date'] != date) {
        continue;
      }
      for (final raw in tx['details'] as List<dynamic>? ?? []) {
        final detail = raw as Map<String, dynamic>;
        final id = (detail['product_id'] as num).toInt();
        final weight = (detail['weight'] as num?)?.toDouble() ?? 0;
        final price = (detail['price_at_time'] as num?)?.toDouble() ?? 0;
        final discount = (detail['discount'] as num?)?.toInt() ?? 0;
        weights[id] = (weights[id] ?? 0) + weight;
        amounts[id] = (amounts[id] ?? 0) + (weight * price - discount).round();
      }
    }
    return weights.entries
        .map(
          (e) => ProductDailyTotalModel(
            productId: e.key,
            totalWeight: double.parse(e.value.toStringAsFixed(2)),
            totalAmount: amounts[e.key] ?? 0,
          ),
        )
        .toList();
  }
}
