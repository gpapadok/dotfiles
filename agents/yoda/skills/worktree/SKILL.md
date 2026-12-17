---
name: worktree
description: Use when work must be isolated in a git worktree, or a linked worktree must be inspected, left, re-entered or removed.
---

# Worktree

Callers name a section below ("`yoda:worktree` Create"). Shell variables don't survive between Bash calls: write each noted value literally into later
commands.

## State

In the checkout, note the branch (`git branch --show-current`), its path
(`git rev-parse --show-toplevel`) and the main checkout's path (the parent of
`git rev-parse --path-format=absolute --git-common-dir`). It is a linked worktree when
`git rev-parse --path-format=absolute --git-dir` differs from the `--git-common-dir` output.

## Create `<name> <branch>`

Already in a linked worktree: use it, never nest one. Otherwise check
`.claude/worktrees/` is git-ignored (`git check-ignore`), run
`git worktree add .claude/worktrees/<name> -b <branch> HEAD`, then **Enter** it, so it starts
from the current HEAD.

## Enter `<path>`

`EnterWorktree` with `path`.

## Leave

The harness refuses `git -C <main>` from a session inside a worktree. If `pwd` is inside the
worktree, call `ExitWorktree` with `action: "keep"`. `pwd` still inside it (the session was
launched there) → report that to the caller; commands on the main checkout must come from the user.

## Remove `<path>`

Only a worktree under `.claude/worktrees/`, `.worktrees/` or `worktrees/`:
`git -C <main> worktree remove <path>`. If git refuses because of uncommitted or untracked
files, show them and ask — never `--force`.
