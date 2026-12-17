#!/usr/bin/env bash
input=$(cat)

IFS=$'\t' read -r pct model effort cwd < <(jq -r '[
  .context_window.used_percentage // "?",
  .model.display_name,
  .effort.level // "?",
  .workspace.current_dir
] | @tsv' <<<"$input")
branch=$(git -C "$cwd" branch --show-current 2>/dev/null)

# red context % once it's worth compacting
[ "$pct" != "?" ] && [ "$pct" -ge 80 ] && pct=$'\033[31m'"$pct%"$'\033[0m' || pct="$pct%"

printf '%s' "ctx $pct · $model · effort $effort${branch:+ · $branch} "
