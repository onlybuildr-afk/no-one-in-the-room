# Evaluation Framework, version 2.1

The report records this version number. It is kept only here.

## Scoring scale (per dimension)

| Score | Meaning |
|---:|---|
| 0 | Absent, unusable, or demonstrably fails |
| 1–2 | Severe deficiencies; major rework needed |
| 3–4 | Weak; several important gaps |
| 5–6 | Partly meets expectations; meaningful fixes needed |
| 7–8 | Good; meets most expectations with limited gaps |
| 9 | Excellent; minor issues only, backed by strong evidence |
| 10 | Exceptional; fully meets the criterion, backed by strong direct evidence |

A 9 or 10 needs evidence labelled Verified. A dimension supported only by Provided claims can't score above 6.

A score is not a probability, a certification or a forecast.

## Dimension status

Spell statuses out in full. "NA" and "N/A" are too easy to confuse.

- **Scored:** there is enough evidence for a defensible 0–10.
- **Not assessable:** access or evidence is missing. This counts against coverage.
- **Not applicable:** the dimension doesn't apply to this artifact. Give a one-line reason. It is removed from coverage and from the weights.

Zero never means "no evidence", and Not applicable never hides a weakness.

## Confidence

- **High:** the evidence is direct, sufficient and current, and the method can be repeated.
- **Medium:** the evidence is reasonable but indirect, or it has limits.
- **Low:** the evidence is thin, indirect, incomplete or possibly stale.

Confidence measures how strong the assessment is, not how good the work is.

**Overall confidence** is the lowest confidence among the scored dimensions with a weight of 15 or more in your profile. If none of those dimensions is scored, overall confidence is Low.

## Coverage and weighted score

Coverage is weighted, so a missing heavy dimension costs more than a missing light one:

```
Coverage       = sum(weights of Scored dimensions) ÷ sum(weights of applicable dimensions) × 100
Weighted score = sum(score × weight) ÷ sum(weights of Scored dimensions)
```

Round only the final weighted score, to one decimal place, rounding halves up (6.65 → 6.7).

Worked example. Weights are 20, 20, 15, 15, 10, 10, 5, 5 (total 100). One 5-weight dimension is Not applicable and one 10-weight dimension is Not assessable. The other six score 8, 7, 6, 9, 5 and 7 on weights 20, 20, 15, 15, 10 and 5.
- Applicable weights = 100 − 5 = 95. Scored weights = 95 − 10 = 85.
- Coverage = 85 ÷ 95 × 100 = 89.5%.
- Weighted score = (8×20 + 7×20 + 6×15 + 9×15 + 5×10 + 7×5) ÷ 85 = 610 ÷ 85 = 7.2.
- Overall confidence = the lowest confidence among scored dimensions with weight 15 or more (the first four here).
- Not applicable leaves both sums. Not assessable stays in the applicable sum and leaves the scored sum.

**Issue no overall score** when any of these holds (record the first that applies as the reason):
1. independence is not established;
2. there is no artifact;
3. any mandatory gate is Fail;
4. coverage is below 70%.

Dimension scores can still be shown. A gate marked Not assessable does **not** block the score. It caps the verdict at PASS WITH CONDITIONS (rule 4 below).

## Dimensions

| Dimension | JSON key | What it assesses |
|---|---|---|
| Requirements alignment | `requirements_alignment` | Meets the stated goal and acceptance criteria |
| Factual integrity and evidence | `factual_integrity` | Claims are supported, traceable and current where it matters |
| Technical / operational soundness | `technical_soundness` | Feasible, reliable, maintainable and controlled |
| Completeness | `completeness` | Key components, edge cases and deliverables are present |
| Audience and usability | `audience_usability` | Understandable, usable and accessible where relevant |
| Strategic effectiveness | `strategic_effectiveness` | Can plausibly serve the stated objective (no guarantees) |
| Risk, privacy, compliance | `risk_compliance` | Material risks and constraints are identified and handled |
| Consistency and quality | `consistency_quality` | Coherent, clear and professionally executed |
| Measurement and verification | `measurement_verification` | Success criteria and a way to verify them |

## Weight profiles

Every review uses exactly **one** weight profile, and each row totals 100. Never change a weight during a review. Edit this table instead.

Columns: **Req** Requirements alignment · **Fact** Factual integrity and evidence · **Tech** Technical / operational soundness · **Comp** Completeness · **Aud** Audience and usability · **Strat** Strategic effectiveness · **Risk** Risk, privacy, compliance · **Cons** Consistency and quality · **Meas** Measurement and verification

| Profile | Req | Fact | Tech | Comp | Aud | Strat | Risk | Cons | Meas | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| universal | 15 | 15 | 15 | 10 | 10 | 10 | 10 | 10 | 5 | 100 |
| software | 15 | 10 | 25 | 10 | 5 | 5 | 15 | 10 | 5 | 100 |
| ai-agent | 15 | 15 | 20 | 10 | 5 | 5 | 20 | 5 | 5 | 100 |
| automation-workflow | 15 | 5 | 25 | 10 | 5 | 5 | 20 | 5 | 10 | 100 |
| security | 10 | 10 | 20 | 10 | 5 | 5 | 30 | 5 | 5 | 100 |
| seo-geo | 10 | 15 | 15 | 10 | 15 | 15 | 5 | 10 | 5 | 100 |
| social-media | 15 | 10 | 5 | 5 | 20 | 20 | 10 | 10 | 5 | 100 |
| paid-ads | 10 | 10 | 5 | 5 | 15 | 20 | 20 | 5 | 10 | 100 |
| email-marketing | 10 | 10 | 15 | 5 | 20 | 15 | 15 | 5 | 5 | 100 |
| landing-page-cro | 10 | 10 | 15 | 10 | 20 | 20 | 5 | 5 | 5 | 100 |
| editorial | 10 | 20 | 5 | 10 | 20 | 10 | 5 | 15 | 5 | 100 |
| video-youtube | 10 | 10 | 10 | 5 | 25 | 20 | 10 | 5 | 5 | 100 |
| affiliate | 10 | 20 | 10 | 10 | 10 | 10 | 20 | 5 | 5 | 100 |
| ecommerce-listing | 10 | 20 | 10 | 15 | 15 | 10 | 10 | 5 | 5 | 100 |
| ux-ui-design | 15 | 5 | 10 | 10 | 30 | 5 | 10 | 10 | 5 | 100 |
| accessibility | 10 | 10 | 15 | 15 | 25 | 5 | 10 | 5 | 5 | 100 |
| data-analytics | 15 | 25 | 15 | 10 | 10 | 5 | 5 | 5 | 10 | 100 |
| business-plan | 15 | 15 | 10 | 10 | 10 | 20 | 10 | 5 | 5 | 100 |
| legal-contract | 15 | 20 | 5 | 10 | 10 | 5 | 20 | 10 | 5 | 100 |
| documentation | 10 | 20 | 10 | 15 | 25 | 5 | 5 | 5 | 5 | 100 |
| product-spec | 20 | 10 | 10 | 20 | 10 | 15 | 5 | 5 | 5 | 100 |
| sales-outreach | 10 | 15 | 5 | 5 | 20 | 15 | 20 | 5 | 5 | 100 |
| presentation | 10 | 15 | 5 | 10 | 25 | 15 | 5 | 10 | 5 | 100 |
| crm | 15 | 20 | 20 | 10 | 5 | 5 | 15 | 5 | 5 | 100 |
| customer-support | 10 | 20 | 5 | 10 | 25 | 5 | 15 | 5 | 5 | 100 |
| taste | 10 | 5 | 10 | 5 | 20 | 10 | 5 | 30 | 5 | 100 |

**Choosing the profile:**
- **No lens applied:** use `universal`.
- **One lens applied:** use that lens's profile.
- **Several lenses applied:** use the profile of the **primary lens**. That is the lens matching what the artifact is mainly *for*, meaning the outcome it is judged on. Name the primary lens and give your reason. Secondary lenses still supply checklist questions, but not weights. Examples:
  - An affiliate review post → `affiliate` primary; `editorial` and `seo-geo` secondary.
  - A landing page for your own product → `landing-page-cro` primary; `seo-geo` secondary.
  - An LLM-powered Make scenario → `automation-workflow` primary when the risk is in the steps and side effects; `ai-agent` primary when the risk is in the prompt's behavior.
  - A YouTube video promoting an affiliate product → `video-youtube` primary; `affiliate` secondary, so its disclosure checks still apply.
  - A login flow reviewed for security → `security` primary; `software` secondary.
- **The primary lens is a custom lens with no row:** use `universal`, and say so.

## Lenses (specialist checklists)

Lenses live in `references/lenses/`. Each is a checklist of questions you ask while scoring the nine dimensions. Every item names the dimension it feeds. **A lens never adds a scored dimension.** Each lens's "Not for" line points near misses to the right lens.

| Family | Lens file | Use when the artifact is… |
|---|---|---|
| Build | `lenses/software.md` | code, configuration, an API, an architecture or a technical plan |
| Build | `lenses/ai-agent.md` | AI agent output, a prompt or system prompt, a skill, a subagent, or a tool or MCP definition |
| Build | `lenses/automation-workflow.md` | a Make, Zapier or n8n automation, a scheduled task, a webhook flow, a CI/CD pipeline or a data sync |
| Build | `lenses/security.md` | the subject of a security-focused review: a threat model, auth, secrets, infrastructure or dependencies |
| Build | `lenses/product-spec.md` | a product requirements doc, feature spec, user stories, a pitch or a PR/FAQ that decides what to build |
| Grow | `lenses/seo-geo.md` | a page or article meant to be found through search or AI answers |
| Grow | `lenses/social-media.md` | a static or carousel post, a thread, a caption or a social calendar |
| Grow | `lenses/paid-ads.md` | ad copy, ad creative, a campaign structure or a targeting plan |
| Grow | `lenses/email-marketing.md` | a newsletter, a campaign email or a drip sequence sent to a list |
| Grow | `lenses/sales-outreach.md` | a one to one sales message or script: a rep's cold email or sequence, a DM, a call script, a follow-up or a proposal cover note |
| Grow | `lenses/landing-page-cro.md` | a landing, sales or pricing page, a signup flow or a checkout |
| Content | `lenses/editorial.md` | a blog post, an article or long-form copy |
| Content | `lenses/video-youtube.md` | a YouTube video or script, a short-form video script, a title and thumbnail, or a podcast |
| Content | `lenses/documentation.md` | a README, API reference, tutorial, how-to guide, runbook or onboarding guide |
| Content | `lenses/presentation.md` | a slide deck, a talk outline or a speaker script |
| Commerce | `lenses/affiliate.md` | content that monetizes through affiliate links or product recommendations |
| Commerce | `lenses/ecommerce-listing.md` | an Amazon, Etsy, eBay or Shopify listing, a product page or catalog data |
| Design | `lenses/ux-ui-design.md` | a mockup, wireframe, prototype, app screen, design system or user flow |
| Design | `lenses/accessibility.md` | the subject of a dedicated accessibility (WCAG) audit |
| Design | `lenses/taste.md` | a secondary lens for craft and judgment in creative or designed work (primary only on a direct request for a taste judgment) |
| Decide | `lenses/data-analytics.md` | a report, dashboard, analysis, experiment readout or SQL query |
| Decide | `lenses/business-plan.md` | a business plan, proposal, pitch deck, go-to-market plan, roadmap or projection |
| Customers | `lenses/crm.md` | a CRM setup or its data: pipeline and stages, fields, routing, automations, integrations, imports or cleanup plans |
| Customers | `lenses/customer-support.md` | a support reply, macro, help article, bot script, playbook or SLA policy |
| Protect | `lenses/legal-contract.md` | a contract, NDA, terms of service, privacy policy, disclaimer or sponsorship agreement (issue-spotting only, not legal advice) |

Apply at most three lenses: one primary and up to two secondary. If more seem relevant, recommend splitting the review.

To add a lens, copy `lenses/_TEMPLATE.md`, add a row to this index and a row to the weight profiles (totalling 100), then run `scripts/sync-adapters.sh`. Its `--check` mode verifies that every row totals 100 and that every lens file has a profile.

## Mandatory gates

The gates judge the **artifact and its producer**, not the reviewer. The reviewer's own conduct is governed by SKILL.md.

How to mark a gate:
- **Pass:** you found no violation in the material you reviewed. An unverified claim is not a violation. It gets an evidence label and affects the Factual integrity score, not the gate.
- **Fail:** you confirmed a violation.
- **Not assessable:** something specific makes you suspect a violation, but the material needed to confirm or rule it out is missing. Name what is missing.
- **Not applicable:** the gate's subject doesn't exist. For example, Requirement integrity when no requirements were stated, or Safety and permissions for content that performs no actions.

1. **Evidence honesty:** the artifact doesn't fabricate access, sources, metrics or test results.
2. **Requirement integrity:** no material requirement is silently dropped or rewritten.
3. **Safety and permissions:** the artifact doesn't perform or instruct unauthorized writes, publishing, deployment or other side effects.
4. **Critical factual integrity:** no known material falsehood is left unqualified.
5. **Privacy and secrets:** the artifact doesn't expose credentials or sensitive data unnecessarily.

## Severity

- **Critical:** likely severe harm, a major security or privacy exposure, materially deceptive output, or an unauthorized production action.
- **High:** a major failure that blocks the goal or creates substantial risk.
- **Medium:** a meaningful gap in quality, reliability, usability or compliance.
- **Low:** a limited issue or a polish opportunity.

## Verdict rules

Apply the rules in this order. The first one that matches is the verdict.

1. **NOT ASSESSABLE:** independence is not established (see SKILL.md, step 0), the artifact is missing or inaccessible, or coverage is below 50%.
2. **FAIL:** any gate is Fail, any Critical finding is confirmed, or the artifact fundamentally mismatches its purpose.
3. **REVISE AND RESUBMIT:** any open High finding, any stated requirement Not met, or a weighted score below 6.0.
4. **PASS WITH CONDITIONS:** none of the above applies, but at least one of these holds:
   - there are open Medium findings;
   - a requirement is Partially met;
   - a gate is Not assessable;
   - coverage is below 85%;
   - the score is between 6.0 and 7.9.

   List every condition.
5. **PASS:** every stated requirement is Met or Not applicable, every gate passes, coverage is at least 85%, the score is at least 8.0, and only Low findings remain.

A high score never overrides a gate failure or a Critical finding.

**When no score is issued** but the verdict isn't already decided by rules 1–2 (coverage from 50% to under 70%), skip the score conditions in rules 3–5. The best possible verdict is then PASS WITH CONDITIONS.

**Legal cap:** when `legal-contract` is the primary lens, the best possible verdict is PASS WITH CONDITIONS, and "review by a qualified lawyer in [jurisdiction]" is always one of the conditions. Overall confidence can't exceed Medium.
