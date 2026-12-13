# 5 · Implement: one task, one run, one person who decides

![You are here: step 5, Implement](../docs/images/step-5-implement.svg)

## What the agent reads

![The context an agent reads, and the person gate](../docs/images/context-stack.svg)

`AGENTS.md` holds the rules for this repo: where code goes, money in whole halalas, every text in two languages,
and every test named after its requirement ID. Agents read it on every run.

## One task, start to finish

```mermaid
sequenceDiagram
  actor You
  participant Agent
  participant Tests as flutter test
  You->>Agent: Build T2 only (prompt 4)
  Agent->>Agent: Read AGENTS.md, spec.md, plan.md, T2
  Agent->>Tests: Write the tests first:<br/>"CHK-103 delivery is free from SAR 200.00"
  Agent->>Agent: Write the code
  Agent->>Tests: Run every test
  Tests-->>Agent: All pass
  Agent-->>You: The diff and the test results
  Note over You: Read every line of the diff
  You->>Agent: Accept
  Agent->>Agent: Commit "CHK-102 CHK-103 totals, VAT and delivery (T2)"
```

## The ID goes into the test name

```dart
test('CHK-103 delivery is free from SAR 200.00', () {
  expect(checkoutFor(cartOf(const Money.sar(200))).delivery, Money.zero);
  expect(checkoutFor(demoCart).delivery, Money.zero);
});
```

That one habit is what lets `tool/trace.dart` connect every requirement to its proof.

## Three rules

| Rule | Because |
|---|---|
| **One task per run** | A small diff is a diff someone actually reads. |
| **If the agent guesses, fix the spec** | The next run, and the next agent, will read the spec, not your chat. |
| **A person reads every diff** | The agent proposes. A person accepts. |

## In this repo
- The four task commits on `main`: `git log --oneline --grep CHK-1`
- The rules: [`AGENTS.md`](../AGENTS.md)
- The prompts: [`demo/prompts.md`](../demo/prompts.md)

---
[← 4 · Tasks](4-tasks.md) · Next: [6 · Verify →](6-verify.md)
