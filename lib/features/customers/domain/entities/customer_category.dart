/// تصنيفات العملاء وقيمها الافتراضية.
class CustomerCategory {
  const CustomerCategory._();

  static const String wholesale = 'wholesale';
  static const String segment = 'segment';

  static const List<String> values = [wholesale, segment];

  /// المستندات القديمة بلا تصنيف تُعامل كعملاء جملة.
  static String normalize(String? value) =>
      value == segment ? segment : wholesale;

  static bool isSegment(String? value) => value == segment;

  static String label(String? value) =>
      isSegment(value) ? 'قطاعي' : 'جملة';
}
