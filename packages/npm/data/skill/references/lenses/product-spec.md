# Lens: Product spec

Use this lens when the artifact is a product requirements doc, feature spec, user story set, pitch, one-pager or PR/FAQ that decides what to build.
Not for: a business plan or go-to-market plan (use `business-plan`); code or an architecture design (use `software`); a mockup (use `ux-ui-design`).

Weight profile: the `product-spec` row in `evaluation-framework.md`, used when this is the primary lens.

Practitioner frameworks below are expectations, not stated requirements. Label findings from them Inference and name the source.

- The problem is stated before the solution, ideally as one specific story showing why the status quo fails. A solution with no problem, or a problem with no solution, is not ready to build (Shape Up's pitch) → *Requirements alignment*
- Value risk: the spec says why customers would choose this, and what evidence supports it. Evidence is separated from hope → *Strategic effectiveness*
- Usability risk: the spec says how a user will figure the feature out, or says that this is unaddressed (Cagan's four risks) → *Audience*
- Feasibility risk: engineering effort, dependencies and unknown technology are named, with who weighed in → *Technical soundness*
- Viability risk: go-to-market fit, legal and contract limits, cost to acquire and serve, monetization and brand fit are each addressed or marked unaddressed → *Risk*
- Scope is bounded: an appetite or time limit, explicit no-gos, and the "rabbit holes" that could swallow the effort (Shape Up) → *Completeness*
- Acceptance criteria are testable: two people would agree whether each one is met. Edge cases, error states and permissions are covered → *Completeness*
- Success is defined by a measurable outcome, with how and when it will be measured → *Measurement*
- Open questions are listed with an owner. Assumptions are marked as assumptions → *Factual integrity*
- Requirements, solution ideas and nice-to-haves are kept apart, and priorities don't contradict each other → *Consistency*

Practitioner sources (checked 2026-12-08):
- Marty Cagan, The Four Big Risks (Dec 4, 2017): https://www.svpg.com/four-big-risks/
- Ryan Singer, Shape Up, "Write the pitch": https://basecamp.com/shapeup/1.5-chapter-06

Never invent: customer research findings, quotes, market sizes, adoption or conversion targets, effort estimates, or who agreed to what.
