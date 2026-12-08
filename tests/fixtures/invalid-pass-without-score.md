# Fixture: invalid-pass-without-score

Expected: ERROR. PASS isn't possible when no score is issued.

```json
{
  "schema": "no-one-in-the-room/report@1",
  "review_id": "NOITR-20261207-csv-import",
  "date": "2026-12-07",
  "framework_version": "2.1",
  "artifact": "csv_import.py @ a1b2c3",
  "review_type": "static",
  "context_isolation": "separate",
  "independence_established": true,
  "lenses": [
    "software"
  ],
  "primary_lens": "software",
  "weight_profile": "software",
  "verdict": "PASS",
  "score": null,
  "score_blocked_by": "coverage",
  "coverage_pct": 55,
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
      "score": 8,
      "confidence": "medium"
    },
    {
      "name": "factual_integrity",
      "weight": 10,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    },
    {
      "name": "technical_soundness",
      "weight": 25,
      "status": "scored",
      "score": 7,
      "confidence": "medium"
    },
    {
      "name": "completeness",
      "weight": 10,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    },
    {
      "name": "audience_usability",
      "weight": 5,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    },
    {
      "name": "strategic_effectiveness",
      "weight": 5,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    },
    {
      "name": "risk_compliance",
      "weight": 15,
      "status": "scored",
      "score": 7,
      "confidence": "high"
    },
    {
      "name": "consistency_quality",
      "weight": 10,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    },
    {
      "name": "measurement_verification",
      "weight": 5,
      "status": "not_assessable",
      "score": null,
      "confidence": null
    }
  ],
  "findings": [],
  "conditions": [],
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
