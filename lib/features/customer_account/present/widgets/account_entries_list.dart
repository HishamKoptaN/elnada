import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/customer_account_entity.dart';

/// قائمة قيود الحساب مرتبة من الأحدث إلى الأقدم.
class AccountEntriesList extends StatelessWidget {
  const AccountEntriesList({super.key, required this.entries});

  final List<AccountEntryEntity> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Center(
        child: Text('لا توجد عمليات', style: TextStyle(fontSize: 14.sp)),
      );
    }
    return ListView.separated(
      itemCount: entries.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final entry = entries[index];
        final date = DateFormat('d/M/y').format(entry.date);
        final isSale = entry.type == 'sale';
        return ListTile(
          title: Text(
            '${entry.description ?? (isSale ? 'مبيعات' : 'تحصيل')} - $date',
            style: TextStyle(fontSize: 14.sp),
          ),
          trailing: Text(
            '${isSale ? '+' : '-'}${entry.amount.abs()}'
            '  |  ${entry.balanceAfter}',
            style: TextStyle(
              fontSize: 14.sp,
              color: isSale
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.error,
            ),
          ),
        );
      },
    );
  }
}
