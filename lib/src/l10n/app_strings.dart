import 'package:flutter/widgets.dart';

import '../shared/money.dart';

/// Every text the customer sees, in English and Arabic.
///
/// To add a text: add a field here, then fill it in [english] and [arabic].
/// The constructor makes every field required, so the app does not compile
/// until both languages have it. Take the exact words from the spec's Texts table.
class AppStrings {
  const AppStrings({
    required this.isArabic,
    required this.appTitle,
    required this.otherLanguage,
    required this.checkoutTitle,
    required this.orderSummary,
    required this.quantity,
    required this.subtotal,
    required this.delivery,
    required this.free,
    required this.total,
    required this.vatIncluded,
    required this.placeOrder,
    required this.orderPlaced,
    required this.couponField,
    required this.apply,
    required this.remove,
    required this.discount,
    required this.couponAppliedPattern,
    required this.couponExpired,
    required this.couponInvalid,
    required this.couponFailed,
  });

  final bool isArabic;
  final String appTitle;

  /// The label of the button that switches to the other language.
  final String otherLanguage;
  final String checkoutTitle;
  final String orderSummary;
  final String quantity;
  final String subtotal;
  final String delivery;
  final String free;
  final String total;
  final String vatIncluded;
  final String placeOrder;
  final String orderPlaced;

  // Coupon: specs/coupon/spec.md, Texts table
  final String couponField;
  final String apply;
  final String remove;
  final String discount;

  /// Use [couponApplied]: `{code}` is replaced with the code.
  final String couponAppliedPattern;

  String couponApplied(String code) => couponAppliedPattern.replaceAll('{code}', code);

  final String couponExpired;
  final String couponInvalid;
  final String couponFailed;

  /// `SAR 1,234.50` in English, `1,234.50 ر.س` in Arabic.
  String money(Money amount) =>
      isArabic ? '${amount.format()} ر.س' : 'SAR ${amount.format()}';

  static AppStrings of(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'ar' ? arabic : english;

  static const english = AppStrings(
    isArabic: false,
    appTitle: 'Demo Shop',
    otherLanguage: 'العربية',
    checkoutTitle: 'Checkout',
    orderSummary: 'Order summary',
    quantity: 'Qty',
    subtotal: 'Subtotal',
    delivery: 'Delivery',
    free: 'Free',
    total: 'Total',
    vatIncluded: 'Includes VAT (15%)',
    placeOrder: 'Place order',
    orderPlaced: 'Order placed',
    couponField: 'Coupon code',
    apply: 'Apply',
    remove: 'Remove',
    discount: 'Discount',
    couponAppliedPattern: 'Coupon {code} applied',
    couponExpired: 'This coupon has expired',
    couponInvalid: 'This code is not valid',
    couponFailed: "Couldn't apply the coupon. Try again.",
  );

  static const arabic = AppStrings(
    isArabic: true,
    appTitle: 'متجر تجريبي',
    otherLanguage: 'English',
    checkoutTitle: 'إتمام الشراء',
    orderSummary: 'ملخص الطلب',
    quantity: 'الكمية',
    subtotal: 'المجموع الفرعي',
    delivery: 'التوصيل',
    free: 'مجاني',
    total: 'الإجمالي',
    vatIncluded: 'شامل ضريبة القيمة المضافة (15%)',
    placeOrder: 'تأكيد الطلب',
    orderPlaced: 'تم تأكيد الطلب',
    couponField: 'رمز الكوبون',
    apply: 'تطبيق',
    remove: 'إزالة',
    discount: 'الخصم',
    couponAppliedPattern: 'تم تطبيق الكوبون {code}',
    couponExpired: 'انتهت صلاحية هذا الكوبون',
    couponInvalid: 'هذا الرمز غير صالح',
    couponFailed: 'تعذّر تطبيق الكوبون. حاول مرة أخرى.',
  );
}
