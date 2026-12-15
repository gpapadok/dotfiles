---
name: write-plan
description: Use when there is an agreed spec or set of requirements for a multi-step change and it needs an implementation plan before code is written.
---

# Write plan

Write for an engineer who knows the language but not this codebase or spec. The plan holds the
decisions they can't make alone: which files, names and signatures, the spec's exact values, and
which tests prove each task. Nothing else.

**Missing context → no plan.** If the spec leaves business rules, a data or API shape, or the
expected behavior open, return the open questions instead of a plan. A guess written as a
decision looks settled to the implementer.

**External APIs:** a step that relies on how a third-party API or SDK behaves cites current docs or
an existing call in the repo. With neither, ask; memory of an API is not evidence.

Save it where the repo or user says; otherwise `docs/plans/YYYY-MM-DD-<feature>.md`.

**Header:** goal (one sentence), approach (2-3 sentences), spec path, and **Global constraints**:
version floors, naming, platform requirements, one line each, values copied verbatim from the
spec.

**Files:** list the files to create or modify and each one's responsibility, following the repo's
existing patterns.

**Tasks:** each is the smallest unit with its own test cycle that a reviewer could accept or reject
on its own. Fold setup, config and docs into the task that needs them. No time estimates: size is
what a task touches.

````markdown
### Task N: <name>

Files: Create `path` · Modify `path:12-40` · Test `path`
Interfaces: Consumes <exact signatures from earlier tasks> · Produces <exact signatures later tasks use>

- [ ] Write failing test `test_name` (assertions as code, with the spec's values)
- [ ] Run `<cmd>`. Expected: FAIL with <message>
- [ ] Implement `name(params) -> Return` in `path`
- [ ] Run `<cmd>`. Expected: PASS
- [ ] Commit `type(scope): description`
````

A step is done when the implementer can write exactly one reasonable thing from it. Add a line on
approach only when the signature and test leave a choice, and a function body only when they don't
determine it. A plan longer than the code it describes is a transcript; "TBD", "handle edge cases"
or "add validation" are gaps.

**Self-review before handing over:**
1. Every spec requirement maps to a task.
2. Names, types and signatures match across tasks.
3. Inputs the spec implies but no test exercises (empty, malformed, concurrent, …) get a test in
   the task that owns the code.
4. Mostly code blocks → replace bodies with signatures and assertions.
5. Assume the plan is wrong: what breaks? Check auth, payments, background jobs, caching,
   migrations and analytics. Each one a task touches gets a test, or a stated reason it can't
   break.

**Clean-context review:** dispatch a fresh `yoda:reviewer` with the plan and spec paths and these
criteria: every spec requirement has a task; an engineer new to the codebase could do each step
without guessing; names and signatures agree across tasks; the files and patterns named exist in
the repo. Don't pass your own view of the plan. Check each finding against the spec and the code,
fix the real ones, and push back on the rest with evidence.

Ask the user to review the plan, listing the reviewer findings you rejected and why. Don't implement before they approve it.
