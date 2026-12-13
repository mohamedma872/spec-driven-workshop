import 'package:flutter/foundation.dart';

/// Sends product analytics events.
///
/// Event and field names come from the feature's spec (its Analytics table).
/// Never send personal data, and never send codes the customer typed.
abstract interface class Analytics {
  void log(String event, Map<String, Object> fields);
}

/// Prints events to the console. Used when you run the app.
class ConsoleAnalytics implements Analytics {
  const ConsoleAnalytics();

  @override
  void log(String event, Map<String, Object> fields) {
    debugPrint('[analytics] $event $fields');
  }
}
