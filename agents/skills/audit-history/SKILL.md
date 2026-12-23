---
name: audit-history
description: Use when the user asks to mine their past Claude Code sessions for recurring patterns that deserve a skill, agent, workflow or AGENTS.md rule.
argument-hint: "[period] [project]"
disable-model-invocation: true
---

# Audit history

Analyse my past Claude Code sessions (history and transcripts, not test or scripted runs) for
recurring patterns that deserve a skill, agent, workflow or `AGENTS.md` rule.
Scope: $ARGUMENTS (default: last 3 months, all projects).

Frequency is not enough. A pattern is a candidate only if an agent actually failed there (skipped
a step, did the wrong thing, lost context), one sentence from me wouldn't fix it, and no existing
rule, skill or memory covers it.

**Pick the smallest form** that prevents the failure: fix or delete something existing, then a
script, hook or config change, then one rule line, then a skill, agent or workflow.

Report in chat, implement nothing:

- **Candidates:** the failure, evidence (session id, quote), and the smallest fix. None is a valid
  result.
- **Rejected:** pattern and reason.
- **Not checked.**
