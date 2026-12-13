# Exercise 3 · Plan, then build one task

![You are here: step 5, Implement](../docs/images/step-5-implement.svg)

**In pairs, 15 minutes, one laptop.** The same steps you saw in the live demo.

```mermaid
flowchart LR
  P1["Prompt 1<br/>Clarify<br/>questions, no code"]:::clarify --> P2["Prompt 2<br/>Plan<br/>plan.md"]:::plan --> P3["Prompt 3<br/>Tasks<br/>tasks.md"]:::tasks --> P4["Prompt 4<br/>Build T1 only"]:::implement --> G{{"You read<br/>the diff"}}:::gate --> P5["Prompt 5<br/>Check every ID"]:::verify
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef tasks fill:#0D9488,stroke:#5EEAD4,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
```

1. Start your own branch and commit your spec:

   ```sh
   git switch -c pair/<your-names>
   git add specs/coupon && git commit -m "CPN spec"
   ```

2. Open your AI coding agent in this folder. It reads the project rules in [`AGENTS.md`](../AGENTS.md).
3. Paste the prompts from [`demo/prompts.md`](../demo/prompts.md), one at a time, in order.
4. **Read the diff yourself** before you accept it.
5. Run the checks:

   ```sh
   flutter test
   dart run tool/trace.dart
   ```

   One ID now shows `tested`. The ones still `MISSING` are the work left.

| Rule | Because |
|---|---|
| One task per run | So the diff stays small enough to read. |
| If the agent has to guess, stop and fix the spec | The spec is what the next run reads. |
| A person reads every diff | The agent proposes; a person accepts. |

---
[← Exercise 2](2-write-the-spec.md) · After the workshop: [Finish the feature →](4-finish-at-home.md)
