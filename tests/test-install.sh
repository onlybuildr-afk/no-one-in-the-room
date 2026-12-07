#!/usr/bin/env bash
# Deterministic checks for install.sh (PKG-02). Uses the local checkout; no network.
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
I="$ROOT/install.sh"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
fail=0
ok()   { printf 'ok    %s\n' "$1"; }
bad()  { printf 'FAIL  %s\n' "$1"; fail=1; }
check(){ if eval "$2" >/dev/null 2>&1; then ok "$1"; else bad "$1"; fi; }

P="$T/p"; mkdir -p "$P"
check "install all platforms with agents" "'$I' --platform all --with-agent --dir '$P' </dev/null"
for d in .claude/skills .agents/skills .cursor/skills .gemini/skills skills; do
  check "skill matches core: $d" "diff -r '$ROOT/core/references' '$P/$d/no-one-in-the-room/references' && cmp '$ROOT/core/SKILL.md' '$P/$d/no-one-in-the-room/SKILL.md'"
done
check "no AGENT.md or agent-prompt.md in skill" "! ls '$P'/.claude/skills/no-one-in-the-room/AGENT.md '$P'/.claude/skills/no-one-in-the-room/agent-prompt.md"
for f in .claude/agents/no-one-in-the-room.md .cursor/agents/no-one-in-the-room.md .codex/agents/no-one-in-the-room.toml; do
  check "agent file: $f" "test -f '$P/$f'"
done
check "rerun is a no-op" "out=\$('$I' --platform all --with-agent --dir '$P' </dev/null) && ! grep -q 'installed to' <<<\"\$out\" && grep -q 'already up to date' <<<\"\$out\""

echo local-change >> "$P/.claude/skills/no-one-in-the-room/SKILL.md"
check "changed install is refused without --force" "! '$I' --platform claude-code --dir '$P' </dev/null"
check "dry run changes nothing" "'$I' --platform claude-code --force --dry-run --dir '$P' </dev/null && grep -q local-change '$P/.claude/skills/no-one-in-the-room/SKILL.md'"
check "--force restores it" "'$I' --platform claude-code --force --dir '$P' </dev/null && cmp '$ROOT/core/SKILL.md' '$P/.claude/skills/no-one-in-the-room/SKILL.md'"

F="$T/f"; mkdir -p "$F/.claude/skills/no-one-in-the-room"; echo "name: something-else" > "$F/.claude/skills/no-one-in-the-room/SKILL.md"
check "foreign folder is refused, even with --force" "! '$I' --platform claude-code --force --dir '$F' </dev/null && grep -q something-else '$F/.claude/skills/no-one-in-the-room/SKILL.md'"
check "foreign folder is not uninstalled" "! '$I' --platform claude-code --uninstall --dir '$F' </dev/null && test -f '$F/.claude/skills/no-one-in-the-room/SKILL.md'"

check "--global is rejected for codex" "! '$I' --platform codex --global </dev/null"
check "unknown platform is rejected" "! '$I' --platform vim --dir '$P' </dev/null"
check "uninstall all removes every installed file" "'$I' --platform all --uninstall --dir '$P' </dev/null && test -z \"\$(find '$P' -type f)\""

[[ $fail -eq 0 ]] && echo "All installer checks passed." || { echo "Installer checks failed."; exit 1; }
