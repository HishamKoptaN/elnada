/// أسماء مجموعات Firestore في المشروع.
///
/// حُفظت مطابقة لأسماء جداول قاعدة بيانات SQL القديمة حتى
/// يبقى ترحيل البيانات متسقاً مع المخطط الحالي.
class FirestoreCollections {
  const FirestoreCollections._();

  static const String customers = 'customers';
  static const String products = 'products';
  static const String productDailyPrices = 'product_daily_prices';
  static const String transactions = 'transactions';
  static const String collections = 'collections';
  static const String orders = 'orders';
  static const String priceDiscounts = 'price_discounts';
  static const String returns = 'returns';
  static const String settings = 'settings';
  static const String counters = 'counters';
}
