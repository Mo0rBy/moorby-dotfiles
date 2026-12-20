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

write() {
  mkdir -p "$(dirname "$target")"
  printf '%s\n' "$merged" > "$target"
  cp "$target" "$applied"
}
write
echo "Wrote $target"

# enabledPlugins only switches plugins on; Claude Code never installs them, so install them here.
# Both commands do nothing when the marketplace or plugin is already there.
if command -v claude >/dev/null 2>&1; then
  for repo in $(jq -r '.extraKnownMarketplaces[].source | select(.source == "github") | .repo' <<<"$merged"); do
    claude plugin marketplace add "$repo" >/dev/null
  done
  for plugin in $(jq -r '.enabledPlugins | to_entries[] | select(.value) | .key' <<<"$merged"); do
    claude plugin install "$plugin" --scope user >/dev/null
  done
else
  echo "claude is not on PATH, so no plugins were installed." >&2
fi
# The first claude run migrates settings (for example "opus" to "opus[1m]"); keep the dotfiles' values.
write

# statusLine runs claude-hud's launcher, which /hud would normally copy out of the plugin cache.
hud="$(ls -d "$HOME"/.claude/plugins/cache/claude-hud/claude-hud/*/ 2>/dev/null | sort -V | tail -1 || true)"
if [ -n "$hud" ]; then
  mkdir -p "$HOME/.claude/plugins/claude-hud"
  cp "${hud}scripts/statusline.mjs" "$HOME/.claude/plugins/claude-hud/statusline.mjs"
else
  echo "claude-hud is not installed, so the status line has nothing to run." >&2
fi

# claude-hud is the only status display; ponytail's band reads this flag and stays hidden, its skills still load.
printf 'off\n' > "$HOME/.claude/.ponytail-band"

# The machine's own ~/.claude/CLAUDE.md stays local; it only gains an import of the shared rules.
memory="$HOME/.claude/CLAUDE.md"
import="@~/.config/claude/CLAUDE.md"
if ! grep -qxF "$import" "$memory" 2>/dev/null; then
  printf '\n%s\n' "$import" >> "$memory"
  echo "Added $import to $memory"
fi

# Rules, commands and skills load only from ~/.claude, so link them there. Point at ~/.config, like the import, not at
# the checkout that runs this, so a run from a worktree cannot leave links into it. Skills are linked one by one,
# because ~/.claude/skills also holds skills that stay local to the machine.
src="${XDG_CONFIG_HOME:-$HOME/.config}/claude"
backups="$HOME/.claude/backups/dotfiles-$(date +%Y%m%dT%H%M%S)"
link() {
  local from="$1" to="$2"
  if [ -L "$to" ] && [ "$(readlink "$to")" = "$from" ]; then
    return
  fi
  if [ -e "$to" ] || [ -L "$to" ]; then
    mkdir -p "$backups"
    mv "$to" "$backups/"
    echo "Moved $to to $backups"
  fi
  mkdir -p "$(dirname "$to")"
  ln -s "$from" "$to"
  echo "Linked $to"
}
link "$src/rules" "$HOME/.claude/rules"
link "$src/commands" "$HOME/.claude/commands"
for skill in "$src"/skills/*/; do
  skill="${skill%/}"
  link "$skill" "$HOME/.claude/skills/$(basename "$skill")"
done
