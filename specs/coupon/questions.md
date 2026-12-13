# Coupon: questions from Clarify

The approved demo spec still had one open question. Before planning, the agent, the developer and the QA engineer
listed everything else they would otherwise have guessed. Each answer changed the spec.

```mermaid
flowchart LR
  S["Approved demo spec<br/>9 requirements, 1 open question"]:::specify --> Q["8 questions"]:::clarify --> A["8 answers"]:::gate --> SP["spec.md<br/>10 requirements,<br/>2 texts added"]:::specify
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
```

| # | Question | Asked by | Answer | Changed |
|---|---|---|---|---|
| Q1 | Is the discount taken before or after VAT? | The spec (open question) | Prices include VAT. The discount comes off the subtotal, and the VAT line is worked out again from the new total. | CPN-102 |
| Q2 | If the discount takes the subtotal below SAR 200.00, does free delivery stop? | QA | No. Delivery uses the subtotal before the discount. | CPN-102 |
| Q3 | Upper or lower case? Spaces? | Agent | The service ignores case. The app removes spaces at both ends, and shows the code as the service returns it. | CPN-102, CPN-103 |
| Q4 | What does the customer see while we wait? | Agent | A progress indicator on Apply; the field is disabled. | CPN-102 |
| Q5 | Does the error stay while the customer edits the code? | QA | No, it goes away on the first change. | CPN-110 (new) |
| Q6 | What are the labels for the discount line and the applied coupon? | Agent | "Discount" and "Coupon {code} applied", in both languages. | Texts, CPN-103 |
| Q7 | How long can a code be? | Developer | Up to 20 characters. | CPN-101 |
| Q8 | In which unit is `discount_amount`? | Agent | SAR as a number, like `order_placed.total`. | Analytics |

One requirement changed for a reason no one asked about: CPN-102 lost "within 2 seconds".
The app cannot control how fast the service answers; CPN-106 covers a slow answer.
