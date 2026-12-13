# 3 · Plan: how, in this codebase

![You are here: step 3, Plan](../docs/images/step-3-plan.svg)

The spec says **what**. The plan says **how, here**: which files change, where each rule lives, and what could go wrong.
The agent can draft it; a developer checks it against how the code is really built.

## Where the checkout code goes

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

## Every file names its IDs

| File | IDs |
|---|---|
| `checkout_controller.dart` | CHK-102, CHK-103, CHK-104 |
| `checkout_screen.dart` | CHK-101, CHK-102, CHK-104, CHK-105 |
| `app_strings.dart` | CHK-105 |

If a requirement appears in no file, the plan has a hole. If a file has no ID, it is work nobody asked for.

## What a plan holds

| Part | For the checkout |
|---|---|
| Files | The four files above |
| State | `orderPlaced`, nothing else: totals are worked out from the cart |
| Rules | delivery, total, VAT: written as formulas, with their IDs |
| Texts | 11 keys, from the spec's Texts table |
| **Risks** | VAT rounding (test SAR 40.00 → SAR 5.22), the SAR 200.00 boundary (test 199.99 and 200.00), the Arabic layout |

The risks become tests. That is why the checkout tests include SAR 199.99 and SAR 40.00.

## In this repo
- [`specs/checkout/plan.md`](../specs/checkout/plan.md)

---
[← 2 · Clarify](2-clarify.md) · Next: [4 · Tasks →](4-tasks.md)
