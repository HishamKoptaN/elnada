import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/firestore/firestore_collections.dart';
import '../../../../core/firestore/firestore_decoder.dart';
import '../models/customer_account_model.dart';
import 'account_entry_builder.dart';

/// يقرأ سجل حساب العميل من المعاملات والتحصيلات في Firestore.
@singleton
class CustomerAccountFirestoreDataSource {
  CustomerAccountFirestoreDataSource(this._db);

  final FirebaseFirestore _db;

  Future<CustomerAccountModel> getStatement(int customerId) async {
    final sales = await _rows(FirestoreCollections.transactions, customerId);
    final payments =
        await _rows(FirestoreCollections.collections, customerId);
    final entries = AccountEntryBuilder.build(sales, payments);
    final totalSales = entries.fold<int>(
      0,
      (total, entry) => entry.type == 'sale' ? total + entry.amount : total,
    );
    final totalPayments = -entries.fold<int>(
      0,
      (total, entry) => entry.type == 'payment' ? total + entry.amount : total,
    );
    return CustomerAccountModel(
      customerId: customerId,
      entries: entries,
      netBalance: totalSales - totalPayments,
      totalSales: totalSales,
      totalPayments: totalPayments,
    );
  }

  Future<List<Map<String, dynamic>>> _rows(
    String collection,
    int customerId,
  ) async {
    final snap = await _db
        .collection(collection)
        .where('customer_id', isEqualTo: customerId)
        .get();
    return snap.docs.map(FirestoreDecoder.document).toList();
  }
}
