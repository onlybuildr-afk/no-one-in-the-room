#!/usr/bin/env bash
# Deterministic checks for the installers (PKG-02). No network except pip/npm resolving nothing.
#   tests/test-install.sh [sh|pip|npm]     (default: sh)
# sh  = install.sh from this checkout; pip = the Python package built into a fresh venv;
# npm = the npm package packed with `npm pack` and run from the tarball.
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
VIA="${1:-sh}"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
case "$VIA" in
  sh)  val() { python3 "$ROOT/scripts/validate-report.py" "$@"; }
       inst() { local c="$1"; shift; if [[ $c == uninstall ]]; then "$ROOT/install.sh" --uninstall "$@"; else "$ROOT/install.sh" "$@"; fi; } ;;
  pip) python3 -m venv "$T/venv" && "$T/venv/bin/pip" -q install "$ROOT/packages/python" >/dev/null 2>&1 || { echo "FAIL  pip install of the package"; exit 1; }
       inst() { "$T/venv/bin/no-one-in-the-room" "$@"; }
       val() { "$T/venv/bin/no-one-in-the-room" validate "$@"; } ;;
  npm) (cd "$T" && npm pack "$ROOT/packages/npm" --silent >/dev/null 2>&1) && mkdir "$T/npm" && tar -xzf "$T"/no-one-in-the-room-*.tgz -C "$T/npm" || { echo "FAIL  npm pack"; exit 1; }
       inst() { node "$T/npm/package/bin/cli.js" "$@"; }
       val() { node "$T/npm/package/bin/cli.js" validate "$@"; } ;;
  *) echo "usage: $0 [sh|pip|npm]"; exit 2 ;;
esac
echo "Testing installer: $VIA"
fail=0
ok()   { printf 'ok    %s\n' "$1"; }
bad()  { printf 'FAIL  %s\n' "$1"; fail=1; }
check(){ if eval "$2" >/dev/null 2>&1; then ok "$1"; else bad "$1"; fi; }

P="$T/p"; mkdir -p "$P"
check "install all platforms with agents" "inst install --platform all --with-agent --dir '$P' </dev/null"
for d in .claude/skills .agents/skills .cursor/skills .gemini/skills skills; do
  check "skill matches core: $d" "diff -r '$ROOT/core/references' '$P/$d/no-one-in-the-room/references' && cmp '$ROOT/core/SKILL.md' '$P/$d/no-one-in-the-room/SKILL.md'"
done
check "no AGENT.md or agent-prompt.md in skill" "! ls '$P'/.claude/skills/no-one-in-the-room/AGENT.md '$P'/.claude/skills/no-one-in-the-room/agent-prompt.md"
for f in .claude/agents/no-one-in-the-room.md .cursor/agents/no-one-in-the-room.md .codex/agents/no-one-in-the-room.toml; do
  check "agent file: $f" "test -f '$P/$f'"
done
check "rerun is a no-op" "out=\$(inst install --platform all --with-agent --dir '$P' </dev/null) && ! grep -q 'installed to' <<<\"\$out\" && grep -q 'already up to date' <<<\"\$out\""

echo local-change >> "$P/.claude/skills/no-one-in-the-room/SKILL.md"
check "changed install is refused without --force" "! inst install --platform claude-code --dir '$P' </dev/null"
check "dry run changes nothing" "inst install --platform claude-code --force --dry-run --dir '$P' </dev/null && grep -q local-change '$P/.claude/skills/no-one-in-the-room/SKILL.md'"
check "--force restores it" "inst install --platform claude-code --force --dir '$P' </dev/null && cmp '$ROOT/core/SKILL.md' '$P/.claude/skills/no-one-in-the-room/SKILL.md'"

F="$T/f"; mkdir -p "$F/.claude/skills/no-one-in-the-room"; echo "name: something-else" > "$F/.claude/skills/no-one-in-the-room/SKILL.md"
check "foreign folder is refused, even with --force" "! inst install --platform claude-code --force --dir '$F' </dev/null && grep -q something-else '$F/.claude/skills/no-one-in-the-room/SKILL.md'"
check "foreign folder is not uninstalled" "! inst uninstall --platform claude-code --dir '$F' </dev/null && test -f '$F/.claude/skills/no-one-in-the-room/SKILL.md'"

check "--global is rejected for codex" "! inst install --platform codex --global </dev/null"
check "unknown platform is rejected" "! inst install --platform vim --dir '$P' </dev/null"
check "uninstall all removes every installed file" "inst uninstall --platform all --dir '$P' </dev/null && test -z \"\$(find '$P' -type f)\""

FX="$ROOT/tests/fixtures"
check "validate accepts a valid report" "val '$FX/valid-conditional.md' | grep -q '^OK'"
check "validate accepts a valid refusal" "val '$FX/valid-refusal.md'"
check "validate rejects a too-generous PASS" "! val '$FX/invalid-pass-too-generous.md'"
check "validate rejects a wrong weight" "! val '$FX/invalid-wrong-weight.md'"
check "validate reads stdin" "val - < '$FX/valid-conditional.md'"
check "validate reports a missing file" "! val '$T/nope.md'"
check "validate matches the repo script on every fixture" "for f in '$FX'/*.md; do a=\$(python3 '$ROOT/scripts/validate-report.py' \"\$f\" >/dev/null 2>&1; echo \$?); b=\$(val \"\$f\" >/dev/null 2>&1; echo \$?); [ \$a = \$b ] || exit 1; done"

[[ $fail -eq 0 ]] && echo "All installer checks passed." || { echo "Installer checks failed."; exit 1; }
