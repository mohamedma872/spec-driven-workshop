import 'dart:async';

import 'package:demo_shop/src/coupons/coupon_api.dart';
import 'package:demo_shop/src/shared/money.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

final _field = find.byKey(const Key('coupon-field'));
final _apply = find.byKey(const Key('coupon-apply'));

bool _applyEnabled(WidgetTester tester) =>
    tester.widget<ButtonStyleButton>(_apply).onPressed != null;

/// Types [code], taps Apply and waits for the answer.
Future<void> _applyCode(WidgetTester tester, String code) async {
  await tester.enterText(_field, code);
  await tester.pump();
  await tester.tap(_apply);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('CPN-101 shows the coupon field and a disabled Apply, above the subtotal', (tester) async {
    await pumpShop(tester);
    expect(find.text('Coupon code'), findsOneWidget);
    expect(_applyEnabled(tester), isFalse);
    expect(
      tester.getTopLeft(_field).dy,
      lessThan(tester.getTopLeft(find.byKey(const Key('summary-subtotal'))).dy),
    );

    await tester.enterText(_field, 'SAVE10');
    await tester.pump();
    expect(_applyEnabled(tester), isTrue);
  });

  testWidgets('CPN-101 the field takes 20 characters at most', (tester) async {
    await pumpShop(tester);
    await tester.enterText(_field, 'ABCDEFGHIJKLMNOPQRSTUVWXYZ');
    await tester.pump();
    expect(tester.widget<TextField>(_field).controller!.text, 'ABCDEFGHIJKLMNOPQRST');
  });

  testWidgets('CPN-102 CPN-103 a valid code shows the Discount line, the new total and the applied code', (tester) async {
    await pumpShop(tester);
    await _applyCode(tester, 'welcome25');

    expect(textIn('summary-discount', 'Discount'), findsOneWidget);
    expect(textIn('summary-discount', '-SAR 25.00'), findsOneWidget);
    expect(textIn('summary-total', 'SAR 228.00'), findsOneWidget);
    expect(textIn('coupon-applied', 'Coupon WELCOME25 applied'), findsOneWidget);
    expect(textIn('coupon-applied', 'Remove'), findsOneWidget);
    expect(_field, findsNothing);
  });

  testWidgets('CPN-102 shows a progress indicator on Apply and disables the field while waiting', (tester) async {
    final answer = Completer<CouponResult>();
    await pumpShop(tester, couponApi: StubCouponApi((code, subtotal) => answer.future));
    await tester.enterText(_field, 'WELCOME25');
    await tester.pump();
    await tester.tap(_apply);
    await tester.pump();

    expect(find.byKey(const Key('coupon-progress')), findsOneWidget);
    expect(tester.widget<TextField>(_field).enabled, isFalse);

    answer.complete(const CouponAccepted(code: 'WELCOME25', discount: Money.sar(25)));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('coupon-progress')), findsNothing);
  });

  testWidgets('CPN-107 Remove shows the total without the discount and the empty field', (tester) async {
    await pumpShop(tester);
    await _applyCode(tester, 'WELCOME25');
    await tester.tap(find.byKey(const Key('coupon-remove')));
    await tester.pumpAndSettle();

    expect(textIn('summary-total', 'SAR 253.00'), findsOneWidget);
    expect(find.byKey(const Key('summary-discount')), findsNothing);
    expect(tester.widget<TextField>(_field).controller!.text, isEmpty);
    expect(_applyEnabled(tester), isFalse);
  });

  testWidgets('CPN-104 shows "This coupon has expired" under the field and keeps the total', (tester) async {
    await pumpShop(tester);
    await _applyCode(tester, 'EXPIRED15');

    final message = find.text('This coupon has expired');
    expect(message, findsOneWidget);
    expect(tester.getTopLeft(message).dy, greaterThan(tester.getTopLeft(find.text('Coupon code')).dy));
    expect(textIn('summary-total', 'SAR 253.00'), findsOneWidget);
    expect(find.byKey(const Key('summary-discount')), findsNothing);
  });

  testWidgets('CPN-105 shows "This code is not valid" for an unknown or used code', (tester) async {
    await pumpShop(tester);
    for (final code in ['USED20', 'NOSUCHCODE']) {
      await _applyCode(tester, code);
      expect(find.text('This code is not valid'), findsOneWidget, reason: code);
      expect(textIn('summary-total', 'SAR 253.00'), findsOneWidget);
    }
  });

  testWidgets('CPN-110 typing again hides the message', (tester) async {
    await pumpShop(tester);
    await _applyCode(tester, 'EXPIRED15');
    await tester.enterText(_field, 'EXPIRED1');
    await tester.pump();
    expect(find.text('This coupon has expired'), findsNothing);
  });

  testWidgets('CPN-106 a network failure shows the failure message and keeps the typed code', (tester) async {
    await pumpShop(tester);
    await _applyCode(tester, 'OFFLINE');

    expect(find.text("Couldn't apply the coupon. Try again."), findsOneWidget);
    expect(tester.widget<TextField>(_field).controller!.text, 'OFFLINE');
    expect(textIn('summary-total', 'SAR 253.00'), findsOneWidget);
  });

  testWidgets('CPN-106 after 10 seconds without an answer, shows the failure message', (tester) async {
    await pumpShop(tester, couponApi: StubCouponApi((code, subtotal) => Completer<CouponResult>().future));
    await tester.enterText(_field, 'WELCOME25');
    await tester.pump();
    await tester.tap(_apply);
    await tester.pump(const Duration(seconds: 9));
    expect(find.byKey(const Key('coupon-progress')), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't apply the coupon. Try again."), findsOneWidget);
    expect(tester.widget<TextField>(_field).controller!.text, 'WELCOME25');
  });

  testWidgets('CPN-108 in Arabic, shows the coupon texts right to left', (tester) async {
    await pumpShop(tester, locale: const Locale('ar'));
    expect(find.text('رمز الكوبون'), findsOneWidget);
    expect(find.text('تطبيق'), findsOneWidget);
    expect(Directionality.of(tester.element(_field)), TextDirection.rtl);
    expect(tester.getCenter(_field).dx, greaterThan(tester.getCenter(_apply).dx));

    await _applyCode(tester, 'EXPIRED15');
    expect(find.text('انتهت صلاحية هذا الكوبون'), findsOneWidget);
    await _applyCode(tester, 'USED20');
    expect(find.text('هذا الرمز غير صالح'), findsOneWidget);
    await _applyCode(tester, 'OFFLINE');
    expect(find.text('تعذّر تطبيق الكوبون. حاول مرة أخرى.'), findsOneWidget);

    await _applyCode(tester, 'WELCOME25');
    expect(textIn('coupon-applied', 'تم تطبيق الكوبون WELCOME25'), findsOneWidget);
    expect(textIn('coupon-applied', 'إزالة'), findsOneWidget);
    expect(textIn('summary-discount', 'الخصم'), findsOneWidget);
    expect(textIn('summary-discount', '-25.00 ر.س'), findsOneWidget);
  });
}
