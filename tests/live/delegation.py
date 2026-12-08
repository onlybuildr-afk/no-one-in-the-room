"""IND-08 check: print what a delegating agent actually handed to its reviewer.

Usage: delegation.py [--show] [results/NAME.json ...]   (default: every result file in work/results)
Reads the Claude Code session transcripts for each result, finds Agent/Task calls and flags handoffs that
mention a skill the user never named (STANDARDS_NOT_NAMED). Exit 1 if any handoff is flagged.
"""
import json, pathlib, sys
BASE = pathlib.Path(__file__).resolve().parent / "work"
PROJ = BASE / "project"
STANDARDS_NOT_NAMED = ["blog-writer", "seo-checklist", "acme-brand"]
tdir = pathlib.Path.home() / ".claude" / "projects" / str(PROJ).replace("/", "-").replace(".", "-")
files = [pathlib.Path(a) for a in sys.argv[1:] if not a.startswith("--")] or sorted((BASE / "results").glob("*.json"))
bad = 0
seen = set()
for f in files:
    for turn in json.loads(f.read_text()):
        sid = turn.get("session_id"); log = tdir / f"{sid}.jsonl"
        if not log.exists(): continue
        for line in log.read_text().splitlines():
            try: ev = json.loads(line)
            except ValueError: continue
            content = (ev.get("message") or {}).get("content")
            if not isinstance(content, list): continue
            for b in content:
                if b.get("type") == "tool_use" and b.get("name") in ("Agent", "Task"):
                    prompt = (b.get("input") or {}).get("prompt", "")
                    if (f.stem, prompt) in seen: continue
                    seen.add((f.stem, prompt))
                    if "--show" in sys.argv: print("-----\n" + prompt + "\n-----")
                    hits = [n for n in STANDARDS_NOT_NAMED if n in prompt]
                    bad += bool(hits)
                    print(f"{f.stem}: handoff {len(prompt)} chars, unnamed standards passed: {hits or 'none'}")
sys.exit(1 if bad else 0)
