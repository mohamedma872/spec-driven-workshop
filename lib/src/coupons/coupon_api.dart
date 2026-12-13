import '../shared/money.dart';

/// The coupon service the backend team already built. See docs/api/coupons.md.
abstract interface class CouponApi {
  /// Checks [code] for an order whose subtotal is [subtotal].
  ///
  /// Throws [CouponNetworkException] when the service cannot be reached.
  /// It has no timeout of its own: the caller decides how long to wait.
  Future<CouponResult> validate({required String code, required Money subtotal});
}

/// The service's answer for one code.
sealed class CouponResult {
  const CouponResult();
}

/// The code is valid. [code] is the code as the service stores it (upper case).
final class CouponAccepted extends CouponResult {
  const CouponAccepted({required this.code, required this.discount});

  final String code;

  /// The amount to take off the subtotal. Never more than the subtotal.
  final Money discount;
}

/// The code cannot be used.
final class CouponRejected extends CouponResult {
  const CouponRejected(this.reason);

  final CouponRejectReason reason;
}

enum CouponRejectReason { expired, unknown, alreadyUsed }

class CouponNetworkException implements Exception {
  const CouponNetworkException([this.message = 'Coupon service unreachable']);

  final String message;

  @override
  String toString() => 'CouponNetworkException: $message';
}

/// A stand-in for the real service, so the app runs without a backend.
/// The codes it knows are listed in docs/api/coupons.md.
class FakeCouponApi implements CouponApi {
  const FakeCouponApi({this.latency = const Duration(milliseconds: 700)});

  final Duration latency;

  @override
  Future<CouponResult> validate({required String code, required Money subtotal}) async {
    final normalized = code.trim().toUpperCase();
    await Future<void>.delayed(normalized == 'SLOW' ? const Duration(seconds: 15) : latency);

    switch (normalized) {
      case 'SAVE10':
        final tenPercent = Money((subtotal.halalas * 10 / 100).round());
        const cap = Money.sar(50);
        return CouponAccepted(code: normalized, discount: tenPercent < cap ? tenPercent : cap);
      case 'WELCOME25':
        const off = Money.sar(25);
        return CouponAccepted(code: normalized, discount: off < subtotal ? off : subtotal);
      case 'SLOW':
        return const CouponAccepted(code: 'SLOW', discount: Money.sar(5));
      case 'EXPIRED15':
        return const CouponRejected(CouponRejectReason.expired);
      case 'USED20':
        return const CouponRejected(CouponRejectReason.alreadyUsed);
      case 'OFFLINE':
        throw const CouponNetworkException();
      default:
        return const CouponRejected(CouponRejectReason.unknown);
    }
  }
}
