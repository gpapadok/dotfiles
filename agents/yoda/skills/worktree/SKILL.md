---
name: worktree
description: Use when work must be isolated in a git worktree, or a linked worktree must be inspected, left, re-entered or removed.
---

# Worktree

Callers name a section below ("`yoda:worktree` Create"). Shell variables don't survive between Bash calls: write each noted value literally into later
commands.

## State

In the checkout, note its path (`git rev-parse --show-toplevel`), then from `git worktree list`
the main checkout's path (always the first line) and the branch (on the line with the checkout's
path). It is a linked worktree when its path is on a line other than the first. Its path on no line
(e.g. a submodule): not linked, and it is itself the main checkout.

## Create `<name> <branch> [<base>]`

1. Already in a linked worktree (State): never nest one. Use it if it is on `<branch>`; otherwise
   tell the user which branch it is on and ask.
2. `git check-ignore <main>/.claude/worktrees/` prints nothing → not ignored, ask.
3. `git branch -a --list <branch> 'origin/<branch>'` prints something → the branch exists. If the
   user named it, continue it; if you derived the name, ask whether to continue it or pick
   another: `git worktree add <main>/.claude/worktrees/<name> <branch>`, no base. If git refuses
   because it is checked out elsewhere, report where and ask — never `--force`.
4. Otherwise `git worktree add --no-track <main>/.claude/worktrees/<name> -b <branch> <base>`.
   `<base>` defaults to `HEAD`; if `HEAD` is on a branch other than the integration branch (`dev`,
   `main`, `master`, …; unclear → ask) and the caller gave no base, ask which of the two to start
   from.
5. **Enter** it.

## Enter `<path>`

`EnterWorktree` with `path`.

## Leave

The harness refuses `git -C <main>` from a session inside a worktree. If `pwd` is inside the
worktree, call `ExitWorktree` with `action: "keep"`. `pwd` still inside it (the session was
launched there) → report that to the caller; commands on the main checkout must come from the user.

## Remove `<path>`

Only a worktree under `<main>/.claude/worktrees/`, where Create puts them; any other may be the
user's own, so ask first. `git -C <main> worktree remove <path>`. If git refuses because of
uncommitted or untracked files, show them and ask — never `--force`.
