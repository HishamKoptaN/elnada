import 'package:abujena_dawajen/features/customers/data/models/customer_daily_reports_res_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CustomerDailyReportsResModel', () {
    test('fromJson parses top-level fields', () {
      final m = CustomerDailyReportsResModel.fromJson(const {
        'can_insert_previus_day_data': true,
        'customer_daily_reports': const [],
        'product_daily_prices': const [],
      });
      expect(m.canInsertPreviusDayData, true);
      expect(m.customerDailyReports, isEmpty);
      expect(m.productDailyPrices, isEmpty);
    });

    test('fromJson tolerates empty map', () {
      final m = CustomerDailyReportsResModel.fromJson(const {});
      expect(m.canInsertPreviusDayData, isNull);
      expect(m.customerDailyReports, isNull);
    });
  });

  group('CustomerDailyReportModel', () {
    test('fromJson parses balances and nested customer', () {
      final m = CustomerDailyReportModel.fromJson(const {
        'id': 123,
        'yesterday_closed_balance': 10,
        'total_collections': 5,
        'closing_balance': 15,
        'customer': {'id': 7, 'name': 'أحمد', 'category': 'segment'},
      });
      expect(m.id, 123);
      expect(m.yesterdayClosedBalance, 10);
      expect(m.totalCollections, 5);
      expect(m.closingBalance, 15);
      expect(m.customer?.name, 'أحمد');
      expect(m.customer?.category, 'segment');
    });
  });

  group('ProductPriceModel', () {
    test('fromJson parses nested product price', () {
      final m = ProductPriceModel.fromJson(const {
        'product': {'id': 1, 'name': 'منتج'},
        'productDailyprice': {'price': 10, 'segment_price': 9},
      });
      expect(m.product?.id, 1);
      expect(m.productDailyprice?.price, 10);
      expect(m.productDailyprice?.segmentPrice, 9);
    });
  });
}
