---
name: execute-plan
description: Use when executing an approved implementation plan task by task, inline or with a subagent per task.
---

# Execute plan

Execute the plan as written, without checking in between tasks. Stop and ask only for: an
irreversible or destructive operation, a security-sensitive action, a side effect outside the
branch (merge, push to a shared branch, publish), or a plan so broken that every path is a guess.

## Setup

- Read the plan and its spec once; where they conflict, the spec wins. One todo per task.
- Progress lives in the plan file: tick each step's checkbox in the commit that completes it.
  After compaction, trust the ticks and `git log` over your memory; never redo a ticked task.
- Before Task 1, record PLAN_BASE in the plan file: the literal SHA from `git rev-parse HEAD`.
  Simplify, Mutation test and Final review run over `<PLAN_BASE>..HEAD`. Resuming with ticked
  tasks, read it from the plan file; never derive it from a branch name.
- Before Task 1, check every task's Consumes against the earlier task's Produces and resolve
  mismatches against the spec.
- Choose the mode and state it in one line:
  - **Inline**: few, sequential or tightly coupled tasks.
  - **Subagent per task**: several independent tasks, or a plan long enough that its last tasks
    would run on a compacted context.

## Per task

1. Re-read the task's text; your memory of it is a summary. Note the SHA from `git rev-parse HEAD`
   as the task's BASE, and write that literal SHA into later commands and prompts: shell variables
   don't survive between Bash calls, and an empty BASE turns the diff into `..HEAD`, which is empty.
2. Implement it under `yoda:testing` and `yoda:functional-programming`, comparing every
   `Expected:` line against real output.
   - Code is wrong → `yoda:debugging`.
   - Plan is wrong → make the smallest change that satisfies the spec and append
     `Ruling: <what you decided> — <why> — <cost if wrong>` to a **Rulings** section in the plan.
3. Commit as the plan says.
4. Only with `step`: after the commit (subagent mode: after the task's review is resolved), stop.
   Report what the task changed and its test result, then end your turn; the next task starts
   only after the user replies. This is the one stop the first paragraph's "without checking in"
   does not cover.

**Subagent mode,** in addition:
- Dispatch prompt: where the task fits (one line); "read Task N in `<plan path>`, it is your
  requirements"; "invoke `yoda:functional-programming` and `yoda:testing` first"; interfaces and
  rulings from earlier tasks it touches; the report contract: status
  (DONE / DONE_WITH_CONCERNS / NEEDS_CONTEXT / BLOCKED), commits, one-line test result, mutations
  run and the test that caught each, concerns. No session history. It must not spawn subagents,
  and should report BLOCKED rather than guess on an architectural choice.
- Set the model explicitly: complete spec in 1-2 files → cheapest; multi-file integration →
  mid-tier; design judgment → most capable. Mid-tier is the floor for reviewers and for tasks
  described only in prose; cheap models take more turns on multi-step work.
- One implementer at a time; they share the working tree.
- On DONE, read `git diff <BASE>..HEAD` yourself; a success report is not evidence. Then a fresh
  `yoda:reviewer` on a mid-tier model with [reviewer-prompt.md](reviewer-prompt.md) on
  `<BASE>..HEAD` (never `HEAD~1`) against the task text. Critical or Important findings go back
  to the same implementer; after 3 rounds, rule on what's left and log it.

## Simplify

When every task is ticked, run `simplify` on `<PLAN_BASE>..HEAD`. It applies its
fixes to the working tree: read `git diff`, keep only the changes you judge high value, undo the
rest, run the full suite, and commit. List what you undid in the report.

## Mutation test

After Simplify, mutation-test `<PLAN_BASE>..HEAD`. If the project has a mutation
tool, run it scoped to the changed files; don't add one. Otherwise, run `yoda:testing`'s
Mutation check over every important behavior in the diff, applying each listed mutation for real,
not only the riskiest. A surviving mutant may get a stated reason it can't matter (equivalent, or
behavior nothing relies on) instead of a test. Finish with only the new tests in `git diff`, the
full suite green, and commit.

## Final review

After the mutation test, dispatch one fresh `yoda:reviewer` on the most capable model with
[reviewer-prompt.md](reviewer-prompt.md) over `<PLAN_BASE>..HEAD`, with the plan,
spec, Rulings and the mutation results. Re-grade each finding by what a user would get if it
shipped, not by whether the spec mentions the case. Fix Critical and Important in one pass, each
with a failing test first, then the full suite green. List Minor findings; don't fix them.

## Report

Rulings you made (with cost if wrong), simplify changes you undid, mutation results (mutants run,
killed, each survivor and how it was resolved), deferred minor findings,
final test results, and the 1–3 riskiest spots in the diff for the user to read first.
