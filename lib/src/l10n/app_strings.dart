import 'package:flutter/widgets.dart';

/// Every text the customer sees, in English and Arabic.
///
/// To add a text: add a field here, then fill it in [english] and [arabic].
/// The constructor makes every field required, so the app does not compile
/// until both languages have it. Take the exact words from the spec's Texts table.
class AppStrings {
  const AppStrings({
    required this.isArabic,
    required this.appTitle,
    required this.checkoutTitle,
  });

  final bool isArabic;
  final String appTitle;
  final String checkoutTitle;

  static AppStrings of(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'ar' ? arabic : english;

  static const english = AppStrings(
    isArabic: false,
    appTitle: 'Demo Shop',
    checkoutTitle: 'Checkout',
  );

  static const arabic = AppStrings(
    isArabic: true,
    appTitle: 'متجر تجريبي',
    checkoutTitle: 'إتمام الشراء',
  );
}
