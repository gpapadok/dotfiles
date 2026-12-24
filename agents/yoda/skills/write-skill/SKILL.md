---
name: write-skill
description: Use alongside skill-creator when deciding how to word a skill's rules, or when a skill doesn't change the agent's behavior the way it should.
---

# Write skill

Complements `skill-creator`, which owns the process (evals, baselines, description tuning).

- **Test runs need the user's approval.** Before any test (baseline, micro-test, eval, description
  tuning) totalling more than one agent or `claude -p` run, ask: what it tests, number of runs,
  model, a cheaper option. Approval covers only those runs; a request to write the skill or run
  the workflow isn't approval. Declined → continue and report the skill as untested.
- **No baseline failure, no skill.** Run the tempting task without the skill first. If the agent
  already behaves, there is nothing to write.
- **Micro-test wording before full scenarios:** fresh context per sample, a no-guidance control,
  5+ samples per variant, and read every match yourself. Wording that works makes samples
  converge; five different interpretations mean it doesn't bind yet.
- **Lean.** Every line must change what the agent does; a line it would follow anyway, or that
  repeats another skill or line, is cost. Write the shortest wording that binds, then cut again
  after the micro-tests; longer is not safer. Leave out concrete commands the agent can work out
  itself.
- **Description:** triggers only. Never summarize the workflow; an agent that reads a summary
  follows it instead of the skill.

**Match the form to the failure:**

| Baseline failure | Form that works |
|---|---|
| Knows the rule, breaks it under pressure | Prohibition + the rationalizations it used, rebutted |
| Complies, but output has the wrong shape | A positive recipe: what the output is, its parts in order |
| Leaves out a required element | A required slot in the template it fills |
| Behavior should depend on a condition | A conditional on an observable predicate |

Prohibitions backfire on shape problems: agents negotiate with "don't X". Avoid nuance clauses
("don't X unless it matters"), which reopen the negotiation, and exemption clauses, which don't
scope; restructure so the rule can't reach the exempt part.

## Review

Run two `yoda:review`s in parallel on the finished skill's path, plus the diff if it's an
edit and any Rulings, one for each:

- **Correctness:** the description triggers when it should; instructions are unambiguous and
  don't contradict each other or other skills; no missing step or case; referenced files, skills,
  agents, tools and commands exist.
- **Brevity:** nothing said twice, covered by a skill loaded alongside this one, or done by the
  agent without being told; no wordier than needed. Whatever changes behavior stays: triggers,
  rules, rebuttals, template slots, conditions.

Check each finding before acting on it. For an edit, fix what's in the changed parts and list the
rest for the user. If a cut might change behavior, micro-test it.
