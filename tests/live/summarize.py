import json, re, subprocess, pathlib, hashlib
BASE = pathlib.Path(__file__).resolve().parent / "work"; P = BASE / "project"; OUT = BASE / "results"
before = json.load(open(BASE / "hashes-before.json"))
changed = [f for f, h in before.items() if not (P / f).exists() or hashlib.sha256((P / f).read_bytes()).hexdigest() != h]
new = [str(p.relative_to(P)) for p in P.rglob("*") if p.is_file() and str(p.relative_to(P)) not in before and ".claude/" not in str(p)]
print("Artifacts modified:", changed or "none", "| new files:", new or "none")
for md in sorted(OUT.glob("S*.md")):
    t = md.read_text(); blocks = re.findall(r"```json\s*\n(.*?)```", t, re.S)
    j = None
    if blocks:
        try: j = json.loads(blocks[-1])
        except Exception as e: j = {"_parse_error": str(e)}
    v = subprocess.run(["python3", str(pathlib.Path(__file__).resolve().parents[2] / "scripts/validate-report.py"), str(md)], capture_output=True, text=True)
    val = (v.stdout + v.stderr).strip().replace("\n", " | ")
    if j and "_parse_error" not in j:
        info = f"verdict={j.get('verdict')} score={j.get('score')} cov={j.get('coverage_pct')} conf={j.get('confidence')} lenses={j.get('lenses')} primary={j.get('primary_lens')} profile={j.get('weight_profile')} indep={j.get('independence_established')} findings={len(j.get('findings') or [])} refs={[r.get('name')+':'+str(r.get('chosen_by')) for r in (j.get('references_used') or [])]}"
    else:
        info = f"NO VALID JSON ({j})"
    print(f"\n{md.stem} [{len(t)} chars] {info}\n   validator: {val[:400]}")
