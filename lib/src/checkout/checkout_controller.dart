import 'package:flutter/foundation.dart';

import '../cart/cart.dart';
import '../shared/money.dart';

/// The state and rules of the checkout screen. Spec: specs/checkout/spec.md.
///
/// The screen only draws what this class says. Every rule lives here,
/// so it can be tested without a widget.
class CheckoutController extends ChangeNotifier {
  CheckoutController({required this.cart});

  final Cart cart;

  /// CHK-103: delivery costs SAR 15.00, and is free from SAR 200.00.
  static const deliveryFee = Money.sar(15);
  static const freeDeliveryFrom = Money.sar(200);

  /// CHK-102: prices include VAT at 15%.
  static const vatPercent = 15;

  Money get subtotal => cart.subtotal;

  Money get delivery => subtotal >= freeDeliveryFrom ? Money.zero : deliveryFee;

  Money get total => subtotal + delivery;

  /// The VAT inside [total]: total × 15 / 115, rounded to the nearest halala.
  Money get vatIncluded => Money((total.halalas * vatPercent / (100 + vatPercent)).round());
}
