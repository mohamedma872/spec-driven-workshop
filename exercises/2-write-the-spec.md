# Exercise 2 · Write the spec

![You are here: step 1, Specify](../docs/images/step-1-specify.svg)

**In pairs, 20 minutes.** Turn your questions and the product owner's answers into a spec.

```mermaid
flowchart LR
  Q["questions.md<br/>your answers"]:::clarify --> S["spec.md<br/>6 to 8 requirements"]:::specify --> X["Swap with<br/>the next pair"]:::gate --> T["They write one<br/>test name per line"]:::implement
  T -- "a line they cannot test" --> S
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
```

1. Copy the template:

   ```sh
   cp handouts/spec-template.md specs/coupon/spec.md
   ```

2. Write **6 to 8 requirements**, `CPN-101`, `CPN-102` and so on. Each has an ID, a short name, and one or two lines
   that use the sentence patterns (When, If-then, While, Where). See [lesson 1](../learn/1-specify.md).
3. Cover the happy path, two error cases, the Arabic text and one analytics event.
4. **After 10 minutes, swap with the next pair.** Write one test name for each of their lines, for example
   `CPN-1xx shows the discount and the new total`. A line you cannot turn into a test goes back to its authors.
5. Fix what came back. Then check your spec with [`handouts/ready-checklist.md`](../handouts/ready-checklist.md).

| ❌ Cannot be tested | ✅ Can be tested |
|---|---|
| Delivery should be free for big orders. | While the subtotal is SAR 200.00 or more, the app shall show delivery as "Free". |
| The app should handle errors properly. | If the request fails, then the app shall show "&lt;exact text&gt;" and keep the old total. |

Run `dart run tool/trace.dart`: your new IDs appear as `MISSING`. Nothing is built yet, and that is the point.

---
[← Exercise 1](1-find-the-gaps.md) · Next: [Exercise 3 · Plan, then build one task →](3-plan-and-build.md)
