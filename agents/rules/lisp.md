---
paths:
  - "**/*.el"
  - "**/*.lisp"
  - "**/*.clj"
  - "**/*.cljs"
  - "**/*.cljc"
  - "**/*.fnl"
  - "**/*.scm"
  - "**/*.rkt"
---

# Lisp files

- Never delegate edits in these files to a Haiku-class or other low-power subagent: it leaves unbalanced parentheses. Use Sonnet or stronger.
- Verify paren balance after each edit.
- Reviews of these files run on Opus.
