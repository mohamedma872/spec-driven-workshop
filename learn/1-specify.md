# 1 · Specify: write down what, and why

![You are here: step 1, Specify](../docs/images/step-1-specify.svg)

## A story is not a spec

| The story, as it arrived | The same feature, in the spec |
|---|---|
| *As a customer, I want to see my order summary at checkout, so that I know what I pay.* | **5 requirements, 11 testable lines**: order lines, totals with VAT, the delivery fee, placing the order, Arabic. |
| *Acceptance criteria: show the items and the total.* | Exact amounts, the SAR 200.00 rule, rounding, the texts in two languages, the analytics event. |

The story says what someone wants. The spec says exactly what the app does, so that anyone, or any agent,
builds the same thing.

## The seven parts

![The seven parts of a spec](../docs/images/spec-anatomy.svg)

## Write lines you can test

Every requirement line uses one of five sentence patterns. Each pattern names when the line applies, so a test can set that up.

| Pattern | Shape | From the checkout spec |
|---|---|---|
| Always | The app shall … | The app shall show the subtotal, the delivery fee and the total. |
| When | When *something happens*, the app shall … | When the customer taps Place order, the app shall show "Order placed". |
| While | While *something is true*, the app shall … | While the subtotal is below SAR 200.00, the app shall charge SAR 15.00 for delivery. |
| If, then | If *something goes wrong*, then the app shall … | *(the coupon spec: if the coupon has expired, then …)* |
| Where | Where *an option is on*, the app shall … | Where the app language is Arabic, the app shall lay the screen out right to left. |

| ❌ Cannot be tested | ✅ Can be tested |
|---|---|
| Delivery should be free for big orders. | While the subtotal is SAR 200.00 or more, the app shall show delivery as "Free". |
| Show prices nicely. | The app shall show every amount with a thousands separator and two decimals: "SAR 1,234.50". |
| Support Arabic. | Where the app language is Arabic, the app shall show the texts below and lay the screen out right to left. |

Words that cannot be tested: *fast, nice, easy, user friendly, properly, gracefully*.

## Draw it: every arrow is a requirement

```mermaid
stateDiagram-v2
  direction LR
  [*] --> Reviewing: opens checkout<br/>CHK-101, CHK-102, CHK-103
  Reviewing --> Reviewing: taps the language button<br/>CHK-105
  Reviewing --> Placed: taps Place order<br/>CHK-104
  Placed --> Placed: Place order is disabled<br/>CHK-104
```

A small picture of how the screen behaves shows the missing arrows quickly. If an arrow has no ID, a requirement is missing.

## Rules are easier to see as a picture

```mermaid
flowchart LR
  S{"Subtotal ≥ SAR 200.00?"}:::plan -- yes --> F["Delivery: Free"]:::verify
  S -- no --> P["Delivery: SAR 15.00"]:::implement
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
```

**CHK-103** in one look. The picture shows the question you must ask: is exactly SAR 200.00 free?

## In this repo
- The finished spec: [`specs/checkout/spec.md`](../specs/checkout/spec.md)
- The template for yours: [`handouts/spec-template.md`](../handouts/spec-template.md)

---
[← 0 · Basics](0-basics.md) · Next: [2 · Clarify →](2-clarify.md)
