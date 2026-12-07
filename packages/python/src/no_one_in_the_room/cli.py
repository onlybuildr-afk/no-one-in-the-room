"""Installer for the No One in the Room skill and reviewer subagent.

Mirrors install.sh: the skill folder (SKILL.md + references/) goes to the platform's skill
directory, and with --with-agent the subagent file goes where the platform has a file format.
It never replaces or removes a folder that isn't this skill.
"""
import argparse
import filecmp
import runpy
import shutil
import sys
from pathlib import Path

from . import __version__

NAME = "no-one-in-the-room"
DATA = Path(__file__).resolve().parent / "data"

SKILL_PATH = {
    "claude-code": f".claude/skills/{NAME}",
    "codex": f".agents/skills/{NAME}",
    "antigravity": f".agents/skills/{NAME}",
    "cursor": f".cursor/skills/{NAME}",
    "gemini-cli": f".gemini/skills/{NAME}",
    "openclaw": f"skills/{NAME}",
}
# platform -> (destination, bundled file)
AGENT = {
    "claude-code": (f".claude/agents/{NAME}.md", "claude-code.md"),
    "cursor": (f".cursor/agents/{NAME}.md", "cursor.md"),
    "codex": (f".codex/agents/{NAME}.toml", "codex.toml"),
}
PLATFORMS = list(SKILL_PATH)


class Fail(Exception):
    pass


def log(msg=""):
    print(msg)


def same_tree(a: Path, b: Path) -> bool:
    cmp = filecmp.dircmp(a, b)
    if cmp.left_only or cmp.right_only or cmp.funny_files:
        return False
    _, mismatch, errors = filecmp.cmpfiles(a, b, cmp.common_files, shallow=False)
    if mismatch or errors:
        return False
    return all(same_tree(a / d, b / d) for d in cmp.common_dirs)


def is_ours(folder: Path) -> bool:
    f = folder / "SKILL.md"
    try:
        return f"name: {NAME}" in f.read_text(encoding="utf-8").splitlines()
    except OSError:
        return False


def install_skill(dest: Path, force: bool, dry: bool):
    src = DATA / "skill"
    if dest.exists():
        if same_tree(src, dest):
            return log(f"  skill: {dest} is already up to date")
        if not is_ours(dest):
            raise Fail(f"{dest} exists and isn't a {NAME} skill; not touching it")
        if not force:
            raise Fail(f"{dest} exists with different contents; rerun with --force to replace it")
        if dry:
            return log(f"  skill: would replace {dest}")
        shutil.rmtree(dest)
    elif dry:
        return log(f"  skill: would install to {dest}")
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copytree(src, dest)
    lenses = [p for p in (dest / "references" / "lenses").glob("*.md") if not p.name.startswith("_")]
    log(f"  skill: installed to {dest} ({len(lenses)} lenses)")


def install_agent(dest: Path, bundled: str, force: bool, dry: bool):
    src = DATA / "agents" / bundled
    if dest.exists():
        if filecmp.cmp(src, dest, shallow=False):
            return log(f"  agent: {dest} is already up to date")
        if not force:
            raise Fail(f"{dest} exists with different contents; rerun with --force to replace it")
    if dry:
        return log(f"  agent: would write {dest}")
    dest.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(src, dest)
    log(f"  agent: installed to {dest}")


def remove_skill(dest: Path, dry: bool):
    if not dest.exists():
        return log(f"  skill: nothing at {dest}")
    if not is_ours(dest):
        raise Fail(f"{dest} isn't a {NAME} skill; not removing it")
    if dry:
        return log(f"  skill: would remove {dest}")
    shutil.rmtree(dest)
    log(f"  skill: removed {dest}")


def remove_agent(dest: Path, dry: bool):
    if not dest.exists():
        return
    if NAME not in dest.read_text(encoding="utf-8", errors="replace"):
        raise Fail(f"{dest} doesn't look like the {NAME} agent; not removing it")
    if dry:
        return log(f"  agent: would remove {dest}")
    dest.unlink()
    log(f"  agent: removed {dest}")


def run(args) -> None:
    platforms = PLATFORMS if args.platform == "all" else [args.platform]
    if args.glob:
        if args.platform != "claude-code":
            raise Fail(f"--global is only supported for claude-code; use --dir for {args.platform}")
        base = Path.home()
    else:
        base = Path(args.dir).resolve()
        if not base.is_dir():
            raise Fail(f"directory not found: {args.dir}")
    uninstall = args.command == "uninstall"
    for p in platforms:
        skill_dest = base / SKILL_PATH[p]
        agent = AGENT.get(p)
        if uninstall:
            remove_skill(skill_dest, args.dry_run)
            if agent:
                remove_agent(base / agent[0], args.dry_run)
            continue
        install_skill(skill_dest, args.force, args.dry_run)
        if args.with_agent:
            if agent:
                install_agent(base / agent[0], agent[1], args.force, args.dry_run)
            else:
                log(f"  agent: {p} has no stable agent-file format; register it as described in adapters/{p}/README.md")
    if not uninstall and not args.dry_run:
        log("")
        log("Done. Invoke it with, for example:")
        log(f'  Review <artifact> with {NAME}. Requirements: <list or "none stated">.')
        log("Give the reviewer read-only tools. A prompt is not a sandbox.")


def validate(args) -> int:
    """Run the bundled validator (the same file as scripts/validate-report.py)."""
    argv = [str(DATA / "validate-report.py"), args.report]
    if args.framework:
        argv += ["--framework", args.framework]
    saved = sys.argv
    sys.argv = argv
    try:
        runpy.run_path(argv[0], run_name="__main__")
    except SystemExit as e:
        if e.code in (None, 0):
            return 0
        if isinstance(e.code, str):
            print(e.code, file=sys.stderr)
        return e.code if isinstance(e.code, int) else 1
    finally:
        sys.argv = saved
    return 0


def build_parser() -> argparse.ArgumentParser:
    ap = argparse.ArgumentParser(prog=NAME, description="Install the No One in the Room review skill and reviewer subagent.")
    ap.add_argument("--version", action="version", version=f"{NAME} {__version__}")
    sub = ap.add_subparsers(dest="command", required=True)
    for cmd, helptext in (("install", "install the skill (and optionally the subagent)"), ("uninstall", "remove what install wrote")):
        sp = sub.add_parser(cmd, help=helptext)
        sp.add_argument("--platform", required=True, choices=PLATFORMS + ["all"])
        sp.add_argument("--dir", default=".", help="project to install into (default: current directory)")
        sp.add_argument("--global", dest="glob", action="store_true", help="install for your user (claude-code only: ~/.claude)")
        sp.add_argument("--dry-run", action="store_true", help="show what would happen, change nothing")
        if cmd == "install":
            sp.add_argument("--with-agent", action="store_true", help="also install the reviewer subagent where the platform has a file format")
            sp.add_argument("--force", action="store_true", help="replace an existing, different install")
        else:
            sp.set_defaults(with_agent=False, force=False)
    sub.add_parser("list", help="list platforms and where files go")
    vp = sub.add_parser("validate", help="check a review report's JSON block against the framework rules")
    vp.add_argument("report", help="report file, or - for standard input")
    vp.add_argument("--framework", help="framework file to check against (default: the bundled one)")
    return ap


def main(argv=None) -> int:
    args = build_parser().parse_args(argv)
    if args.command == "list":
        for p in PLATFORMS:
            agent = AGENT.get(p)
            log(f"{p:12} skill -> {SKILL_PATH[p]}" + (f"   agent -> {agent[0]}" if agent else "   (agent: see adapters README)"))
        return 0
    if args.command == "validate":
        return validate(args)
    try:
        run(args)
    except Fail as e:
        print(f"error: {e}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
