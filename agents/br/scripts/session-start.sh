#!/bin/sh
# Print rules.md as SessionStart additionalContext, only in projects that use br.
# Checks cwd and the main checkout (first entry of `git worktree list`).
main=$(git worktree list --porcelain 2>/dev/null | sed -n '1s/^worktree //p')
[ -d .beads ] || { [ -n "$main" ] && [ -d "$main/.beads" ]; } || exit 0
printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"'
awk '{ gsub(/\\/, "\\\\"); gsub(/"/, "\\\""); printf "%s\\n", $0 }' "$(dirname "$0")/../rules.md"
printf '"}}\n'
