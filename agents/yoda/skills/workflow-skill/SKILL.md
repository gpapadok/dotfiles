---
name: workflow-skill
description: Use only when invoked by `yoda:workflow`, for work that only creates or changes skills.
argument-hint: <ticket-id | plan-path> [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
user-invocable: false
---

# Skill dev workflow: create or change skills with baselines and micro-tests

Steps 3 and 4 of the router's steps; the router's steps 1, 2 and 5 apply as written.

3. **Implement** under `yoda:write-skill` and `skill-creator`, one commit per logical change. The
   code skills (`yoda:test`, `yoda:functional-programming`) don't apply to skill text.
4. **Review and verify.** `yoda:write-skill`'s two reviews are the review. Then check every
   changed skill: frontmatter parses, and each skill, agent and file it references exists. Then run
   the repo's own check (`AGENTS.md`/`CLAUDE.md`).

Report items: baseline and micro-test results, review findings and how each was resolved.
