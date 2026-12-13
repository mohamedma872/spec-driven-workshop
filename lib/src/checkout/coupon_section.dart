import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import 'checkout_controller.dart';

/// The coupon field and Apply. Spec: specs/coupon/spec.md.
class CouponSection extends StatefulWidget {
  const CouponSection({super.key, required this.controller});

  final CheckoutController controller;

  @override
  State<CouponSection> createState() => _CouponSectionState();
}

class _CouponSectionState extends State<CouponSection> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _apply() => widget.controller.applyCoupon();

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final controller = widget.controller;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            key: const Key('coupon-field'),
            controller: _text,
            maxLength: CheckoutController.couponMaxLength,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: strings.couponField,
              border: const OutlineInputBorder(),
              counterText: '',
            ),
            onChanged: controller.onCouponChanged,
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 56,
          child: FilledButton.tonal(
            key: const Key('coupon-apply'),
            onPressed: controller.canApplyCoupon ? _apply : null,
            child: Text(strings.apply),
          ),
        ),
      ],
    );
  }
}
