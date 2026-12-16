import 'package:abujena_dawajen/core/firestore/firestore_id_allocator.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('allocates sequential ids per collection', () async {
    final db = FakeFirebaseFirestore();
    final allocator = FirestoreIdAllocator(db);
    expect(await allocator.nextId('customers'), 1);
    expect(await allocator.nextId('customers'), 2);
    expect(await allocator.nextId('customers'), 3);
    expect(await allocator.nextId('products'), 1); // separate counter
    expect(await allocator.nextId('customers'), 4);
  });

  test('resumes from existing value', () async {
    final db = FakeFirebaseFirestore();
    await db.collection('counters').doc('customers').set({'value': 5});
    expect(await FirestoreIdAllocator(db).nextId('customers'), 6);
  });
}
