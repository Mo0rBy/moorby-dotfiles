#!/usr/bin/env bash
# Builds ~/.claude/settings.json from settings.json (shared) and settings.local.json (this machine, wins on clashes).
# Refuses to overwrite changes Claude Code made to the live file since the last run, so they can be copied back first.
set -euo pipefail

dir="$(cd "$(dirname "$0")" && pwd)"
shared="$dir/settings.json"
machine="$dir/settings.local.json"
target="$HOME/.claude/settings.json"
applied="$HOME/.claude/settings.applied.json"

sources=("$shared")
[ -f "$machine" ] && sources+=("$machine")
merged="$(jq -S -s '.[0] * (.[1] // {})' "${sources[@]}")"

if [ -f "$target" ]; then
  live="$(jq -S . "$target")"
  if [ "$live" != "$merged" ]; then
    baseline='{}'
    [ -f "$applied" ] && baseline="$(jq -S . "$applied")"
    if [ "$live" != "$baseline" ]; then
      echo "$target has changes that are not in $dir (diff: last applied -> live):" >&2
      diff <(printf '%s\n' "$baseline") <(printf '%s\n' "$live") >&2 || true
      echo "Copy what you want to keep into settings.json or settings.local.json, then delete $target and run this again." >&2
      exit 1
    fi
  fi
fi

mkdir -p "$(dirname "$target")"
printf '%s\n' "$merged" > "$target"
cp "$target" "$applied"
echo "Wrote $target"

# The machine's own ~/.claude/CLAUDE.md stays local; it only gains an import of the shared rules.
memory="$HOME/.claude/CLAUDE.md"
import="@~/.config/claude/CLAUDE.md"
if ! grep -qxF "$import" "$memory" 2>/dev/null; then
  printf '\n%s\n' "$import" >> "$memory"
  echo "Added $import to $memory"
fi
