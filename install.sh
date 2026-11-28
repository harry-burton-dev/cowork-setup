#!/usr/bin/env bash
# Install the knowledge-work Claude setup into ~/.claude. Safe to run again.
#
#   CLAUDE_HOME   where to install (default: $HOME/.claude)
#   PLUGINS_LOCK  plugins list to use (default: plugins.lock next to this script)
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${CLAUDE_HOME:-$HOME/.claude}"
plugins_lock="${PLUGINS_LOCK:-$here/plugins.lock}"
mkdir -p "$dest"

log() { printf 'cowork-setup: %s\n' "$*"; }

# 1. User instructions.
if cmp -s "$here/home/CLAUDE.md" "$dest/CLAUDE.md" 2>/dev/null; then
  log "CLAUDE.md up to date"
else
  if [ -f "$dest/CLAUDE.md" ]; then
    cp "$dest/CLAUDE.md" "$dest/CLAUDE.md.bak-$(date +%Y%m%d%H%M%S)"
    log "backed up the existing CLAUDE.md"
  fi
  cp "$here/home/CLAUDE.md" "$dest/CLAUDE.md"
  log "CLAUDE.md installed"
fi

# 2. Plugins from plugins.lock, through the claude CLI.
failed=0
while read -r plugin marketplace; do
  case "$plugin" in ''|'#'*) continue ;; esac
  if ! command -v claude >/dev/null 2>&1; then
    log "plugin $plugin skipped: no claude CLI on PATH"
    failed=1
    continue
  fi
  claude plugin marketplace add "$marketplace" >/dev/null 2>&1 || true
  if claude plugin install "$plugin" --scope user >/dev/null 2>&1; then
    log "plugin $plugin installed"
  else
    log "plugin $plugin failed to install"
    failed=1
  fi
done < <(cat "$plugins_lock" 2>/dev/null || true)

if [ "$failed" -ne 0 ]; then
  log "finished with errors"
  exit 1
fi
log "done: $dest"
