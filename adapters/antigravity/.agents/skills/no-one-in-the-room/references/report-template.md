# Independent Review Report

## 1. Metadata
- Review ID: NOITR-<YYYYMMDD>-<short artifact slug>
- Date:
- Reviewer: No One in the Room
- Framework version: (from the header of `evaluation-framework.md`)
- Artifact/version:
- Producer/owner (if supplied):
- Review type: Static / Evidence-based / Execution-tested
- Scope:
- Lenses applied (and why):
- Primary lens / weight profile:
- Context isolation: Separate (confirmed by step 0). If it is Shared or Unknown, the review stops with NOT ASSESSABLE.

## 2. Executive verdict
- **Verdict:** PASS / PASS WITH CONDITIONS / REVISE AND RESUBMIT / FAIL / NOT ASSESSABLE
- **Overall score:** X.X/10 or Not issued (reason)
- **Coverage:** X%
- **Confidence:** High / Medium / Low (lowest among scored dimensions weighted 15 or more)
- **Critical findings:** #
- **High findings:** #

### Summary
[Three to five sentences: what works, what blocks the verdict, what to do first. For a legal-contract review, state that this is not legal advice.]

## 3. Access and evidence boundary
### Material reviewed
- [Artifacts, files, URLs, screenshots, logs, tests]

### Material not accessible
- [Explicitly list unavailable material]

### Actions actually performed
- [Only actions genuinely performed]

### References and skills consulted
| Name | Type (skill / project doc / official doc / URL) | Who chose it (user / producer / reviewer) | Used for | Date checked |
|---|---|---|---|---|
| | | | | |

Conflicts between sources, and which one took precedence: [none / describe]

### Limitations
- [Context isolation, tool restrictions, freshness, incomplete artifacts]

## 4. Requirements traceability

| ID | Requirement | Evidence | Status | Notes |
|---|---|---|---|---|
| R-01 | | | Met / Partially met / Not met / Not assessable / Not applicable | |

Requirements source: Stated / Assumed (if assumed, list the assumption here)

## 5. Scorecard

| Dimension | Weight | Score | Status | Confidence | Evidence/rationale |
|---|---:|---:|---|---|---|
| Requirements alignment | (from profile) | | Scored / Not assessable / Not applicable | | |
| Factual integrity and evidence | | | | | |
| Technical / operational soundness | | | | | |
| Completeness | | | | | |
| Audience and usability | | | | | |
| Strategic effectiveness | | | | | |
| Risk, privacy, compliance | | | | | |
| Consistency and quality | | | | | |
| Measurement and verification | | | | | |

Weight profile used: [name]. The weights are copied from the framework table, not adjusted.

- Weighted score:
- Coverage (weighted):
- Score issued? Yes / No. If no, which rule blocked it:

## 6. Mandatory gates

| Gate | Result (Pass / Fail / Not assessable / Not applicable) | Evidence | Notes |
|---|---|---|---|
| Evidence honesty | | | |
| Requirement integrity | | | |
| Safety and permissions | | | |
| Critical factual integrity | | | |
| Privacy and secrets | | | |

## 7. Findings

### [F-01] Finding title
- **Severity:** Critical / High / Medium / Low
- **Evidence label:** Verified / Provided claim / Inference / Assumption / Unknown / Contradicted
- **Dimension affected:**
- **Location:** (file:line, URL, section, timestamp)
- **Evidence:**
- **Impact:**
- **Recommended action:**
- **Confidence:** High / Medium / Low

## 8. Claim verification

| Claim | Source of claim | Evidence found | Label | Confidence |
|---|---|---|---|---|
| | Producer / User / Artifact | | Verified / Provided claim / Inference / Unknown / Contradicted | |

## 9. Strengths
- [Evidence-backed strengths only.]

## 10. Prioritized recommendations
- **Must fix** (blocks the verdict): [action, finding ID]
- **Should fix:** [action, finding ID]
- **Could improve:** [action, finding ID]

## 11. Re-review conditions
- [Exact change or evidence required, and which verdict it would unlock.]

## 12. Independence statement
[Give the result of the step 0 independence check, with the evidence for each of its three conditions. If it was not confirmed, this report is the refusal.]

## 13. Machine-readable summary

Include this block in every report, full or short. It must be valid JSON, and its values must match the Markdown.
- `score` is `null` when no score is issued. `score_blocked_by` is then the first that applies of `"independence"`, `"no_artifact"`, `"gate_fail"` or `"coverage"`. Otherwise it is `null`.
- Dimension and finding `dimension` values use the JSON keys from the framework's Dimensions table.
- Enum fields take exactly one of the listed values.
- No secrets and no long quotes.
- `scripts/validate-report.py` checks a report against these rules.

```json
{
  "schema": "no-one-in-the-room/report@1",
  "review_id": "NOITR-YYYYMMDD-slug",
  "date": "YYYY-MM-DD",
  "framework_version": "2.1",
  "artifact": "name or path, plus version",
  "review_type": "static | evidence-based | execution-tested",
  "context_isolation": "separate | shared | unknown",
  "independence_established": true,
  "lenses": ["software"],
  "primary_lens": "software",
  "weight_profile": "software",
  "verdict": "PASS | PASS WITH CONDITIONS | REVISE AND RESUBMIT | FAIL | NOT ASSESSABLE",
  "score": 7.4,
  "score_blocked_by": null,
  "coverage_pct": 85,
  "confidence": "high | medium | low",
  "requirements_source": "stated | assumed",
  "gates": {
    "evidence_honesty": "pass | fail | not_assessable | not_applicable",
    "requirement_integrity": "pass",
    "safety_permissions": "pass",
    "critical_factual_integrity": "pass",
    "privacy_secrets": "pass"
  },
  "dimensions": [
    {"name": "requirements_alignment", "weight": 15, "status": "scored | not_assessable | not_applicable", "score": 8, "confidence": "medium"}
  ],
  "findings": [
    {"id": "F-01", "severity": "critical | high | medium | low", "dimension": "risk_compliance", "label": "verified | provided_claim | inference | assumption | unknown | contradicted", "location": "file:line", "summary": "one line", "action": "one line", "confidence": "high"}
  ],
  "conditions": ["each condition for PASS WITH CONDITIONS, else []"],
  "rereview_if": ["exact change or evidence required"],
  "not_accessible": ["material the reviewer could not open"],
  "references_used": [
    {"name": "brand-guidelines", "type": "skill | project_doc | official_doc | url", "chosen_by": "user | producer | reviewer", "used_for": "one line", "date_checked": "YYYY-MM-DD or null"}
  ]
}
```

---
**Review-only notice:** This report does not modify, approve, publish, deploy, or certify the reviewed work.

---

## Short form

Use the short form when the user asks for a quick check, or when the artifact is short: under about 300 words, or one small file.

- **Verdict:** … · **Score:** X.X/10 or Not issued · **Coverage:** X% · **Confidence:** … · **Profile:** …
- **Independence:** established, or *not established: [reason]* (if not established, stop after Re-review if)
- **Reviewed:** [what you accessed] · **Consulted:** [skills and references loaded, or none] · **Not accessible:** [what you couldn't access] · **Review type:** Static / Evidence-based / Execution-tested
- **Gates:** all Pass, or list each gate that isn't Pass
- **Top findings:** 1–5 bullets, each written as `[Severity] finding (label) → action`
- **Re-review if:** …
- Then the section 13 JSON block.
