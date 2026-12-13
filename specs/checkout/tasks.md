# Checkout: tasks

Plan: [plan.md](plan.md). One task is one commit, with its own tests, and the commit message starts with its IDs.

```mermaid
flowchart LR
  T1["T1 · CHK-101<br/>order lines"]:::t --> T2["T2 · CHK-102, CHK-103<br/>totals, VAT, delivery"]:::t --> T3["T3 · CHK-104<br/>place order"]:::t --> T4["T4 · CHK-105<br/>Arabic, right to left"]:::t
  classDef t fill:#0D9488,stroke:#5EEAD4,color:#fff
```

- [x] **T1 · CHK-101** Order lines: name, quantity and line total. Tests: `CHK-101 …` in both checkout test files.
- [x] **T2 · CHK-102, CHK-103** Subtotal, delivery, total, VAT, money format. Tests: the SAR 200.00 boundary and the VAT rounding.
- [x] **T3 · CHK-104** Place order: the message, the disabled button, `order_placed`. Tests: one event for two taps.
- [ ] **T4 · CHK-105** The language button, the Arabic texts, right to left. Tests: Arabic texts, layout, switching back.
