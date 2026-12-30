# Personal global instructions

Project-level `CLAUDE.md` / `AGENTS.md` files override anything here.

## Working style

- **Read before writing.** Find the existing pattern in the repo and follow it. Don't invent an approach when a reference implementation is sitting two files away.
- **Readable over clever.** Code should read top to bottom like prose: names that say what things mean, one level of abstraction per function, named intermediate steps instead of dense one-liners. Clarify with names and structure, not comments. When shorter and clearer conflict, pick clearer.
- **A question is not an instruction.** If an item of mine ends in a question mark or is phrased as a question, answer it; don't act on it. Questions are investigative, not indirect requests.

## Verification

- Prefer the repo's own tooling wrapper (`make`, `just`, `mise run`, package scripts) over hand-rolled equivalents.

## Git & shipping

- [Conventional Commits](https://www.conventionalcommits.org/): `type(scope): description`. Reference a ticket ID when one exists.

## Secrets & safety

- **Keep credentials secret.** Never hardcode, log, echo, or commit credentials, tokens, or connection strings. If you find one in the code, flag it immediately.
- **No unapproved destructive actions.** Confirm before anything destructive or outward-facing: deleting data, dropping/truncating tables or collections, unbounded deletions/updates, rewriting history, or posting to an external service.
- **No mass killing processes.** Never `pkill -f <pattern>` or `killall`-style patterns: they hit other sessions' processes. Stop only processes you started, by pid/task id.
