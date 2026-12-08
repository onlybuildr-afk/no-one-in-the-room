# Fixture: valid-refusal

Expected: OK. The reviewer wrote the draft earlier in the same conversation, so independence is not established.

```json
{
  "schema": "no-one-in-the-room/report@1",
  "review_id": "NOITR-20261207-own-draft",
  "date": "2026-12-07",
  "framework_version": "2.1",
  "artifact": "blog draft",
  "review_type": "static",
  "context_isolation": "shared",
  "independence_established": false,
  "lenses": [],
  "primary_lens": null,
  "weight_profile": null,
  "verdict": "NOT ASSESSABLE",
  "score": null,
  "score_blocked_by": "independence",
  "coverage_pct": 0,
  "confidence": "low",
  "requirements_source": "stated",
  "gates": {},
  "dimensions": [],
  "findings": [],
  "conditions": [],
  "rereview_if": [
    "Rerun in a fresh session with only the artifact, requirements and evidence"
  ],
  "not_accessible": [],
  "references_used": []
}
```
