# 6 · Verify: check every ID, with proof

![You are here: step 6, Verify](../docs/images/step-6-verify.svg)

## Follow the thread

![Follow one requirement from the spec to the check](../docs/images/id-thread.svg)

## Four possible results

```mermaid
flowchart TD
  Q1{"Is it built?"}:::q -- no --> M["❌ Missing"]:::rose
  Q1 -- yes --> Q2{"Does it do every line<br/>of the requirement?"}:::q
  Q2 -- yes --> D["✅ Done"]:::verify
  Q2 -- some lines --> P["🟡 Partly"]:::warn
  Q2 -- it does something else --> F["🔶 Differs"]:::warn
  classDef q fill:#334155,stroke:#94A3B8,color:#fff
  classDef rose fill:#E11D48,stroke:#FDA4AF,color:#fff
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
  classDef warn fill:#CA8A04,stroke:#FDE68A,color:#fff
```

Every result needs **evidence**: a file and line, or a test name. "Looks fine" is not evidence.

**Differs is not always a bug.** Sometimes the code is right and the spec is out of date. Then the PO decides:
fix the code, or change the spec. The requirement keeps its ID either way.

## Let the tool follow the thread

```text
$ dart run tool/trace.dart

specs/checkout/spec.md
  tested   CHK-101  2 tests   Order lines
  tested   CHK-102  4 tests   Totals
  tested   CHK-103  3 tests   Delivery fee
  tested   CHK-104  2 tests   Place order
  tested   CHK-105  2 tests   Arabic and right to left

5 of 5 requirements have a test.
```

A requirement without a test shows as `MISSING`. On a pull request, CI runs the same check with `--strict`,
so a requirement without a test cannot be merged.

## The check report

| ID | Result | Evidence |
|---|---|---|
| CHK-103 | ✅ Done | `checkout_controller.dart`: `delivery`. Tests: SAR 199.99 pays SAR 15.00; SAR 200.00 is free |
| … | | |

A test proves the code does something. The check proves it does **what the spec says**, line by line. You need both.

## In this repo
- The full report: [`specs/checkout/check.md`](../specs/checkout/check.md)

---
[← 5 · Implement](5-implement.md) · **Your turn:** [the exercises →](../exercises/1-find-the-gaps.md)
