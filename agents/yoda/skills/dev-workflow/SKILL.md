---
name: dev-workflow
description: Use when the user hands over a work item — a ticket (a bead (`br`) ID or an issue tracker key), or an implementation plan with no ticket — and wants it implemented end to end.
argument-hint: <ticket-id | plan-path> [step] [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
---

# Dev workflow

Orchestrates the `yoda` skills into one workflow. Invoking this skill authorizes: creating the
worktree, commits on the feature branch and, in a PR mode, pushing that branch and opening the PR.
It merges only locally, through `yoda:close-branch`, when the `finish` argument or the user's answer
in step 6 asks for it. It never pushes to `main`. Rules in the user's global CLAUDE.md take precedence
over this skill.

## Arguments

`$ARGUMENTS` is `<work-item> [step] [finish]`. If the work item is missing, ask for it.

- `<work-item>`: ticket ID (bead or issue tracker key) or plan file path (see step 1).
- `[step]`, optional: step 3 stops for the user's review after each plan task (see
  `yoda:execute-plan`). Omitted: no stops between tasks.
- `[finish]`, optional, how the work is handed over (step 6): `merge` / `merge:<target-branch>`,
  `crit`, `pr` / `pr:<target-branch>`. Omitted: step 6 asks. Any other value: ask.

## Steps

Create a todo per step and do them in order.

1. **Read the work item.**
   - Run `br show <id>` first. If it resolves, it is a bead. Otherwise, it is a ticket in the
     project's issue tracker.
   - Plan with no ticket (a file path, or plan text in the chat): the plan is the spec. Plan text
     from the chat is saved to a file in the worktree (step 2) and committed first, so subagents
     can read it and the PR can reference it.
   - For a ticket, find the plan in its body or in the file it points to. No plan is fine when the
     task is small and well scoped: the ticket is the spec. If it is neither, stop and ask.
   - Bead only: after the spec check passes, `br update <id> --claim`.
2. **Isolate.** If already in a linked worktree, use it; never nest one. Otherwise create one with
   `git worktree add .claude/worktrees/<name> -b <branch> HEAD` (check the path is git-ignored
   first) and enter it with `EnterWorktree` (`path`), so it starts from the current HEAD. Put the
   ticket ID in the branch name, or derive the name from the plan title. Run the baseline tests; if
   they fail, stop and ask.
3. **Implement.** With a plan, run `yoda:execute-plan` (with `step` if it was given); it chooses
   inline or subagent-per-task execution and says why. A small ticket with no plan is implemented inline. Either way, work
   under `yoda:testing` and `yoda:functional-programming`. If the work item's type is `bug` (the
   ticket's type), run `yoda:debugging` first, then fix test-first.
4. **Review in a clean context.** `yoda:execute-plan`'s final review is this review. Without it, dispatch
   a fresh `yoda:reviewer` on the most capable model with `yoda:execute-plan`'s
   `reviewer-prompt.md` over the branch. Check every finding against the code before acting on it;
   push back on wrong ones with evidence.
5. **Verify.** Run the repo's own test/lint/type-check wrapper and read the output before claiming
   anything.
6. **Finish.** The `finish` argument decides; with none, ask: merge locally, crit review, PR, or
   keep the branch as is. Then stop and hand over.
   - `merge` / `merge:<target-branch>`: `yoda:close-branch`, with the target as its argument (none:
     the branch the work forked from). Nothing is pushed.
   - `pr` / `pr:<target-branch>`: push the branch and open a PR against the target (`main` for
     `pr`). Conventional Commit title; ticket ID in the body, or the plan file path when there is no
     ticket. Hand over the PR link. If the push or PR creation fails, report it and wait for the
     user.
   - `crit`: this argument is the user's explicit request for `crit:crit`. Check `command -v crit`
     first; if it is missing, say so and wait for the user. Nothing pushed or merged. Invoke
     `crit:crit` on the branch's changes and hand over once the review is open.

## Reporting

End with: PR link (or crit review), which executor ran and why, verification results (paste
failures), mutation results (from `yoda:execute-plan`, or `yoda:testing`'s Mutation check for
inline work), anything skipped or unverified.
