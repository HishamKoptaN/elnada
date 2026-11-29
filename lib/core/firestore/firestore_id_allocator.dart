import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import 'firestore_collections.dart';

/// يخصّص معرّفات رقمية متتابعة من مستند `counters`.
///
/// يلزم لأن الـ entities في التطبيق تعتمد `int id` بدل
/// المعرّفات النصية التي يولّدها Firestore تلقائياً.
@lazySingleton
class FirestoreIdAllocator {
  FirestoreIdAllocator(this._firestore);

  final FirebaseFirestore _firestore;

  /// يعيد المعرّف التالي للمجموعة ويحفظه في عملية ذرّية.
  Future<int> nextId(String collection) async {
    final ref = _firestore
        .collection(FirestoreCollections.counters)
        .doc(collection);
    return _firestore.runTransaction((tx) async {
      final snap = await tx.get(ref);
      final current = (snap.data()?['value'] as num?)?.toInt() ?? 0;
      final value = current + 1;
      tx.set(ref, {'value': value});
      return value;
    });
  }
}
