# After the workshop · Finish the feature

![The spec-driven loop](../docs/images/loop.svg)

Take your coupon from one task to the whole feature, the way the checkout was built.

1. Build the remaining tasks one at a time, with prompt 4 in [`demo/prompts.md`](../demo/prompts.md).
   One commit per task; start each message with its IDs: `CPN-105 show "This code is not valid"`.
2. Run `dart run tool/trace.dart` after every task, until every ID shows `tested`.
3. Run prompt 5 and save the answer as `specs/coupon/check.md`.
4. Try every test code in [`docs/api/coupons.md`](../docs/api/coupons.md) on the running app, especially `SLOW` and `OFFLINE`.
   Did your spec say what should happen?
5. Compare with the `solution` branch, one way to build it:

   ```sh
   git fetch origin solution
   git diff pair/<your-names> origin/solution -- specs/coupon/spec.md
   ```

   Where did your spec decide differently? Neither is "the answer". What matters is that each decision is written down.

Want CI to check your work? Fork this repo, push your branch to your fork, and open a pull request there.
CI runs `flutter analyze`, `flutter test` and the trace check with `--strict`.
