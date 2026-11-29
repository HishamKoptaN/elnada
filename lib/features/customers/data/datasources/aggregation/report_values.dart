/// دوال حساب المجاميع المشتركة بين بنّاءي القائمة والتفاصيل.
class ReportValues {
  const ReportValues._();

  /// إجمالي المبيعات لعميل حتى تاريخ `date` شاملًا.
  static int salesUpTo(
    List<Map<String, dynamic>> transactions,
    int customerId,
    String date, {
    bool inclusive = true,
  }) {
    return _sum(transactions, customerId, date, 'total_amount', inclusive);
  }

  /// إجمالي التحصيلات لعميل حتى تاريخ `date` شاملًا.
  static int collectionsUpTo(
    List<Map<String, dynamic>> collections,
    int customerId,
    String date, {
    bool inclusive = true,
  }) {
    return _sum(collections, customerId, date, 'amount', inclusive);
  }

  static int _sum(
    List<Map<String, dynamic>> rows,
    int customerId,
    String date,
    String field,
    bool inclusive,
  ) {
    return rows
        .where(
          (row) =>
              (row['customer_id'] as num?)?.toInt() == customerId &&
              _before(row['date'] as String?, date, inclusive),
        )
        .fold<int>(0, (sum, row) => sum + ((row[field] as num?)?.toInt() ?? 0));
  }

  static bool _before(String? rowDate, String date, bool inclusive) {
    if (rowDate == null) return false;
    return inclusive
        ? rowDate.compareTo(date) <= 0
        : rowDate.compareTo(date) < 0;
  }
}
