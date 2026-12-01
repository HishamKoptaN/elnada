import 'package:abujena_dawajen/features/customers/domain/entities/customer_category.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CustomerCategory', () {
    test('normalize returns wholesale for null/unknown values', () {
      expect(CustomerCategory.normalize(null), CustomerCategory.wholesale);
      expect(CustomerCategory.normalize(''), CustomerCategory.wholesale);
      expect(CustomerCategory.normalize('unknown'), CustomerCategory.wholesale);
      expect(CustomerCategory.normalize('wholesale'),
          CustomerCategory.wholesale);
    });

    test('normalize returns segment only for segment', () {
      expect(CustomerCategory.normalize('segment'), CustomerCategory.segment);
    });

    test('isSegment checks exact segment value', () {
      expect(CustomerCategory.isSegment('segment'), isTrue);
      expect(CustomerCategory.isSegment('wholesale'), isFalse);
      expect(CustomerCategory.isSegment(null), isFalse);
    });

    test('label returns arabic labels', () {
      expect(CustomerCategory.label('segment'), 'قطاعي');
      expect(CustomerCategory.label('wholesale'), 'جملة');
      expect(CustomerCategory.label(null), 'جملة');
    });

    test('values contains wholesale and segment', () {
      expect(CustomerCategory.values,
          containsAll([CustomerCategory.wholesale, CustomerCategory.segment]));
    });
  });
}
