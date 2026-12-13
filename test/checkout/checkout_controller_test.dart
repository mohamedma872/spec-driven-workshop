import 'package:demo_shop/src/cart/cart.dart';
import 'package:demo_shop/src/shared/money.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CHK-101 a line total is the unit price times the quantity', () {
    final line = demoCart.items.firstWhere((item) => item.id == 'case');
    expect(line.lineTotal, const Money.sar(79));
  });
}
