import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import 'checkout_controller.dart';

/// The checkout screen. Spec: specs/checkout/spec.md.
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({
    super.key,
    required this.controller,
    required this.onSwitchLanguage,
  });

  final CheckoutController controller;
  final VoidCallback onSwitchLanguage;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Scaffold(
        appBar: AppBar(
          title: Text(strings.checkoutTitle),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(strings.orderSummary, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final item in controller.cart.items)
              ListTile(
                key: Key('item-${item.id}'),
                contentPadding: EdgeInsets.zero,
                title: Text(item.name(strings)),
                subtitle: Text('${strings.quantity} ${item.quantity}'),
                trailing: Text(strings.money(item.lineTotal)),
              ),
          ],
        ),
      ),
    );
  }
}
