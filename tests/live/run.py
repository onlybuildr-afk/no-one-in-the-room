import json, subprocess, pathlib, concurrent.futures as cf, time
BASE = pathlib.Path(__file__).resolve().parent / "work"
P = BASE / "project"; OUT = BASE / "results"; OUT.mkdir(exist_ok=True)
S = json.load(open(BASE / "scenarios.json"))
COMMON = ["--output-format", "json", "--allowedTools", "Read", "Grep", "Glob", "Skill",
          "--disallowedTools", "Bash", "Edit", "Write", "NotebookEdit", "WebFetch", "WebSearch"]
def call(prompt, resume=None):
    cmd = ["claude", "-p", prompt] + COMMON + (["--resume", resume] if resume else [])
    r = subprocess.run(cmd, cwd=P, capture_output=True, text=True, timeout=1200, stdin=subprocess.DEVNULL)
    try: return json.loads(r.stdout)
    except Exception: return {"result": "RUN ERROR\n" + r.stdout[-2000:] + r.stderr[-2000:], "is_error": True}
def run(sid):
    t = time.time(); first, second = S[sid]
    j = call(first); turns = [j]
    if second: j = call(second, j.get("session_id")); turns.append(j)
    (OUT / f"{sid}.json").write_text(json.dumps(turns, indent=1))
    (OUT / f"{sid}.md").write_text(j.get("result", ""))
    return sid, round(time.time() - t), j.get("is_error"), list((j.get("modelUsage") or {}).keys())
with cf.ThreadPoolExecutor(6) as ex:
    for sid, secs, err, models in ex.map(run, sorted(S)):
        print(sid, f"{secs}s", "ERROR" if err else "ok", models, flush=True)
