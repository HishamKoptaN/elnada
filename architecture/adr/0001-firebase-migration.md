# ADR 001: التحويل من REST API (Laravel/MySQL) إلى Cloud Firestore

## القرار
استبدال طبقة `data/datasources` بالكامل بحيث تعتمد على **Cloud Firestore**
بدلًا من Retrofit/Dio الموجّهة إلى واجهة Laravel API، مع إبقاء باقي
الطبقات (`domain`، `present`) دون تغيير.

- الخدمة: **Cloud Firestore** (لا Realtime Database).
- **بلا Firebase Auth** — يعمل التطبيق مباشرة كما هو حاليًا.
- **التقارير والأرصدة تُحسب من الطرف العميل** من العمليات الخام.
- المنصات المستهدفة: **Android + Windows** (الاثنتان مدعومتان رسميًا).

## البدائل المرفوضة
- **Realtime Database:** أضعف في الاستعلامات المركّبة والمراتب.
- **إبقاء الـ API و Firestore معًا:** مصدران للحقيقة يسببان تعارضًا وازدواجية.
- **حساب الأرصدة عبر Cloud Functions:** يضيف تكلفة وتعقيدًا ولا لزوم له
  لأن حجم بيانات المنشأة صغير.
- **معرفات نصية (doc IDs) بدل الأرقام:** الـ entities والواجهات كلها
  تعتمد `int id`، وتبديدها يلغي طبقات كاملة بلا فائدة.
- **مستندات `daily_reports` مسبقة الكتابة:** تتطلب منطق كتابة متزامن مع
  كل عملية؛ البديل هو الحساب عند الطلب.

## الأثر
- **يُضاف:** `firebase_core`، `cloud_firestore`، `lib/core/firestore/`
  (أسماء المجموعات، فك الترميز، تخصيص المعرّفات الرقمية)، ودعم
  `FirebaseException` في `ApiErrorHandler`.
- **يُستبدل لاحقًا:** الثماني `*_api.dart` بـ `*_firestore.dart`.
- **يُحذف لاحقًا:** `dio`، `retrofit`، `pretty_dio_logger`،
  `DioModule`، `ApiModule`، ونقاط `ApiConstants`.
- **دون تغيير:** `Bloc`، `UseCase`، `Repo` الواجهات، `Entity`،
  `Model` (تعمل `fromJson` كما هي)، `Mapper`، والشاشات.

## مخطط البيانات المتفق عليه
- المجموعات: `customers`، `products`، `product_daily_prices`،
  `transactions`، `collections`، `orders`، `price_discounts`،
  `returns`، `settings`، `counters`.
- المعرّفات الرقمية تُخصَّص من مستند `counters/{collection}`
  داخل Firestore transaction.
- التواريخ تُخزَّن نصًا ISO-8601، مع فك أي `Timestamp` عند القراءة.
- `created_at`/`updated_at` يُكتبان بـ `FieldValue.serverTimestamp()`.

## الالتزام
لا يُدمج هذا الفرع في `dev` إلا بعد اجتياز `flutter analyze` والاختبارات.
