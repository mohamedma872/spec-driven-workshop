# Learn spec-driven development

![The spec-driven loop](../docs/images/loop.svg)

Seven short pages, about 25 minutes in total. Each page is one step of the loop, shown on a real feature from this repo:
**the checkout screen**. Every file the lessons mention exists in [`specs/checkout/`](../specs/checkout/), and every
commit is in the history of `main`.

```mermaid
flowchart LR
  B["0 · Basics"]:::muted --> S["1 · Specify"]:::specify --> C["2 · Clarify"]:::clarify --> P["3 · Plan"]:::plan --> T["4 · Tasks"]:::tasks --> I["5 · Implement"]:::implement --> V["6 · Verify"]:::verify --> X["Your turn:<br/>the coupon"]:::gate
  classDef muted fill:#334155,stroke:#94A3B8,color:#fff
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef tasks fill:#0D9488,stroke:#5EEAD4,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
```

| Page | You learn | The real file |
|---|---|---|
| [0 · Basics](0-basics.md) | Why a spec, the loop, and the thread that ties it together | the whole folder |
| [1 · Specify](1-specify.md) | The seven parts of a spec, and how to write lines you can test | [`spec.md`](../specs/checkout/spec.md) |
| [2 · Clarify](2-clarify.md) | Where the gaps hide, and how each answer changes the spec | [`questions.md`](../specs/checkout/questions.md) |
| [3 · Plan](3-plan.md) | How the spec meets this codebase | [`plan.md`](../specs/checkout/plan.md) |
| [4 · Tasks](4-tasks.md) | Small tasks, one commit each | [`tasks.md`](../specs/checkout/tasks.md) |
| [5 · Implement](5-implement.md) | What the agent reads, and who has the last word | the 4 task commits |
| [6 · Verify](6-verify.md) | Done, Partly, Differs or Missing, with proof | [`check.md`](../specs/checkout/check.md) |

Then do it yourself: [the exercises](../exercises/1-find-the-gaps.md).
