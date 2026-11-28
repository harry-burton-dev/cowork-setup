#!/usr/bin/env bash
# Tests for install.sh and cloud/setup.sh, in a temporary HOME with a stand-in claude CLI.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail() { printf 'FAIL: %s\n' "$*"; exit 1; }
ok()   { printf 'ok: %s\n' "$*"; }

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"
printf '#!/usr/bin/env bash\necho "$*" >> "%s/claude.log"\n' "$work" > "$work/bin/claude"
chmod +x "$work/bin/claude"

run_install() { PATH="$work/bin:$PATH" CLAUDE_HOME="$work/home/.claude" bash "$repo/install.sh"; }

run_install > "$work/first.log"
cmp -s "$repo/home/CLAUDE.md" "$work/home/.claude/CLAUDE.md" || fail "CLAUDE.md not installed"
ok "CLAUDE.md installed"

for p in $(grep -vE '^\s*(#|$)' "$repo/plugins.lock" | awk '{print $1}'); do
  grep -qx "plugin install $p --scope user" "$work/claude.log" || fail "plugin $p not installed"
done
ok "every plugin in plugins.lock is installed at user scope"

grep -q 'outerpale-devops' "$work/claude.log" && fail "outerpale-devops was installed"
grep -q 'send-to-todoist' "$work/claude.log" && fail "send-to-todoist was installed"
ok "outerpale-devops and send-to-todoist are not installed"

run_install > "$work/second.log"
grep -q 'CLAUDE.md up to date' "$work/second.log" || fail "second run reinstalled CLAUDE.md"
ok "second run leaves CLAUDE.md alone"

printf 'old\n' > "$work/home/.claude/CLAUDE.md"
run_install > /dev/null
ls "$work/home/.claude"/CLAUDE.md.bak-* >/dev/null 2>&1 || fail "existing CLAUDE.md not backed up"
ok "a different CLAUDE.md is backed up before it is replaced"

id='1Q1NXLoVyE_B8zmrAYFymTNf0l-utzoUU'
grep -q "$id" "$repo/home/CLAUDE.md" || fail "CLAUDE.md does not name the Drive folder ID"
grep -q "$id" "$repo/cloud/setup.sh" || fail "setup.sh status does not name the Drive folder ID"
ok "the Drive storage folder ID is in CLAUDE.md and the status file"

# cloud/setup.sh must not fail when a plugin can't install; it records a warning instead.
printf '#!/usr/bin/env bash\n[ "$2" = install ] && exit 1\nexit 0\n' > "$work/bin/claude"
PATH="$work/bin:$PATH" HOME="$work/vm" bash "$repo/cloud/setup.sh" > "$work/vm.log" || fail "setup.sh failed when a plugin failed"
grep -q '^warning: install.sh: plugin .* failed to install' "$work/vm/.claude/cowork-setup.status" || fail "plugin failure not in the status file"
ok "a failing plugin is a warning in the status file, not a failed setup"

rm "$work/bin/claude"
PATH="$work/bin:$PATH" HOME="$work/vm2" bash "$repo/cloud/setup.sh" > /dev/null || fail "setup.sh failed with no claude CLI"
[ -f "$work/vm2/.claude/CLAUDE.md" ] || fail "CLAUDE.md not installed by setup.sh"
grep -q 'storage: Google Drive' "$work/vm2/.claude/cowork-setup.status" || fail "status file missing the storage line"
ok "setup.sh installs CLAUDE.md and writes the status file"

if command -v shellcheck >/dev/null 2>&1; then
  shellcheck "$repo/install.sh" "$repo/cloud/setup.sh" "$repo/cloud/bootstrap.sh" || fail "shellcheck"
  ok "shellcheck clean"
fi
printf 'all tests passed\n'
