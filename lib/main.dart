import 'package:flutter/material.dart';

import 'src/app.dart';
import 'src/coupons/coupon_api.dart';
import 'src/shared/analytics.dart';

void main() {
  runApp(
    const DemoShopApp(
      services: AppServices(
        analytics: ConsoleAnalytics(),
        couponApi: FakeCouponApi(),
      ),
    ),
  );
}
