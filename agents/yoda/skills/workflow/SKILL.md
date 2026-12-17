---
name: workflow
description: Use when the user hands over a work item — a ticket (a bead (`br`) ID or an issue tracker key), or an implementation plan with no ticket — and wants it implemented end to end.
argument-hint: <ticket-id | plan-path> [step] [merge | merge:<target-branch> | crit | pr | pr:<target-branch>]
---

# Workflow router

Choose one path, invoke it with the Skill tool passing `$ARGUMENTS` unchanged, and state the path
and the criterion that chose it in one line. If the work item is missing, ask for it.

Read the work item first (`br show <id>` resolves → a bead; otherwise the ticket, the plan file
or the plan text in the chat), enough to list the files it would change. Take the first path that
fits:

1. **`yoda:workflow-skill`** — only skill or plugin-agent files change.
2. **`yoda:workflow-light`** — only if all hold: no executable code changes (markdown, config,
   symlinks), and a small set of files.
3. **`yoda:workflow-full`** — everything else, whenever a criterion above is unclear, and
   whenever the arguments include `step`.
