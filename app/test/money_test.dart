import 'package:director/core/util/money.dart';
import 'package:director/core/util/phone_mask.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Money', () {
    test('formats whole shillings with grouping', () {
      expect(Money.plain(12840000), '128,400');
      expect(Money.plain(0), '0');
      expect(Money.plain(150000), '1,500');
    });
    test('shows cents only when present', () {
      expect(Money.plain(12345), '123.45');
      expect(Money.plain(12305), '123.05');
    });
    test('handles negatives', () {
      expect(Money.plain(-150000), '-1,500');
      expect(Money.kes(-150000), '-KES 1,500');
    });
    test('kes prefix', () {
      expect(Money.kes(4125000), 'KES 41,250');
    });
  });

  group('maskPhone', () {
    test('masks the middle', () {
      expect(maskPhone('0712345904'), '0712 *** 904');
      expect(maskPhone('+254 712 345 904'), '2547 *** 904');
    });
    test('short input is fully hidden', () {
      expect(maskPhone('123'), '***');
    });
  });
}
