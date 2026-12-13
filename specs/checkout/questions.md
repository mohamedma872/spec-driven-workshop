# Checkout: questions from Clarify

The story said only *"show the items and the total"*. Before planning, the developer, the QA engineer and the AI agent
listed what they would otherwise have guessed. The product owner answered every question, and each answer changed the spec.

```mermaid
flowchart LR
  S["Story SHOP-1<br/>2 lines"]:::story --> Q["11 questions"]:::clarify --> A["11 answers<br/>from the PO"]:::gate --> SP["spec.md<br/>5 requirements, 11 lines"]:::specify
  classDef story fill:#334155,stroke:#94A3B8,color:#fff
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
```

| # | Question | Asked by | Answer (PO, 1 Dec 2026) | Changed |
|---|---|---|---|---|
| Q1 | Which numbers do we show: only the total, or also the subtotal and delivery? | QA | All three: subtotal, delivery, total. | CHK-102 |
| Q2 | Is VAT added on top of the prices, or already inside them? | Agent | Inside. Prices include 15% VAT; show how much VAT the total includes. | CHK-102 |
| Q3 | How is the VAT rounded? | Agent | Total × 15 ÷ 115, to the nearest halala. | CHK-102 |
| Q4 | Is there a delivery fee? | Developer | SAR 15.00, free from SAR 200.00. | CHK-103 |
| Q5 | Is exactly SAR 200.00 free? Is the limit checked before or after delivery? | QA | 200.00 or more is free, and it is checked on the subtotal. | CHK-103 |
| Q6 | How do we write amounts? | Agent | "SAR 1,234.50" in English, "1,234.50 ر.س" in Arabic. | CHK-102 |
| Q7 | What happens when the customer taps Place order, in this version? | Developer | Show "Order placed". Payment comes later. | CHK-104 |
| Q8 | What if the customer taps Place order twice? | QA | One tap places one order: disable the button after the first. | CHK-104 |
| Q9 | Arabic too? Right to left? | Agent | Yes, every text, laid out right to left, with a button to switch. | CHK-105 |
| Q10 | Which analytics event, with which fields? Is `item_count` lines or pieces? | Agent | `order_placed` with `total` and `item_count`, counting pieces. | CHK-104 |
| Q11 | Does the delivery fee change by city? | Developer | No, one fee for now. | Scope: out |

**The gate:** the PO approved the spec on 1 Dec 2026, after it passed the
[ready checklist](../../handouts/ready-checklist.md).
