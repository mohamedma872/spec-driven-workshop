import 'package:flutter_test/flutter_test.dart';

import 'support/fakes.dart';

void main() {
  testWidgets('the app opens on the checkout screen', (tester) async {
    await pumpShop(tester);
    expect(find.text('Checkout'), findsOneWidget);
  });
}
