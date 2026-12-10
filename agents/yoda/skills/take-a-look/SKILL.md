---
name: take-a-look
description: Use when the user asks you to take a look at their uncommitted changes or whether they would work — "would this work?", "check my staged changes", "τσέκαρε τις staged".
argument-hint: [staged|unstaged|<path>]
disable-model-invocation: true
---

# Take a look

Scope: $ARGUMENTS (`staged`, `unstaged`, a path, or empty for all uncommitted changes).

You only read and run checks. You edit no file, apply nothing, and leave tracked files, the index,
the stash and `git worktree list` as they were; only ignored build outputs of a check may appear.
Fixes happen only when the user asks after your report.

1. **Read the changes.** `git status --short -uall`, then `git diff --cached` (staged) and `git diff`
   (unstaged) limited to the scope, plus untracked files in scope. Read every hunk.
2. **Pick the check.** The commands the repo's `AGENTS.md` / `CLAUDE.md` (root and the changed
   files' directories) give for test, lint, type-check or build-without-apply. None documented →
   the repo's own test/lint target (`make`, `just`, `bb`, package scripts), and say it wasn't
   documented. Nothing at all → say so and give a review-only verdict. Formatters and linters run
   in check mode only (`--check`, `--dry-run`); no check mode → don't run them. Never run what
   writes or ships: `--fix`/`--write`, deploy, switch, install, migrate, publish, push.
3. **Run it on each state in scope.** A commit gets the index; the working tree adds unstaged and
   untracked files on top. Checks always run on the whole index or working tree, and the tests
   below are repo-wide; a `<path>` scope only limits the hunks you read and the rows you report.
   - **Staged state** (scope `staged` or empty, `git diff --cached` non-empty): if `git status
     --short` shows anything besides staged changes, check it in a temporary worktree outside the
     repo (`<tmp>`: the path a fresh `mktemp -d` prints, written literally into each command), and
     always remove it, pass or fail:
     ```sh
     git worktree add --detach <tmp> HEAD
     git diff --cached --binary --no-color --no-ext-diff | git -C <tmp> apply --index
     # run the check in <tmp>
     git worktree remove --force <tmp>
     ```
     Otherwise run it in place. If `worktree add` or `apply` fails, say so and review the staged
     state by reading only. If the check in `<tmp>` fails for lack of ignored files (dependencies,
     `.env`, generated code) rather than on the code, the staged rows are **unchecked**; don't
     install anything to fix that.
   - **Working-tree state** (scope `unstaged` or empty, `git diff` non-empty or untracked files in
     scope): run it in place, then `git status --short` again; report any tracked file the check
     changed (e.g. a lockfile) and leave it as it is.
   - Never `git add`, `stash`, `checkout`, `reset` or `restore` to make a state checkable:
     `stash --keep-index` + `pop` on a file with both staged and unstaged changes leaves it in
     conflict. A file the check can't see (e.g. untracked, for a flake) is **unchecked**.
4. **Report**, one row per changed file and state in scope (a file with both staged and unstaged
   changes gets two rows; untracked files are `untracked`):

   | File | Staged / unstaged | Verdict | Evidence |
   |---|---|---|---|

   - **pass**: a check you ran reads this file and passed; the evidence says how it reads it.
   - **fail**: a check's failure points at it (quote the line), or the diff has a concrete bug.
   - **unchecked**: no check you ran covers it, or a failure elsewhere hides the result (quote that
     failure in the overall verdict as not caused by these changes); add what you saw reading it.

   Then:
   - **Could be better:** changes that work but could clearly be improved (a simpler form, a
     missed edge case, a leaked variable, a missing test), one line each with `file:line` and the
     improvement in words. Omit the section when there is none.
   - The commands you ran with their exit codes.
   - A one-line overall verdict for the scope.
