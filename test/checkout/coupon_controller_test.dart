import 'package:demo_shop/src/cart/cart.dart';
import 'package:demo_shop/src/checkout/checkout_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  late RecordingAnalytics analytics;

  CheckoutController checkout({Cart cart = demoCart}) =>
      CheckoutController(cart: cart, analytics: analytics);

  setUp(() => analytics = RecordingAnalytics());

  test('CPN-101 Apply is disabled while the code is empty or only spaces', () {
    final c = checkout();
    expect(c.canApplyCoupon, isFalse);
    c.onCouponChanged('   ');
    expect(c.canApplyCoupon, isFalse);
    c.onCouponChanged('SAVE10');
    expect(c.canApplyCoupon, isTrue);
  });
}
