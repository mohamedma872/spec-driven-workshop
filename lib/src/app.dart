import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'cart/cart.dart';
import 'checkout/checkout_controller.dart';
import 'checkout/checkout_screen.dart';
import 'coupons/coupon_api.dart';
import 'l10n/app_strings.dart';
import 'shared/analytics.dart';

/// Everything the app talks to outside itself. Tests pass fakes.
class AppServices {
  const AppServices({required this.analytics, required this.couponApi});

  final Analytics analytics;
  final CouponApi couponApi;
}

class DemoShopApp extends StatefulWidget {
  const DemoShopApp({
    super.key,
    required this.services,
    this.cart = demoCart,
    this.initialLocale = const Locale('en'),
  });

  final AppServices services;
  final Cart cart;
  final Locale initialLocale;

  @override
  State<DemoShopApp> createState() => _DemoShopAppState();
}

class _DemoShopAppState extends State<DemoShopApp> {
  late Locale _locale = widget.initialLocale;
  late final CheckoutController _checkout = CheckoutController(
    cart: widget.cart,
    analytics: widget.services.analytics,
    couponApi: widget.services.couponApi,
  );

  @override
  void dispose() {
    _checkout.dispose();
    super.dispose();
  }

  void _switchLanguage() {
    setState(() => _locale = Locale(_locale.languageCode == 'ar' ? 'en' : 'ar'));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppStrings.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF4F46E5)),
      home: CheckoutScreen(controller: _checkout, onSwitchLanguage: _switchLanguage),
    );
  }
}
