import 'package:flutter/foundation.dart';

import '../cart/cart.dart';

/// The state and rules of the checkout screen. Spec: specs/checkout/spec.md.
///
/// The screen only draws what this class says. Every rule lives here,
/// so it can be tested without a widget.
class CheckoutController extends ChangeNotifier {
  CheckoutController({required this.cart});

  final Cart cart;
}
