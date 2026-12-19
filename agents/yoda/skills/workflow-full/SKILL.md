---
name: workflow-full
description: Use only when invoked by `yoda:workflow`, for work that is not skill-only or light.
argument-hint: <ticket-id | plan-path> [step] [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
user-invocable: false
---

# Full dev workflow: implement with tests, review, verify

Steps 3 and 4 of the router's steps; the router's steps 1, 2 and 5 apply as written, plus:

- `$ARGUMENTS` is `<work-item> [step] [finish]`. `[step]`, optional: step 3 stops for the user's
  review after each plan task (see `yoda:execute-plan`).
- Step 1: for a ticket, find the plan in its body or in the file it points to. No plan is fine
  when the task is small and well scoped: the ticket is the spec. If it is neither, stop and ask.
- Step 2: put the ticket ID in the branch name, or derive the name from the plan title. Run the
  baseline tests; if they fail, stop and ask.

3. **Implement.** With a plan, run `yoda:execute-plan` (with `step` if it was given). A small
   ticket with no plan is implemented inline. Either way, work under `yoda:test` and
   `yoda:functional-programming`. If the work item's type is `bug` (the ticket's type), run
   `yoda:debug` first, then fix test-first.
4. **Review and verify.** Review in a clean context: `yoda:execute-plan`'s final review is this
   review; without it, run `yoda:review` on the most capable model over the branch. Then run the
   repo's own test/lint/type-check wrapper.

Report items: which executor ran and why, verification results (paste failures), mutation results
(from `yoda:execute-plan`, or `yoda:test`'s Mutation check for inline work).
