import '../entities/customer_account_entity.dart';

/// يصدّر كشف حساب العميل إلى نص CSV.
class CustomerAccountCsvExporter {
  const CustomerAccountCsvExporter._();

  /// ينتج ملف CSV بالملخص ثم القيود، مع علامات اقتباس لأي فاصلة.
  static String export(CustomerAccountEntity account) {
    final b = StringBuffer();
    b.writeln('# كشف حساب العميل');
    b.writeln('customerId,${_escape(account.customerId.toString())}');
    b.writeln('netBalance,${account.netBalance}');
    b.writeln('totalSales,${account.totalSales}');
    b.writeln('totalPayments,${account.totalPayments}');
    b.writeln('');
    b.writeln('id,type,date,amount,balanceAfter,description');
    for (final e in account.entries) {
      b.writeln([
        e.id.toString(),
        _escape(e.type),
        e.date.toIso8601String(),
        e.amount.toString(),
        e.balanceAfter.toString(),
        _escape(e.description ?? ''),
      ].join(','));
    }
    return b.toString();
  }

  static String _escape(String value) {
    final v = value.replaceAll('"', '""');
    return (v.contains(',') || v.contains('"') || v.contains('\n'))
        ? '"$v"'
        : v;
  }
}
