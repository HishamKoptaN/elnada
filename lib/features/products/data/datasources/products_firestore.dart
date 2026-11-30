import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/firestore/firestore_collections.dart';
import '../../../../../core/firestore/firestore_id_allocator.dart';
import '../../../customers/data/datasources/operation_values.dart';
import '../../../customers/data/models/customer_daily_reports_res_model.dart';
import '../models/update_product_price_model.dart';

/// مصدر تحديث أسعار المنتجات في Firestore.
@singleton
class ProductsFirestoreDataSource {
  ProductsFirestoreDataSource(this._db, this._ids);

  final FirebaseFirestore _db;
  final FirestoreIdAllocator _ids;

  Future<ProductDailyPriceModel> updateProductPrice({
    required UpdateProductPriceReqModel updateProductPriceReq,
  }) async {
    final date = OperationValues.day(updateProductPriceReq.date);
    final id = await _ids.nextId(FirestoreCollections.productDailyPrices);
    final now = DateTime.now().toIso8601String();
    final ref = _db
        .collection(FirestoreCollections.productDailyPrices)
        .doc(id.toString());
    await ref.set({
      'id': id,
      'product_id': updateProductPriceReq.productId,
      'price': updateProductPriceReq.price,
      'segment_price': updateProductPriceReq.segmentPrice,
      'date': date,
      'created_at': now,
      'updated_at': now,
    });
    return ProductDailyPriceModel(
      id: id,
      productId: updateProductPriceReq.productId,
      price: updateProductPriceReq.price,
      segmentPrice: updateProductPriceReq.segmentPrice,
      createdAt: now,
      updatedAt: now,
    );
  }
}
