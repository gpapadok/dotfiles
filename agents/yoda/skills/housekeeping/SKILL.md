---
name: housekeeping
description: Use when the user asks to clean up a repo — delete local branches and their worktrees already merged into main/master or a branch they name.
argument-hint: [target-branch]
disable-model-invocation: true
---

# Housekeeping

## Merged branches

1. **Target.** `$ARGUMENTS` if given, otherwise `main` or `master` (both exist → ask). If the
   repo has a remote, `git fetch --prune` and use `origin/<target>` as `<target>` below.
2. **Candidates.** Local branches except the target, `main`, `master`, `dev`, `devel`, and the
   branches checked out in the main checkout and the current one. A candidate is merged when:
   - **merged/rebased:** `git cherry <target> <branch>` prints no `+` line, or
   - **squashed:** `git cherry <target> $(git commit-tree "<branch>^{tree}" -p $(git merge-base <target> <branch>) -m _)`
     prints a `-` line.
3. **Confirm.** Show a table: branch, which check matched, worktree path (`git worktree list`).
   Delete nothing until the user confirms; they may drop rows.
4. **Delete.** Worktree first: `git worktree remove <path>`; if git refuses because of uncommitted
   or untracked files, show them and skip that branch, never `--force`. Then `git branch -D`.
5. **Remote** branches only on explicit request: `git push origin --delete <branch>`.
