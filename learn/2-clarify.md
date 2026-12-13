# 2 · Clarify: find what you would otherwise guess

![You are here: step 2, Clarify](../docs/images/step-2-clarify.svg)

## Where the gaps hide

The checkout story was two lines long. These are the questions the team and the agent asked:

```mermaid
mindmap
  root((Checkout story))
    Happy path
      Which totals do we show?
      What does Place order do now?
    Errors
      What if they tap twice?
    Texts
      The exact words?
      Arabic, right to left?
    Data
      Is VAT inside the prices?
      How is VAT rounded?
      Free delivery from when?
      Is 200.00 itself free?
    Analytics
      Which event?
      Lines or pieces?
```

Look in the same five places on every story: **happy path, errors, texts, data, analytics**.

## One question, one change

```mermaid
flowchart LR
  Q["Q5 · QA asks<br/>Is exactly SAR 200.00 free?<br/>Before or after delivery?"]:::clarify --> A["PO answers<br/>200.00 or more,<br/>on the subtotal"]:::gate --> R["CHK-103 gets a line<br/>While the subtotal is SAR 200.00<br/>or more, show delivery as Free"]:::specify --> T["A test for the boundary<br/>CHK-103 delivery is free<br/>from SAR 200.00"]:::implement
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
```

An answer that stays in a chat is lost. An answer written into the spec becomes a requirement line, and then a test.

## Let the agent ask too

Before any code, ask the agent for questions, not code (prompt 1 in [`demo/prompts.md`](../demo/prompts.md)).
For the checkout, the agent asked 5 of the 11 questions, for example:

```text
Data
- Is VAT added on top of the prices, or already inside them?
- How should the VAT amount be rounded?
Texts
- How should amounts be written in English and in Arabic?
Analytics
- Is item_count the number of lines or the number of pieces?
```

An agent that lists its questions first is an agent that would otherwise have guessed the answers.

## The gate: the PO approves

```mermaid
flowchart LR
  D["Draft spec"]:::specify --> Q["Questions answered"]:::clarify --> C{"Ready checklist:<br/>all 8 true?"}:::gate
  C -- yes --> OK["PO approves<br/>planning can start"]:::verify
  C -- no --> Q
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
```

The eight checks are in [`handouts/ready-checklist.md`](../handouts/ready-checklist.md).

## In this repo
- All 11 questions, who asked, the answer, and the requirement it changed: [`specs/checkout/questions.md`](../specs/checkout/questions.md)

---
[← 1 · Specify](1-specify.md) · Next: [3 · Plan →](3-plan.md)
