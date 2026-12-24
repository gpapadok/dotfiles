---
name: memory-cleanup
description: Review every project's auto memory and propose what to delete, promote or keep.
disable-model-invocation: true
---

# Memory cleanup

Scope: the auto memory of every project.

Check each memory against the global instructions and its own project's instructions, code and git history. Propose one, with a short reason:

- **delete**: stale, wrong, duplicate, or already covered by instructions, code or git history
- **promote**: a lasting preference or correction; give the exact text and target file (global or project), then delete the memory
- **keep**

Change nothing until I approve. Then apply, updating each `MEMORY.md`.
