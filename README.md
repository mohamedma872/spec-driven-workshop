# Spec-driven development, hands-on

**AI agents are fast. A spec makes them right.**

A small Flutter shop for learning spec-driven development by doing it. You write the spec, an AI agent builds from it,
and you check the result, requirement by requirement.

![The spec-driven loop](docs/images/loop.svg)

## Start here

```mermaid
flowchart LR
  L["1 · Learn<br/>7 visual lessons<br/>25 min"]:::plan --> W["2 · Watch<br/>the live demo<br/>10 min"]:::implement --> D["3 · Do<br/>3 exercises in pairs<br/>50 min"]:::gate --> H["4 · At home<br/>finish the coupon"]:::verify
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
```

| | Open | You get |
|---|---|---|
| **1 · Learn** | [learn/](learn/README.md) | The loop, one step per page, shown on a real feature |
| **2 · Watch** | the `demo` branch | An agent going from an approved spec to checked code |
| **3 · Do** | [exercises/](exercises/1-find-the-gaps.md) | Your own coupon spec, with one task built from it |
| **4 · At home** | [finish the feature](exercises/4-finish-at-home.md) | The whole coupon, every requirement tested |

## The worked example: checkout

The checkout screen was built exactly the way the lessons teach. Its whole trail is in [`specs/checkout/`](specs/checkout/):

```mermaid
flowchart LR
  A["spec.md<br/>5 requirements"]:::specify --> B["questions.md<br/>11 answered"]:::clarify --> C["plan.md<br/>files, rules, risks"]:::plan --> D["tasks.md<br/>T1 to T4"]:::tasks --> E["4 commits<br/>one per task"]:::implement --> F["check.md<br/>5 of 5 Done"]:::verify
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef tasks fill:#0D9488,stroke:#5EEAD4,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
```

<p align="center">
  <img src="docs/images/app-checkout-en.png" width="230" alt="The finished checkout in English">
  &nbsp;&nbsp;
  <img src="docs/images/app-checkout-ar.png" width="230" alt="The finished checkout in Arabic">
  &nbsp;&nbsp;&nbsp;&nbsp;
  <img src="docs/images/app-coupon-applied.png" width="230" alt="The coupon you will build">
</p>
<p align="center"><b>The worked example</b> in English and Arabic &nbsp;·&nbsp; <b>What you will build</b>: a coupon</p>

## Branches

```mermaid
gitGraph
  commit id: "start"
  commit id: "CHK spec"
  commit id: "CHK plan"
  commit id: "CHK-101"
  commit id: "CHK-102 103"
  commit id: "CHK-104"
  commit id: "CHK-105"
  commit id: "CHK check"
  commit id: "learn"
  branch demo
  commit id: "CPN spec"
  branch solution
  commit id: "CPN questions"
  commit id: "CPN plan"
  commit id: "CPN-101"
  commit id: "CPN-102 103 107"
  commit id: "CPN-104 105 110"
  commit id: "CPN-106"
  commit id: "CPN-108"
  commit id: "CPN-109"
  commit id: "CPN check"
```

| Branch | What it is |
|---|---|
| `main` | The starting point: the checkout example, the lessons and the exercises. Work on your own branch: `git switch -c pair/<your-names>`. |
| `demo` | Adds `specs/coupon/spec.md`, the approved coupon spec for the live demo. |
| `solution` | One way to build the coupon, one commit per task. Please open it only after the workshop. |

## Set up (10 minutes)

One laptop per pair is enough.

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (stable) and check it with `flutter --version`.
2. Clone the repo and run the tests:

   ```sh
   git clone https://github.com/mohamedma872/spec-driven-workshop.git
   cd spec-driven-workshop
   flutter pub get
   flutter test
   ```

   You should see `All tests passed!`.
3. Run the app with `flutter run -d chrome`, or on any simulator or emulator.
4. Have an AI coding agent ready: any agent that can read and edit the files in this folder.

## Commands

```sh
flutter test                         # run every test
flutter analyze                      # static checks
dart run tool/trace.dart             # each requirement ID, and the tests named after it
dart run tool/trace.dart --markdown  # the same, as a table for check.md
dart run tool/trace.dart --strict    # fail if a requirement has no test (CI does this on pull requests)
```

## What is where

```text
specs/          one folder per feature: spec, questions, plan, tasks, check
  checkout/     the finished example — start here
  coupon/       your turn
learn/          the lessons, one step per page
exercises/      the three workshop exercises, and one for home
handouts/       templates for the spec and the questions, and the ready checklist
demo/prompts.md the five prompts for the agent
AGENTS.md       the project rules every coding agent reads (CLAUDE.md points to it)
docs/api/       the coupon service the app calls, with test codes
lib/  test/     the app and its tests; every test name starts with a requirement ID
tool/trace.dart follows each ID from the spec to its tests
```

Everything here is made up: the shop, the products and the coupon codes.
