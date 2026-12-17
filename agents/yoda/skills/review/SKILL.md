---
name: review
description: Use when an artifact (code diff, plan, spec, skill) needs an independent review in a fresh context before it is accepted or handed over.
---

# Review

Dispatch one fresh `yoda:reviewer` subagent. Its value is that it has no history of how the
artifact was made, so the prompt carries only the following, plus what the caller adds (e.g. mutation results):

- the artifact: file paths, or a diff range (`<BASE>..HEAD`, never `HEAD~1`);
- the criteria to review against;
- Rulings: decisions already taken that the review should respect.

Never put your own assessment of the artifact in the prompt (that it works, is complete, or where
the problems are). For a diff of code (not skill or plan text), use [reviewer-prompt.md](reviewer-prompt.md) as the prompt.
For a plan, spec or skill the caller supplies the criteria.

Model and effort: the caller says; otherwise the agent's default. Scale up with the size of the
artifact and the cost of a mistake.

## Handling findings

Check each finding against the code or spec before acting on it. Fix the real ones (unless the caller says which severities to fix), push back on
the rest with evidence, and list what you rejected and why for whoever approves the work.
