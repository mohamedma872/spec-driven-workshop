# 0 · Basics: the whole idea on one page

## Why a spec?

![Prompt and hope versus spec first](../docs/images/prompt-vs-spec.svg)

An agent that starts from a vague story has to guess, and every guess comes back as rework.
An agent that starts from a spec has nothing to guess. **With agents, writing the spec is the real work. The code is the easy part.**

## The loop

![The spec-driven loop](../docs/images/loop.svg)

| Step | The question it answers | It leaves | Who owns it |
|---|---|---|---|
| 1 · Specify | What do we build, and why? | `spec.md` | Product owner, with the team |
| 2 · Clarify | What would we otherwise guess? | `questions.md` | Everyone asks; the PO answers |
| 3 · Plan | How, in this codebase? | `plan.md` | Tech lead or developer, with the agent |
| 4 · Tasks | In which small steps? | `tasks.md` | Developer, with the agent |
| 5 · Implement | Build one task | code + tests, one commit | The agent builds; a person accepts |
| 6 · Verify | Did we build what the spec says? | `check.md` | QA, with the agent |

The two yellow gates are where **people decide**: the PO approves the spec before any planning,
and a person reads every diff before it is committed.

## The thread

![Follow one requirement from the spec to the check](../docs/images/id-thread.svg)

Every requirement has an ID, like `CHK-103`. The same ID appears in the task, in the commit message,
in the test name and in the check. If you can follow the thread, you can prove the feature is done.

## Words you will see

| Word | Meaning | Example |
|---|---|---|
| **Requirement ID** | A stable name for one requirement. Never reused or renumbered. | `CHK-103` |
| **Requirement line** | One sentence that can become a test. | *While the subtotal is SAR 200.00 or more, the app shall show delivery as "Free".* |
| **Clarify question** | Something you would otherwise guess. Each answer changes the spec. | *Is exactly SAR 200.00 free?* |
| **Task** | One small step: one commit, its own tests, its IDs. | `T2 · CHK-102, CHK-103` |
| **Trace** | Which requirement IDs have tests. | `dart run tool/trace.dart` |
| **Done / Partly / Differs / Missing** | The four results of a check. | `CHK-103 · Done` |

## The worked example

Everything on the next pages comes from one feature that was built this way: **the checkout screen**.

<p align="center">
  <img src="../docs/images/app-checkout-en.png" width="230" alt="The checkout screen in English">
  &nbsp;&nbsp;
  <img src="../docs/images/app-checkout-ar.png" width="230" alt="The checkout screen in Arabic">
</p>

Its whole trail is in [`specs/checkout/`](../specs/checkout/), and `git log` on `main` shows one commit per task.

---
Next: [1 · Specify →](1-specify.md)
