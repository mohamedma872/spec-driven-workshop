import 'package:demo_shop/src/app.dart';
import 'package:demo_shop/src/cart/cart.dart';
import 'package:demo_shop/src/coupons/coupon_api.dart';
import 'package:demo_shop/src/shared/analytics.dart';
import 'package:demo_shop/src/shared/money.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// One analytics event, as the app sent it.
class LoggedEvent {
  const LoggedEvent(this.name, this.fields);

  final String name;
  final Map<String, Object> fields;

  @override
  String toString() => '$name $fields';
}

/// Keeps every event, so a test can check what was sent.
class RecordingAnalytics implements Analytics {
  final events = <LoggedEvent>[];

  @override
  void log(String event, Map<String, Object> fields) => events.add(LoggedEvent(event, fields));

  List<String> get names => [for (final e in events) e.name];
}

/// A coupon service whose answer the test decides.
class StubCouponApi implements CouponApi {
  StubCouponApi(this.answer);

  Future<CouponResult> Function(String code, Money subtotal) answer;
  final calls = <String>[];

  @override
  Future<CouponResult> validate({required String code, required Money subtotal}) {
    calls.add(code);
    return answer(code, subtotal);
  }
}

/// A cart with one line, for prices the demo cart does not reach.
Cart cartOf(Money unitPrice, {int quantity = 1}) => Cart([
      CartItem(id: 'item', nameEn: 'Item', nameAr: 'منتج', unitPrice: unitPrice, quantity: quantity),
    ]);

/// Opens the app on the checkout screen and returns the analytics it logs to.
Future<RecordingAnalytics> pumpShop(
  WidgetTester tester, {
  Cart cart = demoCart,
  Locale locale = const Locale('en'),
  CouponApi couponApi = const FakeCouponApi(latency: Duration.zero),
}) async {
  // A tall phone screen (400 x 1000), so the whole checkout fits without scrolling.
  tester.view.physicalSize = const Size(1200, 3000);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final analytics = RecordingAnalytics();
  await tester.pumpWidget(
    DemoShopApp(
      services: AppServices(analytics: analytics, couponApi: couponApi),
      cart: cart,
      initialLocale: locale,
    ),
  );
  await tester.pumpAndSettle();
  return analytics;
}

/// The text [value] inside the widget with [key].
Finder textIn(String key, String value) =>
    find.descendant(of: find.byKey(Key(key)), matching: find.text(value));
