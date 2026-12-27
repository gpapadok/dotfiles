---
name: workflow
description: Use when the user hands over a work item — a ticket (a bead (`br`) ID or an issue tracker key), or an implementation plan with no ticket — and wants it implemented end to end.
argument-hint: <ticket-id | plan-path> [step] [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
---

# Workflow router

Choose one path, invoke it with the Skill tool passing `$ARGUMENTS` unchanged, and state the path
and the criterion that chose it in one line. If the work item is missing, ask for it.

Read the work item first (`br show <id>` resolves → a bead; otherwise the ticket, the plan file
or the plan text in the chat), enough to list the files it would change. Take the first path that
fits:

1. **`yoda:workflow-skill`** — only skill or plugin-agent files change.
<!-- TODO: This needs to become a bit less strict. Small and low risk fixes should
go through light even if they change executable code. Refactors, code cleanups, lint fixes, one liners etc. do not need the full workflow -->
2. **`yoda:workflow-light`** — only if all hold: no executable code changes (markdown, config,
   symlinks), and a small set of files.
3. **`yoda:workflow-full`** — everything else, whenever a criterion above is unclear, and
   whenever the arguments include `step`.

## Steps of every path

After invoking the path, do these steps. Invoking a path authorizes: creating the worktree,
commits on the feature branch and, in a PR mode, pushing that branch and opening the PR. It merges
only locally, through `yoda:wrap-up`, when the `finish` argument or the user's answer in step 5
asks for it. It never pushes to `main`. Rules in the user's global CLAUDE.md take precedence.

`$ARGUMENTS` is `<work-item> [finish]`, `finish` being one of step 5's values; any other value:
ask.

Create a todo per step and do them in order.

<!-- TODO: Remove br references. This plugin should not assume its usage. br specific rules should go inside the br rules that are loaded only in projects with .beads present. -->
<!-- TODO: plan do not need to be commited always. Typically it is needed only on large scale changes, where the plan step happens independently of the implementation. -->
1. **Read the work item.** The read above is the one read of the work item. Plan text from the
   chat is saved to a file in the worktree and committed first, once step 2 has created it. No
   spec → stop and ask; otherwise claim a bead with `br update <id> --claim`.
2. **Isolate.** `yoda:worktree` Create. Never commit on the integration branch.
3. **Implement.** The path skill.
4. **Review and verify.** The path skill; read every check's output before claiming anything.
5. **Finish.** The `finish` argument decides; with none, ask: merge locally, crit review, PR, or
   keep the branch as is. Then stop and hand over.
   - `merge` / `merge:<target-branch>`: `yoda:wrap-up`, with the target as its argument (none:
     the branch the work forked from). Nothing is pushed.
   - `pr` / `pr:<target-branch>`: push the branch and open a PR against the target (`main` for
     `pr`). Conventional Commit title; ticket ID in the body, or the plan file path when there is no
     ticket. Hand over the PR link. If the push or PR creation fails, report it and wait for the
     user.
<!-- TODO: Can we also remove the crit reference? Can we make this argument generic without losing the flexiility? -->
   - `crit`: this argument is the user's explicit request for `crit:crit`. Check `command -v crit`
     first; if it is missing, say so and wait for the user. Nothing pushed or merged. Invoke
     `crit:crit` on the branch's changes and hand over once the review is open.

End with: PR link (or crit review), the path skill's report items, anything skipped or unverified.
