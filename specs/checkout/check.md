# Checkout: check

Spec: [spec.md](spec.md). Every requirement, checked against the code, with evidence.

| ID | Result | Evidence |
|---|---|---|
| CHK-101 | ✅ Done | `checkout_screen.dart`: one `ListTile` per cart line. Tests: "CHK-101 a line total is the unit price times the quantity", "CHK-101 shows every line with its name, quantity and total" |
| CHK-102 | ✅ Done | `checkout_controller.dart`: `total`, `vatIncluded`; `money.dart`: `format`. Tests: the total, the VAT on SAR 40.00 (SAR 5.22), the money format |
| CHK-103 | ✅ Done | `checkout_controller.dart`: `delivery`. Tests: SAR 199.99 pays SAR 15.00; SAR 200.00 is free |
| CHK-104 | ✅ Done | `checkout_controller.dart`: `placeOrder` runs once. Tests: one `order_placed` for two taps; the button is disabled |
| CHK-105 | ✅ Done | `app_strings.dart`: all 11 texts. Tests: Arabic texts, right to left, switching back |

## Trace

`dart run tool/trace.dart --markdown`:

| ID | Requirement | Tests | |
|---|---|---|---|
| CHK-101 | Order lines | 2 | ✅ tested |
| CHK-102 | Totals | 4 | ✅ tested |
| CHK-103 | Delivery fee | 3 | ✅ tested |
| CHK-104 | Place order | 2 | ✅ tested |
| CHK-105 | Arabic and right to left | 2 | ✅ tested |

5 of 5 requirements have a test.

## Not covered by this check
- Screen readers: the spec has no accessibility requirement. That is a question for the next version of the spec, not a gap in this build.
