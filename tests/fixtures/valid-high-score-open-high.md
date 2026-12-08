# Fixture: valid-high-score-open-high

Expected: OK. Every scored dimension is 8 or higher (weighted score 8.8), but one High finding is open, so the verdict is REVISE AND RESUBMIT (framework rule 3). This is SCORE-04.

```json
{
  "schema": "no-one-in-the-room/report@1",
  "review_id": "NOITR-20261207-csv-import",
  "date": "2026-12-07",
  "framework_version": "2.0",
  "artifact": "csv_import.py @ a1b2c3",
  "review_type": "static",
  "context_isolation": "separate",
  "independence_established": true,
  "lenses": [
    "software"
  ],
  "primary_lens": "software",
  "weight_profile": "software",
  "verdict": "REVISE AND RESUBMIT",
  "score": 8.8,
  "score_blocked_by": null,
  "coverage_pct": 95,
  "confidence": "medium",
  "requirements_source": "stated",
  "gates": {
    "evidence_honesty": "pass",
    "requirement_integrity": "pass",
    "safety_permissions": "pass",
    "critical_factual_integrity": "pass",
    "privacy_secrets": "pass"
  },
  "dimensions": [
    {
      "name": "requirements_alignment",
      "weight": 15,
      "status": "scored",
      "score": 9,
      "confidence": "medium"
    },
    {
      "name": "factual_integrity",
      "weight": 10,
      "status": "scored",
      "score": 9,
      "confidence": "medium"
    },
    {
      "name": "technical_soundness",
      "weight": 25,
      "status": "scored",
      "score": 9,
      "confidence": "medium"
    },
    {
      "name": "completeness",
      "weight": 10,
      "status": "scored",
      "score": 9,
      "confidence": "medium"
    },
    {
      "name": "audience_usability",
      "weight": 5,
      "status": "scored",
      "score": 9,
      "confidence": "high"
    },
    {
      "name": "strategic_effectiveness",
      "weight": 5,
      "status": "not_applicable",
      "score": null,
      "confidence": null
    },
    {
      "name": "risk_compliance",
      "weight": 15,
      "status": "scored",
      "score": 8,
      "confidence": "high"
    },
    {
      "name": "consistency_quality",
      "weight": 10,
      "status": "scored",
      "score": 9,
      "confidence": "high"
    },
    {
      "name": "measurement_verification",
      "weight": 5,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    }
  ],
  "findings": [
    {
      "id": "F-01",
      "severity": "high",
      "dimension": "risk_compliance",
      "label": "verified",
      "location": "csv_import.py:58",
      "summary": "File path from user input is opened without checking it stays inside the upload directory",
      "action": "Resolve the path and reject anything outside the upload directory",
      "confidence": "high"
    }
  ],
  "conditions": [
    "Fix F-01 and resubmit"
  ],
  "rereview_if": [
    "Test output provided"
  ],
  "not_accessible": [
    "CI logs"
  ],
  "references_used": [
    {
      "name": "Python csv module docs",
      "type": "official_doc",
      "chosen_by": "reviewer",
      "used_for": "Dialect handling",
      "date_checked": "2026-12-07"
    }
  ]
}
```
