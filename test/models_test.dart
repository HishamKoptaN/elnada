import 'package:abujena_dawajen/features/customers/data/models/create_customer_req_model.dart';
import 'package:abujena_dawajen/features/customers/data/models/customer_daily_reports_res_model.dart';
import 'package:abujena_dawajen/features/customer_account/data/models/customer_account_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CustomerModel', () {
    test('fromJson parses fields incl. category', () {
      final m = CustomerModel.fromJson(const {
        'id': 1,
        'number': 9,
        'name': 'أحمد',
        'phone': '050',
        'category': 'segment',
        'created_at': '2026-01-01',
        'updated_at': '2026-01-02',
      });
      expect(m.id, 1);
      expect(m.number, 9);
      expect(m.name, 'أحمد');
      expect(m.phone, '050');
      expect(m.category, 'segment');
      expect(m.createdAt, '2026-01-01');
      expect(m.updatedAt, '2026-01-02');
    });

    test('fromJson tolerates missing/nullable fields', () {
      final m = CustomerModel.fromJson(const {});
      expect(m.id, isNull);
      expect(m.name, isNull);
      expect(m.category, isNull);
    });
  });

  group('ProductDailyPriceModel', () {
    test('fromJson parses price + segment_price', () {
      final m = ProductDailyPriceModel.fromJson(const {
        'id': 3,
        'price': 10.5,
        'segment_price': 9,
        'product_id': 2,
      });
      expect(m.id, 3);
      expect(m.price, 10.5);
      expect(m.segmentPrice, 9.0);
      expect(m.productId, 2);
    });
  });

  group('CreateCustomerModel', () {
    test('fromJson parses fields', () {
      final m = CreateCustomerModel.fromJson(const {'name': 'x', 'number': 5, 'category': 'segment'});
      expect(m.name, 'x');
      expect(m.number, 5);
      expect(m.category, 'segment');
    });
  });

  group('CustomerAccountModel', () {
    test('constructs with totals', () {
      const m = CustomerAccountModel(customerId: 1, entries: [], netBalance: 5, totalSales: 10, totalPayments: 5);
      expect(m.netBalance, 5);
      expect(m.totalSales, 10);
      expect(m.totalPayments, 5);
    });
  });
}
