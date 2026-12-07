#!/usr/bin/env bash
# Install the No One in the Room review skill (and, where the platform has a
# stable agent-file format, its reviewer subagent) into a project.
#
#   ./install.sh --platform claude-code --with-agent
#
# One line, private repo (needs the GitHub CLI logged in with access):
#   gh api -H "Accept: application/vnd.github.raw" \
#     repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh \
#     | bash -s -- --platform claude-code --with-agent
#
# Run with --help for all options.
set -euo pipefail

REPO="onlybuildr-afk/no-one-in-the-room"
NAME="no-one-in-the-room"
TMP_DIR=""

usage() {
  cat <<'EOF'
Usage: install.sh --platform <name> [options]

Platforms:
  claude-code   skill -> .claude/skills/   agent -> .claude/agents/no-one-in-the-room.md
  codex         skill -> .agents/skills/   agent -> .codex/agents/no-one-in-the-room.toml
  cursor        skill -> .cursor/skills/   agent -> .cursor/agents/no-one-in-the-room.md
  gemini-cli    skill -> .gemini/skills/   (agent: see adapters/gemini-cli/README.md)
  antigravity   skill -> .agents/skills/   (agent: see adapters/antigravity/README.md)
  openclaw      skill -> skills/           (agent: see adapters/openclaw/README.md)
  all           every skill location above, plus agents where supported

Options:
  --dir <path>     project to install into (default: current directory)
  --global         install for your user instead of a project (claude-code only: ~/.claude)
  --with-agent     also install the reviewer subagent where the platform has a file format
  --ref <ref>      branch, tag or commit to install from (default: main)
  --force          replace an existing, different install
  --uninstall      remove what this script installs
  --dry-run        show what would happen, change nothing
  -h, --help       this help
EOF
}

log()  { printf '%s\n' "$*"; }
die()  { printf 'error: %s\n' "$*" >&2; exit 1; }

main() {
  local platform="" dir="." global=0 with_agent=0 ref="main" force=0 uninstall=0 dry=0
  while [[ $# -gt 0 ]]; do
    case "$1" in
      --platform)  platform="${2:-}"; shift 2 ;;
      --dir)       dir="${2:-}"; shift 2 ;;
      --global)    global=1; shift ;;
      --with-agent) with_agent=1; shift ;;
      --ref)       ref="${2:-}"; shift 2 ;;
      --force)     force=1; shift ;;
      --uninstall) uninstall=1; shift ;;
      --dry-run)   dry=1; shift ;;
      -h|--help)   usage; exit 0 ;;
      *)           usage >&2; die "unknown option: $1" ;;
    esac
  done
  [[ -n "$platform" ]] || { usage >&2; die "--platform is required"; }

  local platforms
  case "$platform" in
    all) platforms=(claude-code codex cursor gemini-cli antigravity openclaw) ;;
    claude-code|codex|cursor|gemini-cli|antigravity|openclaw) platforms=("$platform") ;;
    *) die "unknown platform: $platform (run --help)" ;;
  esac

  local base
  if [[ $global -eq 1 ]]; then
    [[ "$platform" == "claude-code" ]] || die "--global is only supported for claude-code; use --dir for $platform"
    base="$HOME"
  else
    [[ -d "$dir" ]] || die "directory not found: $dir"
    base="$(cd "$dir" && pwd)"
  fi

  # Source: a local checkout if this script sits in one, otherwise download the repo.
  local src=""
  local here; here="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
  if [[ $uninstall -eq 0 ]]; then
    if [[ -n "$here" && -f "$here/core/SKILL.md" && -d "$here/adapters" ]]; then
      src="$here"
      log "Source: local checkout $src"
    else
      TMP_DIR="$(mktemp -d)"; trap 'rm -rf "$TMP_DIR"' EXIT
      fetch "$ref" "$TMP_DIR"
      src="$(find "$TMP_DIR" -mindepth 1 -maxdepth 1 -type d | head -1)"
      [[ -f "$src/core/SKILL.md" ]] || die "downloaded archive doesn't contain core/SKILL.md"
      log "Source: $REPO@$ref"
    fi
  fi

  local p skill_rel agent_rel
  for p in "${platforms[@]}"; do
    skill_rel="$(skill_path "$p")"
    agent_rel="$(agent_path "$p")"
    if [[ $uninstall -eq 1 ]]; then
      remove_skill "$base/$skill_rel" "$dry"
      [[ -n "$agent_rel" ]] && remove_agent "$base/$agent_rel" "$dry"
      continue
    fi
    install_skill "$src/core" "$base/$skill_rel" "$force" "$dry"
    if [[ $with_agent -eq 1 ]]; then
      if [[ -n "$agent_rel" ]]; then
        install_file "$src/adapters/$p/$agent_rel" "$base/$agent_rel" "$force" "$dry"
      else
        log "  agent: $p has no stable agent-file format; register it as described in adapters/$p/README.md"
      fi
    fi
  done

  if [[ $uninstall -eq 0 && $dry -eq 0 ]]; then
    log ""
    log "Done. Invoke it with, for example:"
    log "  Review <artifact> with no-one-in-the-room. Requirements: <list or \"none stated\">."
    log "Give the reviewer read-only tools. A prompt is not a sandbox."
  fi
}

skill_path() {
  case "$1" in
    claude-code) echo ".claude/skills/$NAME" ;;
    codex|antigravity) echo ".agents/skills/$NAME" ;;
    cursor) echo ".cursor/skills/$NAME" ;;
    gemini-cli) echo ".gemini/skills/$NAME" ;;
    openclaw) echo "skills/$NAME" ;;
  esac
}

agent_path() {
  case "$1" in
    claude-code) echo ".claude/agents/$NAME.md" ;;
    cursor) echo ".cursor/agents/$NAME.md" ;;
    codex) echo ".codex/agents/$NAME.toml" ;;
    *) echo "" ;;
  esac
}

fetch() {  # $1 ref, $2 destination dir
  local ref="$1" out="$2"
  if command -v gh >/dev/null 2>&1 && gh api "repos/$REPO/tarball/$ref" </dev/null > "$out/src.tgz" 2>/dev/null; then
    :
  else
    local auth=()
    [[ -n "${GITHUB_TOKEN:-}" ]] && auth=(-H "Authorization: Bearer $GITHUB_TOKEN")
    curl -fsSL ${auth[@]+"${auth[@]}"} "https://codeload.github.com/$REPO/tar.gz/$ref" </dev/null -o "$out/src.tgz" \
      || die "couldn't download $REPO@$ref. For the private repo, log in with 'gh auth login' or set GITHUB_TOKEN."
  fi
  tar -xzf "$out/src.tgz" -C "$out" && rm -f "$out/src.tgz"
}

# Skill folder = core/SKILL.md + core/references/ (no AGENT.md, no agent-prompt.md).
install_skill() {  # $1 core dir, $2 destination, $3 force, $4 dry
  local core="$1" dest="$2" force="$3" dry="$4" stage
  stage="$(mktemp -d)"
  cp "$core/SKILL.md" "$stage/" && cp -R "$core/references" "$stage/"
  if [[ -e "$dest" ]]; then
    if diff -rq "$stage" "$dest" >/dev/null 2>&1; then
      log "  skill: $dest is already up to date"; rm -rf "$stage"; return
    fi
    is_ours "$dest" || { rm -rf "$stage"; die "$dest exists and isn't a no-one-in-the-room skill; not touching it"; }
    [[ "$force" -eq 1 ]] || { rm -rf "$stage"; die "$dest exists with different contents; rerun with --force to replace it"; }
    [[ "$dry" -eq 1 ]] && { log "  skill: would replace $dest"; rm -rf "$stage"; return; }
    rm -rf "$dest"
  elif [[ "$dry" -eq 1 ]]; then
    log "  skill: would install to $dest"; rm -rf "$stage"; return
  fi
  mkdir -p "$(dirname "$dest")" && mv "$stage" "$dest"
  [[ -f "$dest/SKILL.md" && -f "$dest/references/evaluation-framework.md" && -f "$dest/references/report-template.md" && -d "$dest/references/lenses" ]] \
    || die "install check failed: $dest is incomplete"
  log "  skill: installed to $dest ($(find "$dest/references/lenses" -name '*.md' ! -name '_*' | wc -l | tr -d ' ') lenses)"
}

install_file() {  # $1 source file, $2 destination, $3 force, $4 dry
  local srcf="$1" dest="$2" force="$3" dry="$4"
  [[ -f "$srcf" ]] || die "missing agent file in source: $srcf"
  if [[ -e "$dest" ]]; then
    if cmp -s "$srcf" "$dest"; then log "  agent: $dest is already up to date"; return; fi
    [[ "$force" -eq 1 ]] || die "$dest exists with different contents; rerun with --force to replace it"
  fi
  [[ "$dry" -eq 1 ]] && { log "  agent: would write $dest"; return; }
  mkdir -p "$(dirname "$dest")" && cp "$srcf" "$dest"
  log "  agent: installed to $dest"
}

is_ours() { grep -q "^name: $NAME\$" "$1/SKILL.md" 2>/dev/null; }

remove_skill() {  # $1 path, $2 dry
  [[ -e "$1" ]] || { log "  skill: nothing at $1"; return; }
  is_ours "$1" || die "$1 isn't a no-one-in-the-room skill; not removing it"
  [[ "$2" -eq 1 ]] && { log "  skill: would remove $1"; return; }
  rm -rf "$1"; log "  skill: removed $1"
}

remove_agent() {  # $1 path, $2 dry
  [[ -e "$1" ]] || return 0
  grep -q "$NAME" "$1" || die "$1 doesn't look like the no-one-in-the-room agent; not removing it"
  [[ "$2" -eq 1 ]] && { log "  agent: would remove $1"; return; }
  rm -f "$1"; log "  agent: removed $1"
}

main "$@"
