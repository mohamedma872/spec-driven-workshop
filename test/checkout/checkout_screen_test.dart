import 'package:demo_shop/src/shared/money.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

void main() {
  testWidgets('CHK-101 shows every line with its name, quantity and total', (tester) async {
    await pumpShop(tester);
    expect(textIn('item-earbuds', 'Wireless earbuds'), findsOneWidget);
    expect(textIn('item-case', 'Qty 2'), findsOneWidget);
    expect(textIn('item-case', 'SAR 79.00'), findsOneWidget);
    expect(textIn('item-cable', 'SAR 25.00'), findsOneWidget);
  });

  testWidgets('CHK-102 shows the subtotal, delivery, total and VAT', (tester) async {
    await pumpShop(tester, cart: cartOf(const Money.sar(25)));
    expect(textIn('summary-subtotal', 'SAR 25.00'), findsOneWidget);
    expect(textIn('summary-delivery', 'SAR 15.00'), findsOneWidget);
    expect(textIn('summary-total', 'SAR 40.00'), findsOneWidget);
    expect(find.text('Includes VAT (15%): SAR 5.22'), findsOneWidget);
  });

  testWidgets('CHK-103 shows delivery as Free from SAR 200.00', (tester) async {
    await pumpShop(tester);
    expect(textIn('summary-delivery', 'Free'), findsOneWidget);
    expect(textIn('summary-total', 'SAR 253.00'), findsOneWidget);
  });

  testWidgets('CHK-104 Place order shows "Order placed" and disables the button', (tester) async {
    final analytics = await pumpShop(tester);
    await tester.tap(find.byKey(const Key('place-order')));
    await tester.pump();

    expect(find.text('Order placed'), findsOneWidget);
    expect(tester.widget<FilledButton>(find.byKey(const Key('place-order'))).onPressed, isNull);
    expect(analytics.names, ['order_placed']);
  });

  testWidgets('CHK-105 in Arabic, shows the Arabic texts right to left', (tester) async {
    await pumpShop(tester, locale: const Locale('ar'));
    expect(find.text('إتمام الشراء'), findsOneWidget);
    expect(textIn('summary-total', 'الإجمالي'), findsOneWidget);
    expect(textIn('summary-total', '253.00 ر.س'), findsOneWidget);
    expect(textIn('summary-delivery', 'مجاني'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(ListView))), TextDirection.rtl);
  });

  testWidgets('CHK-105 the language button switches to Arabic and back', (tester) async {
    await pumpShop(tester);
    await tester.tap(find.byKey(const Key('switch-language')));
    await tester.pumpAndSettle();
    expect(find.text('تأكيد الطلب'), findsOneWidget);

    await tester.tap(find.byKey(const Key('switch-language')));
    await tester.pumpAndSettle();
    expect(find.text('Place order'), findsOneWidget);
    expect(Directionality.of(tester.element(find.byType(ListView))), TextDirection.ltr);
  });
}
