---
name: wrap-up
description: Use when a feature branch's work is done and the user wants it wrapped up — tidied, merged into the integration branch, beads closed, branch and worktree removed.
argument-hint: [target-branch]
---

# Wrap up

Invoking this skill authorizes rewriting unpushed history, a local merge and deleting the merged branch and its worktree.
Pushing and deleting remote branches need the user's explicit request.

Shell variables don't survive between Bash calls: note each value below and write it literally
into later commands.

1. **Check state.** `yoda:worktree` State, in the branch's checkout. Uncommitted changes → stop
   and ask. Then the layout, A when State finds a linked worktree, otherwise B:
   - **A. Worktree:** `<branch>` is in a linked worktree `<path>`; `<main>` is the main checkout.
   - **B. Main checkout:** `<branch>` is checked out in the main checkout, no worktree, whether the
     skill is invoked from there or not; `<main>` and `<path>` are that checkout.
2. **Target branch.** `$ARGUMENTS` if given; otherwise the integration branch the work forked from
   (`dev`, `devel`, `master`, …). Not obvious → ask; a merge into the wrong base is expensive to
   undo. The first entry of `git worktree list --porcelain` is the main checkout; its `branch`
   neither `<branch>` nor the target → stop and ask.
3. **Fixup** (unpushed branches only). `yoda:fixup` with the target. It stopped or reverted → report and stop.
4. **Beads** (repo has `.beads/`): for each bead the branch implemented,
   `br close <id> -r "<what was done, commit>"`, then `br sync --flush-only` and commit `.beads/` on
   the branch.
5. **Bring the target in and verify on the branch.** Unpushed branch: `git rebase <target>`;
   pushed: `git merge <target>`. Conflicts → stop and ask. Run the full suite on the branch;
   failures → stop and show them. The target only ever receives a tested result.
6. **Leave the worktree.** Layout B: `git -C <main> switch <target>`, then step 7.
   Layout A: the harness refuses `git -C <main>` from a session inside a worktree, so
   every command until the merge runs outside `<path>`. `yoda:worktree` Leave; if `pwd`
   is still inside `<path>` → stop and give the user one line to type at the Claude Code prompt, dropping
   `worktree remove` and `branch -d` if step 8 keeps the worktree:
   `!test "$(git -C <main> branch --show-current)" = <target> && git -C <main> merge --ff-only <branch> && git -C <main> worktree remove <path> && git -C <main> branch -d <branch>`.
   Layout A, `pwd` outside `<path>` → `git -C <main> branch --show-current`. A branch other than
   the target checked out → stop and ask; never move the user's checkout. Uncommitted changes there are fine.
7. **Merge.** `git -C <main> merge --ff-only <branch>`. Refused because uncommitted changes there overlap the merge → stop and ask; never stash or carry them. Not fast-forward because the target moved →
   `yoda:worktree` Enter `<path>` (layout B: `git -C <main> switch <branch>`), repeat step 5, then steps 6 and 7.
8. **Clean up.** Layout A: `yoda:worktree` Remove `<path>`, only if it was created for this work;
   otherwise keep it. Both layouts: `git -C <main> branch -d <branch>`.
9. **Push** only on explicit request: `git push origin <target>`, and
   `git push origin --delete <branch>` if it exists on the remote. Rejected → report it; never
   force-push.

Report: merge commit, beads closed, what was deleted, what is left to push.
