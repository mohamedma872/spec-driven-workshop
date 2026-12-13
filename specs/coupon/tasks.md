# Tasks: apply a coupon at checkout

Plan: [plan.md](plan.md). One commit per task; each commit message starts with its IDs.

```mermaid
flowchart LR
  T1["T1 · CPN-101<br/>field"]:::t --> T2["T2 · CPN-102, 103, 107<br/>apply, show, remove"]:::t --> T3["T3 · CPN-104, 105, 110<br/>rejected codes"]:::t --> T4["T4 · CPN-106<br/>network, 10 seconds"]:::t --> T5["T5 · CPN-108<br/>Arabic"]:::t --> T6["T6 · CPN-109<br/>analytics"]:::t
  classDef t fill:#0D9488,stroke:#5EEAD4,color:#fff
```

- [x] **T1 · CPN-101** Coupon field and Apply, disabled while blank, 20 characters at most. Texts: couponField, apply.
- [x] **T2 · CPN-102, CPN-103, CPN-107** Apply a valid code: trimmed code, waiting state, Discount line, new total,
      applied code with Remove; Remove brings back the empty field. Texts: discount, couponApplied, remove.
- [x] **T3 · CPN-104, CPN-105, CPN-110** Rejected codes: the message under the field, the total unchanged,
      the message cleared on the next change. Texts: couponExpired, couponInvalid.
- [x] **T4 · CPN-106** Network failure and the 10-second limit; the typed code is kept. Text: couponFailed.
- [x] **T5 · CPN-108** Arabic and right to left: widget test of the Arabic texts and the layout.
- [x] **T6 · CPN-109** Analytics: `coupon_applied` and `coupon_rejected`, never the code; `order_placed` total after the discount.
