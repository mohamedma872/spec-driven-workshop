# Plan: apply a coupon at checkout

Spec: [spec.md](spec.md) (CPN-101 to CPN-110), with the answers in [questions.md](questions.md).

## Where the code goes

```mermaid
flowchart LR
  SCREEN["checkout_screen.dart<br/>+ Discount line"]:::ui --> SECTION["coupon_section.dart<br/>new file:<br/>field and Apply, or<br/>the code and Remove"]:::ui
  SECTION --> CTRL["checkout_controller.dart<br/>rules: apply, remove,<br/>discount, 10 s limit, analytics"]:::rules
  CTRL --> API["CouponApi<br/>docs/api/coupons.md"]:::outside
  classDef ui fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef rules fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef outside fill:#334155,stroke:#94A3B8,color:#fff
```

Orange draws only. Blue holds every rule and is tested without a screen. Grey is outside the app.

## Files

| File | Change | IDs |
|---|---|---|
| `lib/src/checkout/checkout_controller.dart` | Coupon state, apply, remove, the total with the discount, analytics | CPN-101 to CPN-107, CPN-109, CPN-110 |
| `lib/src/checkout/coupon_section.dart` (new) | The field and Apply, or the applied code and Remove | CPN-101, CPN-103, CPN-104 to CPN-108 |
| `lib/src/checkout/checkout_screen.dart` | Place the coupon section above the subtotal; add the Discount line | CPN-101, CPN-102 |
| `lib/src/l10n/app_strings.dart` | The 8 new texts in English and Arabic | CPN-108 |
| `lib/src/app.dart` | Pass `CouponApi` into the controller | CPN-102 |

## Coupon service
`CouponApi.validate(code, subtotal)` once per tap on Apply, with the code trimmed (Q3).
The app waits at most 10 seconds (`Future.timeout`); a late answer is ignored (CPN-106).

| Answer | State | Message | Analytics reason |
|---|---|---|---|
| `CouponAccepted` | applied, field cleared | none | none (`coupon_applied`) |
| `CouponRejected(expired)` | error | couponExpired | `expired` |
| `CouponRejected(unknown or alreadyUsed)` | error | couponInvalid | `invalid` |
| `CouponNetworkException` or timeout | error, typed code kept | couponFailed | `network` |

## State (in the controller)
- `couponInput`: the typed text. `canApplyCoupon` = not blank, not waiting, no coupon applied.
- `applyingCoupon`: true while waiting.
- `appliedCouponCode` and `discount`: from `CouponAccepted`.
- `couponError`: expired, invalid or network; cleared on the next change (CPN-110).
- `total` = subtotal − discount + delivery; `delivery` still uses the subtotal (Q2); VAT from the new total (Q1).

## Risks
- The controller can be disposed while a request is still running: do not notify after dispose.
- Rounding: the service returns the discount in halalas, so no rounding in the app.
- The text field must keep the typed code on failure, but be empty after Remove.
