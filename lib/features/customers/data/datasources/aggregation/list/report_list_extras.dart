import '../../../../../price_discount/data/models/price_discount_model.dart';
import '../../../models/customer_daily_reports_res_model.dart';
import '../../product_lookup.dart';

/// مجاميع المرتجعات والطلبات والخصومات لعميل واحد.
class ReportListExtras {
  const ReportListExtras._();

  static List<ProductReturnModel> returns(
    List<Map<String, dynamic>> rows,
    int customerId,
    String date,
    Map<int, ProductModel> products,
  ) {
    final weights = <int, double>{};
    for (final row in rows) {
      if ((row['customer_id'] as num?)?.toInt() != customerId ||
          row['date'] != date) {
        continue;
      }
      final id = (row['product_id'] as num).toInt();
      weights[id] = (weights[id] ?? 0) + (row['weight'] as num).toDouble();
    }
    return weights.entries
        .map(
          (e) => ProductReturnModel(
            product: products[e.key],
            totalWeight: double.parse(e.value.toStringAsFixed(2)),
          ),
        )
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

  static List<PriceDiscountModel> discounts(
    List<Map<String, dynamic>> rows,
    int customerId,
    Map<int, ProductModel> products,
  ) {
    return rows
        .where((row) => (row['customer_id'] as num?)?.toInt() == customerId)
        .map(
          (row) => PriceDiscountModel.fromJson(
            ProductLookup.withProduct(row, products),
          ),
        )
        .toList();
  }
}
