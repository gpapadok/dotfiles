---
name: fixup
description: Use when a branch's unpushed commits should be tidied — small commits that only fix an earlier commit folded into it — without merging or closing the branch.
argument-hint: [target-branch]
---

# Fixup

Invoking this skill authorizes rewriting the current branch's unpushed history.

Shell variables don't persist across Bash calls: write noted values literally into later commands.

1. **Check state.** `yoda:worktree` State, in the branch's own checkout. `git status --porcelain`
   non-empty → stop and ask.
2. **Base.** Target = `$ARGUMENTS` if given; otherwise the branch the work forked from; unclear → ask. Note `git rev-parse HEAD` as OLD_HEAD and
   `git merge-base <target> HEAD` as BASE. `git branch -r --contains` the first commit after BASE
   lists any branch → it is pushed: stop and ask. No commits after BASE, or `git rev-list --merges
   <BASE>..HEAD` non-empty → report and stop.
3. **Fold.** A small commit that only fixes the commit right before it goes into that commit;
   commits that touch several earlier ones stay. Without `rebase -i`:
   `git reset --hard <BASE>`, then per group `git cherry-pick -n <feat> <fix>… && git commit -C <feat>`,
   plain `cherry-pick` for the rest. A conflict → `git cherry-pick --abort`, `git reset --hard <OLD_HEAD>`, report.
4. **Verify.** `git diff <OLD_HEAD> HEAD` must be empty; if it isn't, `git reset --hard <OLD_HEAD>` and report.

Report: which commits were folded.
