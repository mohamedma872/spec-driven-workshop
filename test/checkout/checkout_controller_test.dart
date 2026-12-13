import 'package:demo_shop/src/cart/cart.dart';
import 'package:demo_shop/src/checkout/checkout_controller.dart';
import 'package:demo_shop/src/coupons/coupon_api.dart';
import 'package:demo_shop/src/shared/money.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  late RecordingAnalytics analytics;

  CheckoutController checkoutFor(Cart cart) =>
      CheckoutController(cart: cart, analytics: analytics, couponApi: const FakeCouponApi());

  setUp(() => analytics = RecordingAnalytics());

  test('CHK-101 a line total is the unit price times the quantity', () {
    final line = demoCart.items.firstWhere((item) => item.id == 'case');
    expect(line.lineTotal, const Money.sar(79));
  });

  test('CHK-102 the total is the subtotal plus delivery', () {
    final checkout = checkoutFor(cartOf(const Money.sar(25)));
    expect(checkout.subtotal, const Money.sar(25));
    expect(checkout.delivery, const Money.sar(15));
    expect(checkout.total, const Money.sar(40));
  });

  test('CHK-102 the VAT is total x 15 / 115, rounded to the halala', () {
    expect(checkoutFor(demoCart).vatIncluded, const Money.sar(33));
    expect(checkoutFor(cartOf(const Money.sar(25))).vatIncluded, const Money.sar(5, 22));
  });

  test('CHK-102 amounts have a thousands separator and two decimals', () {
    expect(const Money(123450).format(), '1,234.50');
    expect(const Money(5).format(), '0.05');
    expect(const Money.sar(1000000).format(), '1,000,000.00');
    expect(const Money(-2500).format(), '-25.00');
  });

  test('CHK-103 delivery is SAR 15.00 below SAR 200.00', () {
    expect(checkoutFor(cartOf(const Money(19999))).delivery, const Money.sar(15));
  });

  test('CHK-103 delivery is free from SAR 200.00', () {
    expect(checkoutFor(cartOf(const Money.sar(200))).delivery, Money.zero);
    expect(checkoutFor(demoCart).delivery, Money.zero);
  });

  test('CHK-104 placing the order sends order_placed once, with total and item_count', () {
    final checkout = checkoutFor(demoCart)
      ..placeOrder()
      ..placeOrder();
    expect(checkout.orderPlaced, isTrue);
    expect(analytics.names, ['order_placed']);
    expect(analytics.events.single.fields, {'total': 253.0, 'item_count': 4});
  });
}
