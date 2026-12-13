# 4 · Tasks: small steps, one commit each

![You are here: step 4, Tasks](../docs/images/step-4-tasks.svg)

## The checkout in four tasks

```mermaid
flowchart LR
  T1["T1 · CHK-101<br/>order lines"]:::t --> T2["T2 · CHK-102, CHK-103<br/>totals, VAT, delivery"]:::t --> T3["T3 · CHK-104<br/>place order"]:::t --> T4["T4 · CHK-105<br/>Arabic, right to left"]:::t
  classDef t fill:#0D9488,stroke:#5EEAD4,color:#fff
```

## A good task

| A task … | Why |
|---|---|
| names its requirement IDs | so the thread continues: spec → task → commit → test |
| is one commit | so a person can read the whole diff |
| has its own tests | so "done" is not an opinion |
| fits in one agent run | so the agent never has to hold the whole feature in its head |

## The history reads like the task list

```text
$ git log --oneline --reverse
Start: an empty checkout screen, rules for AI agents, shared code and the trace tool
CHK spec: 11 questions answered, spec approved
CHK plan and tasks (T1 to T4)
CHK-101 order lines (T1)
CHK-102 CHK-103 totals, VAT and delivery (T2)
CHK-104 place order (T3)
CHK-105 Arabic and right to left (T4)
CHK check: 5 of 5 Done
```

## Progress you can see

After each task, the trace shows one more requirement with tests:

```mermaid
---
config:
  themeVariables:
    xyChart:
      plotColorPalette: "#0D9488"
---
xychart-beta
  title "Requirements with tests, after each task"
  x-axis ["spec", "T1", "T2", "T3", "T4"]
  y-axis "of 5" 0 --> 5
  bar [0, 1, 3, 4, 5]
```

## In this repo
- [`specs/checkout/tasks.md`](../specs/checkout/tasks.md)
- Run `git log --oneline` and open any `CHK-…` commit: it changes one task's code and its tests, nothing else.

---
[← 3 · Plan](3-plan.md) · Next: [5 · Implement →](5-implement.md)
