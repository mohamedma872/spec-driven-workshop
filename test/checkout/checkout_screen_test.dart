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
}
