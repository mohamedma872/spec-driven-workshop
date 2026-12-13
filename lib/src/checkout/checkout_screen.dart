import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import 'checkout_controller.dart';
import 'coupon_section.dart';

/// The checkout screen. Specs: specs/checkout/spec.md and specs/coupon/spec.md.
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
          actions: [
            TextButton(
              key: const Key('switch-language'),
              onPressed: onSwitchLanguage,
              child: Text(strings.otherLanguage),
            ),
          ],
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
            const Divider(height: 32),
            CouponSection(controller: controller),
            const SizedBox(height: 16),
            _SummaryRow(
              key: const Key('summary-subtotal'),
              label: strings.subtotal,
              value: strings.money(controller.subtotal),
            ),
            if (!controller.discount.isZero)
              _SummaryRow(
                key: const Key('summary-discount'),
                label: strings.discount,
                value: '-${strings.money(controller.discount)}',
              ),
            _SummaryRow(
              key: const Key('summary-delivery'),
              label: strings.delivery,
              value: controller.delivery.isZero ? strings.free : strings.money(controller.delivery),
            ),
            const Divider(height: 32),
            _SummaryRow(
              key: const Key('summary-total'),
              label: strings.total,
              value: strings.money(controller.total),
              bold: true,
            ),
            const SizedBox(height: 4),
            Text(
              '${strings.vatIncluded}: ${strings.money(controller.vatIncluded)}',
              key: const Key('summary-vat'),
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              key: const Key('place-order'),
              onPressed: controller.orderPlaced ? null : () => _placeOrder(context, strings),
              child: Text(strings.placeOrder),
            ),
          ),
        ),
      ),
    );
  }

  void _placeOrder(BuildContext context, AppStrings strings) {
    controller.placeOrder();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(strings.orderPlaced)));
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({super.key, required this.label, required this.value, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyLarge;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}
