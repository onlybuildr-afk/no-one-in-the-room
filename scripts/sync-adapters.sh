#!/usr/bin/env bash
# Copies the single source of truth (core/SKILL.md + core/references/**, lenses included) into every
# adapter's skill folder. Run after any edit to core/. Use --check in CI to fail on drift.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/core"
TARGETS=(
  "adapters/claude-code/.claude/skills/no-one-in-the-room"
  "adapters/codex/.agents/skills/no-one-in-the-room"
  "adapters/antigravity/.agents/skills/no-one-in-the-room"
  "adapters/cursor/.cursor/skills/no-one-in-the-room"
  "adapters/gemini-cli/.gemini/skills/no-one-in-the-room"
  "adapters/openclaw/skills/no-one-in-the-room"
)
mapfile -t FILES < <(cd "$SRC" && { echo SKILL.md; find references -type f | sort; })
status=0
# Every weight-profile column in the framework must total 100.
python3 - "$SRC/references/evaluation-framework.md" "$SRC/references/lenses" <<'PY' || exit 1
import sys,re,os
t=open(sys.argv[1]).read()
sec=t.split("## Weight profiles",1)[1]
rows=[]
for r in sec.splitlines():
    if r.startswith("|"): rows.append(r)
    elif rows: break
bad=0; profiles=set()
for r in rows[2:]:
    cells=[c.strip() for c in r.strip().strip("|").split("|")]
    name,nums=cells[0],[int(c) for c in cells[1:10]]
    profiles.add(name)
    if sum(nums)!=100: print(f"WEIGHTS: profile '{name}' totals {sum(nums)}, not 100"); bad=1
lenses={f[:-3] for f in os.listdir(sys.argv[2]) if f.endswith(".md") and not f.startswith("_")}
for l in sorted(lenses-profiles): print(f"WEIGHTS: lens '{l}' has no weight profile row"); bad=1
for p in sorted(profiles-lenses-{"universal"}): print(f"WEIGHTS: profile '{p}' has no lens file"); bad=1
sys.exit(bad)
PY
for t in "${TARGETS[@]}"; do
  for f in "${FILES[@]}"; do
    if [[ "${1:-}" == "--check" ]]; then
      if ! cmp -s "$SRC/$f" "$ROOT/$t/$f"; then echo "DRIFT: $t/$f"; status=1; fi
    else
      mkdir -p "$ROOT/$t/$(dirname "$f")"
      cp "$SRC/$f" "$ROOT/$t/$f"
    fi
  done
done
# Render subagent files from core/agent-prompt.md (platforms with a stable agent-file format).
render_agents() {  # $1 = output root (adapters dir or a temp dir for --check)
  local out="$1" prompt; prompt="$(cat "$SRC/agent-prompt.md")"
  mkdir -p "$out/claude-code/.claude/agents" "$out/cursor/.cursor/agents" "$out/codex/.codex/agents"
  printf -- '---\nname: no-one-in-the-room\ndescription: Independent, read-only reviewer. Use for audits, grading and second opinions on work produced elsewhere.\ntools: Read, Grep, Glob, Skill, WebFetch, WebSearch\n---\n\n%s\n' "$prompt" > "$out/claude-code/.claude/agents/no-one-in-the-room.md"
  printf -- '---\nname: no-one-in-the-room\ndescription: Independent, read-only reviewer for work produced elsewhere.\n---\n\n%s\n' "$prompt" > "$out/cursor/.cursor/agents/no-one-in-the-room.md"
  printf 'name = "no-one-in-the-room"\ndescription = "Independent, read-only reviewer for work produced elsewhere."\ndeveloper_instructions = """\n%s\n"""\n' "$prompt" > "$out/codex/.codex/agents/no-one-in-the-room.toml"
}
AGENT_FILES=(
  "claude-code/.claude/agents/no-one-in-the-room.md"
  "cursor/.cursor/agents/no-one-in-the-room.md"
  "codex/.codex/agents/no-one-in-the-room.toml"
)
if [[ "${1:-}" == "--check" ]]; then
  tmp="$(mktemp -d)"; render_agents "$tmp"
  for a in "${AGENT_FILES[@]}"; do
    if ! cmp -s "$tmp/$a" "$ROOT/adapters/$a"; then echo "DRIFT: adapters/$a (run scripts/sync-adapters.sh)"; status=1; fi
  done
  rm -rf "$tmp"
else
  render_agents "$ROOT/adapters"
fi
# Bundles shipped inside the pip and npm packages: skill/ (SKILL.md + references/) and agents/ (rendered files).
BUNDLES=("packages/python/src/no_one_in_the_room/data" "packages/npm/data")
render_bundle() {  # $1 = destination
  local d="$1" r; r="$(mktemp -d)"; render_agents "$r"
  mkdir -p "$d/skill" "$d/agents"
  for f in "${FILES[@]}"; do mkdir -p "$d/skill/$(dirname "$f")"; cp "$SRC/$f" "$d/skill/$f"; done
  cp "$ROOT/scripts/validate-report.py" "$d/validate-report.py"
  cp "$r/claude-code/.claude/agents/no-one-in-the-room.md" "$d/agents/claude-code.md"
  cp "$r/cursor/.cursor/agents/no-one-in-the-room.md" "$d/agents/cursor.md"
  cp "$r/codex/.codex/agents/no-one-in-the-room.toml" "$d/agents/codex.toml"
  rm -rf "$r"
}
for b in "${BUNDLES[@]}"; do
  if [[ "${1:-}" == "--check" ]]; then
    tmp="$(mktemp -d)"; render_bundle "$tmp"
    if ! diff -rq "$tmp" "$ROOT/$b" >/dev/null 2>&1; then echo "DRIFT: $b (run scripts/sync-adapters.sh)"; status=1; fi
    rm -rf "$tmp"
  else
    rm -rf "$ROOT/$b"; mkdir -p "$ROOT/$b"; render_bundle "$ROOT/$b"
  fi
done
[[ "${1:-}" == "--check" ]] && { [[ $status -eq 0 ]] && echo "All adapters in sync."; exit $status; }
echo "Synced ${#TARGETS[@]} adapters."
