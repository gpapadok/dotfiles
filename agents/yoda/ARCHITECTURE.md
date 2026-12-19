# yoda architecture


Skill-to-skill references (from the check in `AGENTS.md`; `workflow-skill`'s mention of `test` and
`functional-programming` is a negation, and the standalone leaves are omitted):

```mermaid
flowchart TD
  R[workflow]
  R --> F[workflow-full]
  R --> L[workflow-light]
  R --> S[workflow-skill]

  F --> EP[execute-plan]
  R --> CB[wrap-up]
  F ~~~ CB
  S --> WS[write-skill]

  R --> WT[worktree]
  CB --> WT
  F --> CR[review]
  L --> CR
  EP --> CR
  WP[write-plan] --> CR
  WS --> CR
  CR --> RV([reviewer agent])

  F --> DBG[debug]
  EP --> DBG
  F --> T[test]
  EP --> T
  F --> FP[functional-programming]
  EP --> FP
```
