import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/fakes.dart';

final _field = find.byKey(const Key('coupon-field'));
final _apply = find.byKey(const Key('coupon-apply'));

bool _applyEnabled(WidgetTester tester) =>
    tester.widget<ButtonStyleButton>(_apply).onPressed != null;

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
}
