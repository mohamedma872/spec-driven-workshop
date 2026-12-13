# specs/: one folder per feature

A feature folder is the feature's whole story. The files appear in the order of the loop,
and each one is written before the code it describes.

```mermaid
flowchart LR
  A["spec.md<br/>what and why"]:::specify --> B["questions.md<br/>what we would have guessed"]:::clarify --> G{{"PO approves"}}:::gate --> C["plan.md<br/>how, here"]:::plan --> D["tasks.md<br/>small steps"]:::tasks --> E["commits<br/>one per task"]:::implement --> F["check.md<br/>every ID, with proof"]:::verify
  classDef specify fill:#7C3AED,stroke:#C4B5FD,color:#fff
  classDef clarify fill:#DB2777,stroke:#F9A8D4,color:#fff
  classDef gate fill:#FACC15,stroke:#CA8A04,color:#1E1B0B
  classDef plan fill:#2563EB,stroke:#93C5FD,color:#fff
  classDef tasks fill:#0D9488,stroke:#5EEAD4,color:#fff
  classDef implement fill:#EA580C,stroke:#FDBA74,color:#fff
  classDef verify fill:#16A34A,stroke:#86EFAC,color:#fff
```

| Folder | State |
|---|---|
| [`checkout/`](checkout/) | **Finished example.** All five files, built in 4 task commits, 5 of 5 requirements checked. Read this first. |
| [`coupon/`](coupon/) | **Your turn.** Empty on `main`; the exercises fill it in. |

`dart run tool/trace.dart` reads every `spec.md` in here and lists each requirement ID with the tests named after it.
