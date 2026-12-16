import 'package:flutter/services.dart';
import 'package:printing/printing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/di/dependency_injection.dart';
import '../../../../../core/widgets/custom_circular_progress.dart';
import '../../../../customer_account/present/bloc/customer_account_bloc.dart';
import '../../../../customer_account/present/widgets/account_entries_list.dart';
import '../../../../customer_account/domain/services/customer_account_csv_exporter.dart';
import '../../../../customer_account/domain/services/customer_account_pdf_exporter.dart';
import '../../../../customer_account/present/widgets/account_summary_card.dart';

class CustomerStatementPage extends StatefulWidget {
  const CustomerStatementPage({
    super.key,
    required this.customerId,
    required this.customerName,
  });

  final int customerId;
  final String customerName;
  static const String routeName = 'customer-statement';

  @override
  State<CustomerStatementPage> createState() => _CustomerStatementPageState();
}

class _CustomerStatementPageState extends State<CustomerStatementPage> {
  @override
  void initState() {
    super.initState();
    getIt<CustomerAccountBloc>().add(
      CustomerAccountEvent.getStatement(customerId: widget.customerId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('كشف حساب ${widget.customerName}'),
        actions: [
          BlocBuilder<CustomerAccountBloc, CustomerAccountState>(
            builder: (context, state) {
              final account = state.maybeWhen(
                loaded: (account) => account,
                orElse: () => null,
              );
              return IconButton(
                icon: const Icon(Icons.copy),
                tooltip: 'نسخ CSV',
                onPressed: account == null
                    ? null
                    : () async {
                        final csv = CustomerAccountCsvExporter.export(account);
                        await Clipboard.setData(ClipboardData(text: csv));
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم نسخ CSV')),
                          );
                        }
                      },
              );
            },
          ),
          BlocBuilder<CustomerAccountBloc, CustomerAccountState>(
            builder: (context, state) {
              final account = state.maybeWhen(
                loaded: (account) => account,
                orElse: () => null,
              );
              return IconButton(
                icon: const Icon(Icons.picture_as_pdf),
                tooltip: 'مشاركة PDF',
                onPressed: account == null
                    ? null
                    : () async {
                        final bytes = await CustomerAccountPdfExporter.export(
                          account,
                          title: 'كشف حساب ${widget.customerName}',
                        );
                        await Printing.sharePdf(
                          bytes: bytes,
                          filename: 'customer_account.pdf',
                        );
                      },
              );
            },
          ),
        ],
      ),
      body: BlocBuilder<CustomerAccountBloc, CustomerAccountState>(
        builder: (context, state) {
          return state.maybeMap(
            loaded: (loaded) => Column(
              children: [
                AccountSummaryCard(account: loaded.account),
                Expanded(
                  child: AccountEntriesList(entries: loaded.account.entries),
                ),
              ],
            ),
            loading: (_) => const CustomCircularProgress(),
            failure: (failure) => Center(
              child: Text(
                failure.apiErrorModel.message ?? 'حدث خطأ في تحميل الحساب',
                style: TextStyle(fontSize: 14.sp),
              ),
            ),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
