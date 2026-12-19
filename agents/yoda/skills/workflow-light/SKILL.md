---
name: workflow-light
description: Use only when invoked by `yoda:workflow`, for small markdown or config changes.
argument-hint: <ticket-id | plan-path> [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
user-invocable: false
---

# Light dev workflow: markdown and config changes, no baseline or mutation

Steps 3 and 4 of the router's steps; the router's steps 1, 2 and 5 apply as written.

3. **Implement** inline, one commit per logical change.
4. **Review and verify.** `yoda:review` on the branch's diff, mid-tier model, low effort.
   Then run the repo's own check for the touched files (`AGENTS.md`/`CLAUDE.md`, else its
   `make`/`just`/package script). No check exists → apply the change with the repo's apply
   command, or report it as unverified.

Report items: review findings and how each was resolved, the check's output.
