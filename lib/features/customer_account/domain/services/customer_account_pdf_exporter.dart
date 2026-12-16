import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../entities/customer_account_entity.dart';

/// يصدّر كشف حساب العميل إلى ملف PDF.
class CustomerAccountPdfExporter {
  const CustomerAccountPdfExporter._();

  /// ينتج ملف PDF يحتوي الملخص والقيود.
  static Future<Uint8List> export(
    CustomerAccountEntity account, {
    String title = 'Customer Account Statement',
  }) async {
    // خط عربي (Cairo) لدعم اللغة العربية داخل PDF.
    pw.Font? arabicFont;
    try {
      final fontData = await rootBundle.load(
        'assets/fonts/Cairo-VariableFont_slnt,wght.ttf',
      );
      arabicFont = pw.Font.ttf(fontData);
    } catch (_) {
      arabicFont = null; // الرجوع للخط الافتراضي إن تعذّر التحميل
    }
    final pdfDoc = pw.Document(
      theme: arabicFont == null
          ? null
          : pw.ThemeData.withFont(base: arabicFont),
    );
    final entries = account.entries
        .map(
          (e) => [
            e.id.toString(),
            e.type,
            e.date.toIso8601String().substring(0, 10),
            e.amount.toString(),
            e.balanceAfter.toString(),
            e.description ?? '',
          ],
        )
        .toList();
    pdfDoc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (context) => [
          pw.Header(level: 0, child: pw.Text(title)),
          pw.Text('Customer ID: ${account.customerId}'),
          pw.Text('Net Balance: ${account.netBalance}'),
          pw.Text('Total Sales: ${account.totalSales}'),
          pw.Text('Total Payments: ${account.totalPayments}'),
          pw.SizedBox(height: 16),
          pw.TableHelper.fromTextArray(
            headers: const ['ID', 'Type', 'Date', 'Amount', 'Balance', 'Desc'],
            data: entries,
          ),
        ],
      ),
    );
    return pdfDoc.save();
  }
}
