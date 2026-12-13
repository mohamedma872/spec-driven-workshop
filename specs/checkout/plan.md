# Checkout: plan

Spec: [spec.md](spec.md). The plan says **how, in this codebase**. It names the requirement IDs each part covers.

## Where the code goes

```mermaid
flowchart LR
  SCREEN["checkout_screen.dart<br/>draws: lines, totals,<br/>Place order, language"]:::ui --> CTRL["checkout_controller.dart<br/>rules: subtotal, delivery,<br/>total, VAT, placeOrder"]:::rules
  SCREEN --> TEXTS["app_strings.dart<br/>English + Arabic"]:::shared
  CTRL --> MONEY["money.dart<br/>whole halalas"]:::shared
  CTRL --> ANALYTICS["analytics.dart<br/>order_placed"]:::shared
  classDef ui fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef rules fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef shared fill:#334155,stroke:#94A3B8,color:#fff
```

Orange draws only. Blue holds every rule and is tested without a screen. Grey is shared code.

| File | Change | IDs |
|---|---|---|
| `lib/src/checkout/checkout_screen.dart` | The order lines, the summary rows, Place order, the language button | CHK-101, CHK-102, CHK-104, CHK-105 |
| `lib/src/checkout/checkout_controller.dart` | `subtotal`, `delivery`, `total`, `vatIncluded`, `placeOrder` | CHK-102, CHK-103, CHK-104 |
| `lib/src/l10n/app_strings.dart` | The 11 texts in English and Arabic | CHK-105 |
| `lib/src/app.dart` | Pass `Analytics` into the controller | CHK-104 |

## Rules, in the controller
- `delivery` = SAR 15.00 while `subtotal` < SAR 200.00, otherwise free (CHK-103).
- `total` = `subtotal` + `delivery`; `vatIncluded` = `total` × 15 ÷ 115, rounded to the halala (CHK-102).
- `placeOrder` runs once: it sets `orderPlaced` and logs `order_placed` (CHK-104).

## Risks
- **Rounding.** Money is whole halalas (`Money`), so the only rounding is the VAT line. Test it with an amount that does not divide evenly: SAR 40.00 includes SAR 5.22 of VAT.
- **The SAR 200.00 boundary.** Test exactly 200.00 and 199.99.
- **Arabic layout.** Check that the screen is right to left, not just that the words are Arabic.
