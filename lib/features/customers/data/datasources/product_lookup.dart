import '../models/customer_daily_reports_res_model.dart';

/// يوفّر كائنات المنتجات المتداخلة المطلوبة من نماذج الاستجابة.
class ProductLookup {
  const ProductLookup._();

  /// خريطة المنتجات حسب المعرّف.
  static Map<int, ProductModel> map(
    List<Map<String, dynamic>> products,
  ) {
    return {
      for (final product in products)
        (product['id'] as num).toInt(): ProductModel.fromJson(product),
    };
  }

  /// يضيف كائن المنتج إلى تفصيل العملية قبل تحويله إلى Model.
  static Map<String, dynamic> withProduct(
    Map<String, dynamic> detail,
    Map<int, ProductModel> products,
  ) {
    final copy = Map<String, dynamic>.from(detail);
    final id = (detail['product_id'] as num?)?.toInt() ?? 0;
    copy['product'] = products[id]?.toJson();
    return copy;
  }
}
