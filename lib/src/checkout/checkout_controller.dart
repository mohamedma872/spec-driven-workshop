import 'dart:async';

import 'package:flutter/foundation.dart';

import '../cart/cart.dart';
import '../coupons/coupon_api.dart';
import '../shared/analytics.dart';
import '../shared/money.dart';

/// Why a coupon was not applied. CPN-104, CPN-105, CPN-106.
enum CouponError { expired, invalid, network }

/// The state and rules of the checkout screen.
/// Specs: specs/checkout/spec.md (CHK) and specs/coupon/spec.md (CPN).
///
/// The screen only draws what this class says. Every rule lives here,
/// so it can be tested without a widget.
class CheckoutController extends ChangeNotifier {
  CheckoutController({
    required this.cart,
    required Analytics analytics,
    required CouponApi couponApi,
    this.couponTimeout = const Duration(seconds: 10),
  })  : _analytics = analytics,
        _couponApi = couponApi;

  final Cart cart;
  final Analytics _analytics;
  final CouponApi _couponApi;

  /// CPN-106: how long to wait for the coupon service. Tests may pass a shorter time.
  final Duration couponTimeout;

  /// CHK-103: delivery costs SAR 15.00, and is free from SAR 200.00.
  static const deliveryFee = Money.sar(15);
  static const freeDeliveryFrom = Money.sar(200);

  /// CHK-102: prices include VAT at 15%.
  static const vatPercent = 15;

  bool _orderPlaced = false;

  bool get orderPlaced => _orderPlaced;

  Money get subtotal => cart.subtotal;

  /// CHK-103. CPN-102: still decided by the subtotal before the discount (Q2).
  Money get delivery => subtotal >= freeDeliveryFrom ? Money.zero : deliveryFee;

  /// CPN-102: subtotal - discount + delivery.
  Money get total => subtotal - discount + delivery;

  /// The VAT inside [total]: total × 15 / 115, rounded to the nearest halala.
  Money get vatIncluded => Money((total.halalas * vatPercent / (100 + vatPercent)).round());

  /// CHK-104
  void placeOrder() {
    if (_orderPlaced) return;
    _orderPlaced = true;
    _analytics.log('order_placed', {
      'total': total.inSar,
      'item_count': cart.itemCount,
    });
    notifyListeners();
  }

  // ---------------------------------------------------------------- coupon

  /// CPN-101: the field takes 20 characters at most.
  static const couponMaxLength = 20;

  String _couponInput = '';
  bool _applyingCoupon = false;
  CouponAccepted? _coupon;
  CouponError? _couponError;
  bool _disposed = false;

  String get couponInput => _couponInput;

  /// CPN-102: true while the app waits for the coupon service.
  bool get applyingCoupon => _applyingCoupon;

  /// CPN-103: the code as the service returned it, or null when no coupon is applied.
  String? get appliedCouponCode => _coupon?.code;

  Money get discount => _coupon?.discount ?? Money.zero;

  /// CPN-104, CPN-105: the message to show under the field, or null.
  CouponError? get couponError => _couponError;

  /// CPN-101: Apply is enabled only when the field holds more than spaces.
  /// CPN-102, CPN-103: and not while waiting, or while a coupon is applied.
  bool get canApplyCoupon => _couponInput.trim().isNotEmpty && !_applyingCoupon && _coupon == null;

  void onCouponChanged(String text) {
    _couponInput = text;
    _couponError = null; // CPN-110
    notifyListeners();
  }

  /// CPN-102: sends the trimmed code (Q3) and applies the answer.
  Future<void> applyCoupon() async {
    if (!canApplyCoupon) return;
    _applyingCoupon = true;
    _couponError = null;
    notifyListeners();

    CouponResult? result;
    try {
      result = await _couponApi
          .validate(code: _couponInput.trim(), subtotal: subtotal)
          .timeout(couponTimeout); // CPN-106: a later answer is ignored.
    } on TimeoutException {
      result = null;
    } on CouponNetworkException {
      result = null;
    }
    if (_disposed) return;
    _applyingCoupon = false;
    switch (result) {
      case CouponAccepted():
        _coupon = result;
        _couponInput = '';
        // CPN-109: the amount only, never the code.
        _analytics.log('coupon_applied', {'discount_amount': result.discount.inSar});
      case CouponRejected(:final reason):
        // The total and the typed code stay as they are.
        _couponError = reason == CouponRejectReason.expired ? CouponError.expired : CouponError.invalid;
      case null:
        // CPN-106: the total and the typed code stay as they are.
        _couponError = CouponError.network;
    }
    final error = _couponError;
    if (error != null) {
      // CPN-109: reason is expired, invalid or network, the names of CouponError.
      _analytics.log('coupon_rejected', {'reason': error.name});
    }
    notifyListeners();
  }

  /// CPN-107
  void removeCoupon() {
    _coupon = null;
    _couponInput = '';
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
