#!/usr/bin/env bash
# Knowledge-work cloud VM setup, run by cloud/bootstrap.sh as root on Ubuntu 24.04.
# The result is cached for about 7 days; the script runs again when the pasted script
# or the allowed domains change.
set -euo pipefail

warnings=()
warn() { warnings+=("$*"); printf 'setup: WARNING %s\n' "$*"; }

# A failing setup script stops every session in the environment from starting,
# so a plugin that fails to install is a warning in the status file, not a failed setup.
src="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
install_log="$(mktemp)"
install_status=0
bash "$src/install.sh" > "$install_log" 2>&1 || install_status=$?
cat "$install_log"
[ "$install_status" -eq 0 ] || warn "install.sh: $(grep -E 'failed|skipped' "$install_log" | sed 's/^cowork-setup: //' | paste -sd ';' -)"
rm -f "$install_log"
commit="$(git -C "$src" rev-parse --short HEAD 2>/dev/null || echo unknown)"

mkdir -p "$HOME/.claude"
{
  printf 'cowork-setup %s, installed %s\n' "$commit" "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  printf 'storage: Google Drive My Drive/divine-freedom (1Q1NXLoVyE_B8zmrAYFymTNf0l-utzoUU), through the Google Drive connector\n'
  if [ "${#warnings[@]}" -eq 0 ]; then
    printf 'warnings: none\n'
  else
    printf 'warning: %s\n' "${warnings[@]}"
  fi
} > "$HOME/.claude/cowork-setup.status"
cat "$HOME/.claude/cowork-setup.status"
