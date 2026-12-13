# Check: apply a coupon at checkout

Spec: [spec.md](spec.md). Checked against the code with prompt 5 in [`demo/prompts.md`](../../demo/prompts.md).
Evidence is a file or a test name.

| ID | Result | Evidence |
|---|---|---|
| CPN-101 | ✅ Done | `coupon_section.dart`: field (20 characters) and Apply above the subtotal. Tests: "CPN-101 shows the coupon field and a disabled Apply, above the subtotal", "CPN-101 the field takes 20 characters at most", "CPN-101 Apply is disabled while the code is empty or only spaces" |
| CPN-102 | ✅ Done | `checkout_controller.dart` `applyCoupon`, `total`, `delivery`. Tests: "CPN-102 sends the code without spaces at either end", "CPN-102 a valid code gives the discount, the new total and the new VAT", "CPN-102 delivery is still decided by the subtotal before the discount", "CPN-102 shows a progress indicator on Apply and disables the field while waiting" |
| CPN-103 | ✅ Done | `coupon_section.dart` applied row. Tests: "CPN-102 CPN-103 a valid code shows the Discount line, the new total and the applied code", "CPN-103 while a coupon is applied, no other coupon can be applied" |
| CPN-104 | ✅ Done | Test: "CPN-104 shows "This coupon has expired" under the field and keeps the total" |
| CPN-105 | ✅ Done | Test: "CPN-105 shows "This code is not valid" for an unknown or used code" (USED20 and an unknown code) |
| CPN-106 | ✅ Done | `.timeout(couponTimeout)`, 10 seconds by default. Tests: "CPN-106 after 10 seconds without an answer, shows the failure message", "CPN-106 no answer in time counts as a failure, and a late answer is ignored" |
| CPN-107 | ✅ Done | `removeCoupon`; the field is cleared after a coupon is applied. Test: "CPN-107 Remove shows the total without the discount and the empty field" |
| CPN-108 | ✅ Done | All 8 texts in `app_strings.dart`. Test: "CPN-108 in Arabic, shows the coupon texts right to left" |
| CPN-109 | ✅ Done | Tests: "CPN-109 an applied coupon sends coupon_applied with discount_amount", "CPN-109 a rejected coupon sends coupon_rejected with its reason", "CPN-109 the coupon code is never sent" |
| CPN-110 | ✅ Done | `onCouponChanged` clears the error. Test: "CPN-110 typing again hides the message" |

## Trace

`dart run tool/trace.dart --markdown`:

| ID | Requirement | Tests | |
|---|---|---|---|
| CHK-101 | Order lines | 2 | ✅ tested |
| CHK-102 | Totals | 4 | ✅ tested |
| CHK-103 | Delivery fee | 3 | ✅ tested |
| CHK-104 | Place order | 3 | ✅ tested |
| CHK-105 | Arabic and right to left | 2 | ✅ tested |
| CPN-101 | Coupon field | 3 | ✅ tested |
| CPN-102 | Apply a valid coupon | 6 | ✅ tested |
| CPN-103 | One coupon per order | 2 | ✅ tested |
| CPN-104 | Expired coupon | 2 | ✅ tested |
| CPN-105 | Unknown or used code | 2 | ✅ tested |
| CPN-106 | Network failure | 5 | ✅ tested |
| CPN-107 | Remove a coupon | 2 | ✅ tested |
| CPN-108 | Arabic and right to left | 1 | ✅ tested |
| CPN-109 | Analytics | 4 | ✅ tested |
| CPN-110 | Clear the message when the code changes | 2 | ✅ tested |

15 of 15 requirements have a test.

## Not covered by this check
- The real coupon service: every test uses `FakeCouponApi` or a stub. Try `SLOW` and `OFFLINE` on a device before release.
- Screen readers: the spec has no accessibility requirement. That is a question for the next spec, not a gap in this build.
