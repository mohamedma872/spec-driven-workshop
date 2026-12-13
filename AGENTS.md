# Rules for AI coding agents in this repo

This is a practice app for spec-driven development. Build from the spec, never from guesses.

## Where things are
Each feature has a folder in `specs/`, and the files appear in this order:

| File | Step | What it holds |
|---|---|---|
| `specs/<feature>/spec.md` | Specify | What and why, with requirement IDs (for example `CHK-103`). This is the contract. |
| `specs/<feature>/questions.md` | Clarify | Every question asked, its answer, and the requirement it changed. |
| `specs/<feature>/plan.md` | Plan | How, in this codebase: files, state, rules, texts, risks. |
| `specs/<feature>/tasks.md` | Tasks | Small tasks in order, each naming its requirement IDs. |
| `specs/<feature>/check.md` | Verify | Each ID marked Done, Partly, Differs or Missing, with evidence. |

`specs/checkout/` is a finished example: read it to see what each file looks like.

## Before you write code
- Read the feature's `spec.md`. If it does not answer something you need, stop and ask. Do not guess.
  Say which question should go into `questions.md`.
- Work on one task from `tasks.md` at a time, and stop when its tests pass.

## How the code is organised
- `lib/src/<feature>/`: one folder per feature.
  - `<feature>_controller.dart`: a `ChangeNotifier` with the state and every rule. No widgets.
  - `<feature>_screen.dart`: draws what the controller says. No rules.
- `lib/src/coupons/coupon_api.dart`: the coupon service (contract in `docs/api/coupons.md`).
  Do not change `CouponApi` or `FakeCouponApi`.
- `lib/src/l10n/app_strings.dart`: every text the customer sees, in English and Arabic,
  with the exact words from the spec's Texts table.
- `lib/src/shared/money.dart`: money is `Money`, in whole halalas. Never use a double for money.
- `lib/src/shared/analytics.dart`: event and field names come only from the spec's Analytics table.
  Never send a code the customer typed, or any personal data.
- Do not add packages.

## Tests
- Every test name starts with the requirement ID it proves:
  `test('CHK-103 delivery is free from SAR 200.00', ...)`. A test may name more than one ID.
- Rules go in controller tests (`test/<feature>/<feature>_controller_test.dart`).
  What the customer sees goes in widget tests (`test/<feature>/<feature>_screen_test.dart`).
- Use the helpers in `test/support/fakes.dart`: `RecordingAnalytics`, `StubCouponApi`, `pumpShop`, `textIn`.
- Before you finish, run all three and make sure they pass:
  `flutter analyze`, `flutter test`, `dart run tool/trace.dart`.

## Commits
- One task per commit. Start the message with the IDs it covers: `CHK-103 free delivery from SAR 200.00`.
