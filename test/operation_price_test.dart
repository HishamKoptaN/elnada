import 'package:abujena_dawajen/features/customers/data/datasources/operation_price.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeFirebaseFirestore db;

  setUp(() {
    db = FakeFirebaseFirestore();
  });

  Future<void> addPrice({
    required int productId,
    required String date,
    double price = 10,
    double segmentPrice = 0,
  }) async {
    await db.collection('product_daily_prices').add({
      'product_id': productId,
      'date': date,
      'price': price,
      'segment_price': segmentPrice,
    });
  }

  test('forDay returns today price', () async {
    await addPrice(productId: 1, date: '2026-12-01', price: 10);
    expect(await OperationPrice.forDay(db, 1, '2026-12-01'), 10);
  });

  test('forDay falls back to latest available price', () async {
    await addPrice(productId: 1, date: '2026-11-01', price: 5);
    await addPrice(productId: 1, date: '2026-11-15', price: 7);
    expect(await OperationPrice.forDay(db, 1, '2026-12-01'), 7);
  });

  test('forDay returns 0 when no prices', () async {
    expect(await OperationPrice.forDay(db, 1, '2026-12-01'), 0);
  });

  test('segmentForDay returns segment_price when > 0', () async {
    await addPrice(productId: 1, date: '2026-12-01', price: 10, segmentPrice: 8);
    expect(await OperationPrice.segmentForDay(db, 1, '2026-12-01'), 8);
  });

  test('segmentForDay falls back to wholesale when segment 0', () async {
    await addPrice(productId: 1, date: '2026-12-01', price: 10, segmentPrice: 0);
    expect(await OperationPrice.segmentForDay(db, 1, '2026-12-01'), 10);
  });

  test('forCustomer picks segment price for segment customer', () async {
    await db.collection('customers').doc('7').set({'category': 'segment'});
    await addPrice(productId: 1, date: '2026-12-01', price: 10, segmentPrice: 8);
    expect(await OperationPrice.forCustomer(db, 7, 1, '2026-12-01'), 8);
  });

  test('forCustomer picks wholesale for default customer', () async {
    await db.collection('customers').doc('7').set({'name': 'x'});
    await addPrice(productId: 1, date: '2026-12-01', price: 10, segmentPrice: 8);
    expect(await OperationPrice.forCustomer(db, 7, 1, '2026-12-01'), 10);
  });
}
