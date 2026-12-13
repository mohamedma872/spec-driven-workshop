import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import 'checkout_controller.dart';

/// The coupon field and Apply, or the applied coupon and Remove. Spec: specs/coupon/spec.md.
class CouponSection extends StatefulWidget {
  const CouponSection({super.key, required this.controller});

  final CheckoutController controller;

  @override
  State<CouponSection> createState() => _CouponSectionState();
}

class _CouponSectionState extends State<CouponSection> {
  /// CPN-104, CPN-105, CPN-106: shown under the field.
  static String? _errorText(AppStrings strings, CouponError? error) => switch (error) {
        CouponError.expired => strings.couponExpired,
        CouponError.invalid => strings.couponInvalid,
        CouponError.network => strings.couponFailed,
        null => null,
      };

  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    await widget.controller.applyCoupon();
    // CPN-107: once applied, the field is empty when it comes back after Remove.
    if (mounted && widget.controller.appliedCouponCode != null) _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final controller = widget.controller;
    final applied = controller.appliedCouponCode;

    // CPN-103
    if (applied != null) {
      return Row(
        key: const Key('coupon-applied'),
        children: [
          const Icon(Icons.local_offer_outlined),
          const SizedBox(width: 8),
          Expanded(child: Text(strings.couponApplied(applied))),
          TextButton(
            key: const Key('coupon-remove'),
            onPressed: controller.removeCoupon,
            child: Text(strings.remove),
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            key: const Key('coupon-field'),
            controller: _text,
            enabled: !controller.applyingCoupon,
            maxLength: CheckoutController.couponMaxLength,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(
              labelText: strings.couponField,
              border: const OutlineInputBorder(),
              counterText: '',
              errorText: _errorText(strings, controller.couponError),
              errorMaxLines: 2,
            ),
            onChanged: controller.onCouponChanged,
            onSubmitted: (_) => _apply(),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 56,
          child: FilledButton.tonal(
            key: const Key('coupon-apply'),
            onPressed: controller.canApplyCoupon ? _apply : null,
            child: controller.applyingCoupon
                ? const SizedBox.square(
                    key: Key('coupon-progress'),
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(strings.apply),
          ),
        ),
      ],
    );
  }
}
