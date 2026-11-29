/// معرّف التقرير اليومي: مركّب من رقم العميل والتاريخ.
///
/// يسمح بالحصول على `(رقم العميل، التاريخ)` من معرّف `[int]` واحد
/// دون تخزين مستندات تقرير منفصلة، لأن الحساب يتم من الطرف العميل.
class ReportId {
  const ReportId._();

  static const int _dateFactor = 100000000;

  /// يرمّز رقم العميل والتاريخ `yyyy-MM-dd` في معرّف واحد.
  static int encode(int customerId, String date) {
    final digits = int.parse(date.replaceAll('-', ''));
    return customerId * _dateFactor + digits;
  }

  /// يفكّ المعرّف إلى رقم العميل والتاريخ.
  static ({int customerId, String date}) decode(int id) {
    final customerId = id ~/ _dateFactor;
    final digits = (id % _dateFactor).toString().padLeft(8, '0');
    final date = '${digits.substring(0, 4)}-'
        '${digits.substring(4, 6)}-'
        '${digits.substring(6, 8)}';
    return (customerId: customerId, date: date);
  }
}
