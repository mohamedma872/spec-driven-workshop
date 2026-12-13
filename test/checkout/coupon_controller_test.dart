import 'dart:async';

import 'package:demo_shop/src/cart/cart.dart';
import 'package:demo_shop/src/checkout/checkout_controller.dart';
import 'package:demo_shop/src/coupons/coupon_api.dart';
import 'package:demo_shop/src/shared/money.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

const _welcome25 = CouponAccepted(code: 'WELCOME25', discount: Money.sar(25));

void main() {
  late RecordingAnalytics analytics;
  late StubCouponApi api;

  CheckoutController checkout({Cart cart = demoCart, Duration timeout = const Duration(seconds: 10)}) =>
      CheckoutController(cart: cart, analytics: analytics, couponApi: api, couponTimeout: timeout);

  /// Types [code] and taps Apply.
  Future<CheckoutController> applied(String code, {Cart cart = demoCart}) async {
    final c = checkout(cart: cart)..onCouponChanged(code);
    await c.applyCoupon();
    return c;
  }

  setUp(() {
    analytics = RecordingAnalytics();
    api = StubCouponApi((code, subtotal) async => _welcome25);
  });

  test('CPN-101 Apply is disabled while the code is empty or only spaces', () {
    final c = checkout();
    expect(c.canApplyCoupon, isFalse);
    c.onCouponChanged('   ');
    expect(c.canApplyCoupon, isFalse);
    c.onCouponChanged('SAVE10');
    expect(c.canApplyCoupon, isTrue);
  });

  test('CPN-102 sends the code without spaces at either end', () async {
    await applied('  welcome25 ');
    expect(api.calls, ['welcome25']);
  });

  test('CPN-102 a valid code gives the discount, the new total and the new VAT', () async {
    final c = await applied('WELCOME25');
    expect(c.discount, const Money.sar(25));
    expect(c.total, const Money.sar(228));
    expect(c.vatIncluded, const Money.sar(29, 74));
  });

  test('CPN-102 delivery is still decided by the subtotal before the discount', () async {
    final c = await applied('WELCOME25', cart: cartOf(const Money.sar(210)));
    expect(c.delivery, Money.zero);
    expect(c.total, const Money.sar(185));
  });

  test('CPN-102 while waiting for the answer, Apply is disabled', () async {
    final answer = Completer<CouponResult>();
    api.answer = (code, subtotal) => answer.future;
    final c = checkout()..onCouponChanged('WELCOME25');

    final applying = c.applyCoupon();
    expect(c.applyingCoupon, isTrue);
    expect(c.canApplyCoupon, isFalse);

    answer.complete(_welcome25);
    await applying;
    expect(c.applyingCoupon, isFalse);
  });

  test('CPN-103 while a coupon is applied, no other coupon can be applied', () async {
    final c = await applied('WELCOME25');
    expect(c.appliedCouponCode, 'WELCOME25');
    c.onCouponChanged('SAVE10');
    expect(c.canApplyCoupon, isFalse);
    await c.applyCoupon();
    expect(api.calls, ['WELCOME25']);
  });

  test('CPN-107 Remove gives back the total without the discount', () async {
    final c = await applied('WELCOME25')
      ..removeCoupon();
    expect(c.appliedCouponCode, isNull);
    expect(c.discount, Money.zero);
    expect(c.total, const Money.sar(253));
    expect(c.couponInput, isEmpty);
  });

  test('CPN-104 an expired code shows the expired message and keeps the total', () async {
    api.answer = (code, subtotal) async => const CouponRejected(CouponRejectReason.expired);
    final c = await applied('EXPIRED15');
    expect(c.couponError, CouponError.expired);
    expect(c.appliedCouponCode, isNull);
    expect(c.total, const Money.sar(253));
    expect(c.couponInput, 'EXPIRED15');
  });

  test('CPN-105 an unknown or already used code shows the invalid message and keeps the total', () async {
    for (final reason in [CouponRejectReason.unknown, CouponRejectReason.alreadyUsed]) {
      api.answer = (code, subtotal) async => CouponRejected(reason);
      final c = await applied('NOPE');
      expect(c.couponError, CouponError.invalid, reason: '$reason');
      expect(c.total, const Money.sar(253));
    }
  });

  test('CPN-110 changing the code clears the message', () async {
    api.answer = (code, subtotal) async => const CouponRejected(CouponRejectReason.unknown);
    final c = await applied('NOPE');
    expect(c.couponError, isNotNull);
    c.onCouponChanged('NOPE2');
    expect(c.couponError, isNull);
  });

  test('CPN-106 a network failure shows the failure message and keeps the typed code', () async {
    api.answer = (code, subtotal) async => throw const CouponNetworkException();
    final c = await applied('WELCOME25');
    expect(c.couponError, CouponError.network);
    expect(c.couponInput, 'WELCOME25');
    expect(c.total, const Money.sar(253));
    expect(c.canApplyCoupon, isTrue);
  });

  test('CPN-106 no answer in time counts as a failure, and a late answer is ignored', () async {
    final slow = Completer<CouponResult>();
    api.answer = (code, subtotal) => slow.future;
    final c = checkout(timeout: const Duration(milliseconds: 10))..onCouponChanged('WELCOME25');
    await c.applyCoupon();
    expect(c.couponError, CouponError.network);

    slow.complete(_welcome25);
    await Future<void>.delayed(Duration.zero);
    expect(c.appliedCouponCode, isNull);
    expect(c.total, const Money.sar(253));
  });

  test('CPN-106 the app waits 10 seconds by default', () {
    expect(checkout().couponTimeout, const Duration(seconds: 10));
  });

  test('CPN-109 an applied coupon sends coupon_applied with discount_amount', () async {
    await applied('WELCOME25');
    expect(analytics.names, ['coupon_applied']);
    expect(analytics.events.single.fields, {'discount_amount': 25.0});
  });

  test('CPN-109 a rejected coupon sends coupon_rejected with its reason', () async {
    final answers = <String, Future<CouponResult> Function()>{
      'expired': () async => const CouponRejected(CouponRejectReason.expired),
      'invalid': () async => const CouponRejected(CouponRejectReason.alreadyUsed),
      'network': () async => throw const CouponNetworkException(),
    };
    for (final MapEntry(key: reason, value: answer) in answers.entries) {
      analytics.events.clear();
      api.answer = (code, subtotal) => answer();
      await applied('CODE1');
      expect(analytics.events.single.name, 'coupon_rejected');
      expect(analytics.events.single.fields, {'reason': reason});
    }
  });

  test('CPN-109 the coupon code is never sent', () async {
    api.answer = (code, subtotal) async => const CouponAccepted(code: 'SECRET42', discount: Money.sar(5));
    final c = await applied('secret42')
      ..placeOrder();
    for (final event in analytics.events) {
      for (final value in event.fields.values) {
        expect('$value'.toUpperCase(), isNot(contains('SECRET42')), reason: '$event');
      }
    }
    expect(c.orderPlaced, isTrue);
  });

  test('CPN-109 CHK-104 order_placed sends the total after the discount', () async {
    final c = await applied('WELCOME25')
      ..placeOrder();
    expect(analytics.events.last.name, 'order_placed');
    expect(analytics.events.last.fields['total'], 228.0);
    expect(c.total, const Money.sar(228));
  });
}
