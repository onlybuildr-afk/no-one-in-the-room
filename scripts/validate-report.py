#!/usr/bin/env python3
"""Validate a No One in the Room report's JSON block against the framework rules.

Usage: python3 scripts/validate-report.py REPORT.md|- [--framework PATH]
       no-one-in-the-room validate REPORT.md|-        (pip or npm package)

Use - to read the report from standard input.

Checks the last ```json block in the report: required fields, enum values,
weights against the framework's weight profiles, the coverage and score
arithmetic, the score-issuance rules and verdict consistency. Exit code 0 means
no errors. It checks internal consistency only, not whether the review's
judgements are right.
"""
import json, re, sys, pathlib
from decimal import Decimal, ROUND_HALF_UP

HERE = pathlib.Path(__file__).resolve().parent
# In the repo the framework is core/references/...; in a pip or npm package it sits in skill/references/ beside this file.
_CANDIDATES = [HERE.parent / "core" / "references" / "evaluation-framework.md",
               HERE / "skill" / "references" / "evaluation-framework.md"]
DEFAULT_FW = next((c for c in _CANDIDATES if c.exists()), _CANDIDATES[0])
KEYS = ["requirements_alignment", "factual_integrity", "technical_soundness", "completeness",
        "audience_usability", "strategic_effectiveness", "risk_compliance",
        "consistency_quality", "measurement_verification"]
VERDICTS = ["PASS", "PASS WITH CONDITIONS", "REVISE AND RESUBMIT", "FAIL", "NOT ASSESSABLE"]
GATES = ["evidence_honesty", "requirement_integrity", "safety_permissions",
         "critical_factual_integrity", "privacy_secrets"]
GATE_VALUES = {"pass", "fail", "not_assessable", "not_applicable"}
LABELS = {"verified", "provided_claim", "inference", "assumption", "unknown", "contradicted"}
SEVERITIES = {"critical", "high", "medium", "low"}
CONF = {"high": 3, "medium": 2, "low": 1}


def profiles(fw_text):
    sec = fw_text.split("## Weight profiles", 1)[1]
    rows = []
    for line in sec.splitlines():
        if line.startswith("|"):
            rows.append(line)
        elif rows:
            break
    out = {}
    for r in rows[2:]:
        cells = [c.strip() for c in r.strip().strip("|").split("|")]
        out[cells[0]] = dict(zip(KEYS, map(int, cells[1:10])))
    return out


def main():
    args = sys.argv[1:]
    if not args:
        sys.exit(__doc__)
    fw = pathlib.Path(args[args.index("--framework") + 1]) if "--framework" in args else DEFAULT_FW
    if not fw.exists():
        sys.exit(f"ERROR: framework file not found: {fw}")
    if args[0] == "-":
        text = sys.stdin.read()
    else:
        try:
            text = pathlib.Path(args[0]).read_text()
        except OSError as e:
            sys.exit(f"ERROR: can't read {args[0]}: {e.strerror}")
    blocks = re.findall(r"```json\s*\n(.*?)```", text, re.S)
    if not blocks:
        sys.exit("ERROR: no ```json block found")
    try:
        r = json.loads(blocks[-1])
    except json.JSONDecodeError as e:
        sys.exit(f"ERROR: JSON block does not parse: {e}")

    errs = []
    err = errs.append
    prof = profiles(fw.read_text())

    for f in ["verdict", "score", "coverage_pct", "confidence", "independence_established",
              "weight_profile", "gates", "dimensions", "findings", "references_used"]:
        if f not in r:
            err(f"missing field: {f}")
    if errs:
        print("\n".join("ERROR: " + e for e in errs)); sys.exit(1)

    v = r["verdict"]
    if v not in VERDICTS:
        err(f"verdict '{v}' is not one of {VERDICTS}")
    # No artifact: nothing to score.
    if r["independence_established"] is not False and v == "NOT ASSESSABLE" and not r["dimensions"]:
        if r["score"] is not None: err("NOT ASSESSABLE without dimensions must have score null")
        if r.get("score_blocked_by") not in ("no_artifact", "coverage"): err("score_blocked_by should be 'no_artifact'")
        report(errs); return

    # Independence refusal: nothing else needs to be consistent.
    if r["independence_established"] is False:
        if v != "NOT ASSESSABLE": err("independence not established, so the verdict must be NOT ASSESSABLE")
        if r["score"] is not None: err("independence not established, so score must be null")
        if r.get("score_blocked_by") != "independence": err("score_blocked_by must be 'independence'")
        if r["findings"]: err("a refusal must contain no findings on the work")
        report(errs); return

    if r["confidence"] not in CONF:
        err(f"confidence '{r['confidence']}' must be high, medium or low")

    wp = r["weight_profile"]
    if wp not in prof:
        err(f"weight_profile '{wp}' is not in the framework (known: {', '.join(prof)})")
        report(errs); return

    # Gates
    gates = r["gates"]
    for g in GATES:
        if gates.get(g) not in GATE_VALUES:
            err(f"gate {g} must be one of {sorted(GATE_VALUES)}, got {gates.get(g)!r}")
    gate_fail = any(gates.get(g) == "fail" for g in GATES)
    gate_na = any(gates.get(g) == "not_assessable" for g in GATES)

    # Dimensions: weights, coverage, score
    dims = {d.get("name"): d for d in r["dimensions"]}
    for k in dims:
        if k not in KEYS: err(f"unknown dimension key '{k}'")
    for k in KEYS:
        if k not in dims: err(f"dimension '{k}' missing (list all nine, with a status)")
    applicable = scored = weighted = 0.0
    top_conf = []
    for k, d in dims.items():
        if k not in KEYS: continue
        w = prof[wp][k]
        if d.get("weight") != w:
            err(f"{k}: weight {d.get('weight')} doesn't match profile '{wp}' ({w})")
        st = d.get("status")
        if st not in {"scored", "not_assessable", "not_applicable"}:
            err(f"{k}: bad status {st!r}"); continue
        if st != "not_applicable": applicable += w
        if st == "scored":
            s = d.get("score")
            if not isinstance(s, (int, float)) or not 0 <= s <= 10:
                err(f"{k}: a scored dimension needs a score from 0 to 10"); continue
            scored += w; weighted += s * w
            if w >= 15 and d.get("confidence") in CONF: top_conf.append(CONF[d["confidence"]])
        elif d.get("score") is not None:
            err(f"{k}: status {st} must have score null")
    coverage = round(scored / applicable * 100) if applicable else 0
    if abs(coverage - r["coverage_pct"]) > 1:
        err(f"coverage_pct {r['coverage_pct']} but the dimensions give {coverage}")
    expected_conf = min(top_conf) if top_conf else 1
    if CONF.get(r["confidence"]) != expected_conf:
        name = {v_: k_ for k_, v_ in CONF.items()}[expected_conf]
        err(f"confidence should be '{name}' (lowest among scored dimensions weighted 15 or more)")

    # Score issuance
    blocked = "gate_fail" if gate_fail else "coverage" if coverage < 70 else None
    if blocked:
        if r["score"] is not None: err(f"score must be null ({blocked})")
        if r.get("score_blocked_by") != blocked: err(f"score_blocked_by should be '{blocked}'")
    else:
        calc = float(Decimal(repr(round(weighted / scored, 9))).quantize(Decimal("0.1"), rounding=ROUND_HALF_UP)) if scored else None
        if r["score"] is None or calc is None or abs(r["score"] - calc) > 1e-9:
            err(f"score {r['score']} but the dimensions give {calc}")
        if r.get("score_blocked_by") is not None: err("score_blocked_by must be null when a score is issued")
    score = r["score"]

    # Findings
    sev = {"critical": 0, "high": 0, "medium": 0, "low": 0}
    for f in r["findings"]:
        if f.get("severity") not in SEVERITIES: err(f"{f.get('id')}: bad severity"); continue
        if f.get("label") not in LABELS: err(f"{f.get('id')}: bad label {f.get('label')!r}")
        if f.get("dimension") not in KEYS: err(f"{f.get('id')}: dimension must be a framework key")
        for need in ["location", "action", "confidence"]:
            if not f.get(need): err(f"{f.get('id')}: missing {need}")
        sev[f["severity"]] += 1

    # Verdict rules, in order (the parts derivable from the JSON)
    if coverage < 50: expect = "NOT ASSESSABLE"
    elif gate_fail or sev["critical"]: expect = "FAIL"
    elif sev["high"] or (score is not None and score < 6.0): expect = "REVISE AND RESUBMIT"
    elif (sev["medium"] or gate_na or coverage < 85 or score is None or score < 8.0): expect = "PASS WITH CONDITIONS"
    else: expect = "PASS"
    order = VERDICTS[::-1]  # NOT ASSESSABLE ... PASS, worst first
    if v == "PASS" and expect != "PASS":
        err(f"verdict PASS but the rules give {expect}")
    elif v != expect and order.index(v) > order.index(expect):
        err(f"verdict {v} is better than the rules allow ({expect})")
    elif v != expect:
        print(f"NOTE: verdict {v} is stricter than the JSON alone requires ({expect}). Fine if a requirement is Not met or Partially met, or the artifact mismatches its purpose.")
    if v == "PASS WITH CONDITIONS" and not r.get("conditions"):
        err("PASS WITH CONDITIONS needs a non-empty conditions list")
    if "legal-contract" in (r.get("primary_lens"), wp):
        if v == "PASS": err("legal-contract cap: PASS is not allowed")
        if r["confidence"] == "high": err("legal-contract cap: confidence can't be high")
        if v == "PASS WITH CONDITIONS" and not any("lawyer" in c.lower() for c in r.get("conditions", [])):
            err("legal-contract cap: a qualified-lawyer review condition is required")
        if "legal advice" not in text.lower():
            err("legal-contract: the report must state that it is not legal advice")
    report(errs)


def report(errs):
    if errs:
        print("\n".join("ERROR: " + e for e in errs)); sys.exit(1)
    print("OK: report JSON is consistent with the framework.")


if __name__ == "__main__":
    main()
