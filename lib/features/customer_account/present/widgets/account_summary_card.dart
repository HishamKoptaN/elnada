import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/customer_account_entity.dart';

/// ملخص مجاميع حساب العميل وصافيه النهائي.
class AccountSummaryCard extends StatelessWidget {
  const AccountSummaryCard({super.key, required this.account});

  final CustomerAccountEntity account;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.all(16.w),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            _row('إجمالي المشتريات', account.totalSales, colors.onSurface),
            _row('إجمالي المدفوعات', account.totalPayments, colors.onSurface),
            const Divider(),
            _row('صافي الحساب', account.netBalance, colors.primary),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, int value, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14.sp)),
          Text(
            value.toString(),
            style: TextStyle(fontSize: 16.sp, color: color),
          ),
        ],
      ),
    );
  }
}
