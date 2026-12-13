# Prompts for the live demo and exercise 3

Paste them into any AI coding agent, in this folder, one at a time, in order.
The spec is `specs/coupon/spec.md`: in the live demo it is the approved spec on the `demo` branch;
in exercise 3 it is the spec your pair wrote.

```mermaid
flowchart LR
  P1["1 · Clarify"]:::clarify --> P2["2 · Plan"]:::plan --> P3["3 · Tasks"]:::tasks --> P4["4 · Build one task"]:::implement --> P5["5 · Verify"]:::verify
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef tasks fill:#0D9488,stroke:#5EEAD4,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
```

## 1. Clarify (no code)
```text
Read specs/coupon/spec.md and AGENTS.md. List every question you would need answered to build it
without guessing. Group them: happy path, errors, texts, data, analytics. Do not write code.
```
Answer them, and write the answers into `specs/coupon/questions.md` and the spec.

## 2. Plan (no code)
```text
Read specs/coupon/spec.md, specs/coupon/questions.md and specs/checkout/plan.md as an example.
Write specs/coupon/plan.md: the files you will touch, the coupon service calls, the state, the rules,
the texts and the risks. Name the requirement IDs each part covers. Do not write code yet.
```

## 3. Tasks
```text
Split specs/coupon/plan.md into small tasks in specs/coupon/tasks.md, in order: T1, T2, T3 and so on.
Each task is one commit, has its own tests, and names its requirement IDs.
```

## 4. Build one task
```text
Implement the first task in specs/coupon/tasks.md that is not done yet, and only that task.
Its test names must start with its requirement IDs. Run flutter test and stop when the tests pass.
Mark the task as done in specs/coupon/tasks.md. Do not start another task.
```

## 5. Verify
```text
Check the code against every requirement in specs/coupon/spec.md. For each ID, answer Done, Partly,
Differs or Missing, with one line of evidence (a file and line, or a test name). Do not change any code.
```
