---
name: workflow-light
description: Use only when invoked by `yoda:workflow`, for small markdown or config changes.
argument-hint: <ticket-id | plan-path> [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
---

# Light dev workflow: markdown and config changes, no baseline or mutation

Invoking this skill authorizes: creating the worktree, commits on the feature branch and, in a PR
mode, pushing that branch and opening the PR. It merges only locally, through
`yoda:wrap-up`, when the `finish` argument or the user's answer in step 5 asks for it. It
never pushes to `main`. Rules in the user's global CLAUDE.md take precedence over this skill.

`$ARGUMENTS` is `<work-item> [finish]`: `merge` / `merge:<target-branch>`, `crit`,
`pr` / `pr:<target-branch>`. Omitted: step 5 asks. Any other value: ask.

Create a todo per step and do them in order.

1. **Read the work item.** `br show <id>` resolves → a bead; otherwise a ticket in the project's
   issue tracker, or a plan (file path, or chat text saved to a file in the worktree and
   committed first, once step 2 has created it). No spec → stop and ask; otherwise claim a bead
   with `br update <id> --claim`.
2. **Isolate.** `yoda:worktree` Create. Never commit on the integration branch. No baseline tests.
3. **Implement** inline, one commit per logical change.
4. **Review and verify.** `yoda:review` on the branch's diff, mid-tier model, low effort.
   Then run the repo's own check for the touched files (`AGENTS.md`/`CLAUDE.md`, else its
   `make`/`just`/package script) and read the output before claiming anything. No check exists → apply the change with the repo's
   apply command, or report it as unverified.
5. **Finish.** The `finish` argument decides; with none, ask: merge locally, crit review, PR, or
   keep the branch as is. Then stop and hand over.
   - `merge` / `merge:<target-branch>`: `yoda:wrap-up`, with the target as its argument (none:
     the branch the work forked from). Nothing is pushed.
   - `pr` / `pr:<target-branch>`: push the branch and open a PR against the target (`main` for
     `pr`). Conventional Commit title; ticket ID in the body, or the plan file path when there is no
     ticket. Hand over the PR link. If the push or PR creation fails, report it and wait for the
     user.
   - `crit`: this argument is the user's explicit request for `crit:crit`. Check `command -v crit`
     first; if it is missing, say so and wait for the user. Nothing pushed or merged. Invoke
     `crit:crit` on the branch's changes and hand over once the review is open.

End with: PR link (or crit review), review findings and how each was resolved, the check's output,
anything skipped or unverified.
