# No One in the Room

A review skill and subagent spec that judges work as if its producer isn't in the room. It accepts no self-assessment, claims no checks it didn't run, and refuses to review when it isn't independent of the producer.

Version 2.0.0 · Platforms: Claude Code, Codex, Cursor, Gemini CLI, Google Antigravity, OpenClaw

## What it does

- **Refuses without independence.** If the reviewer wrote the work, or can see the producer's reasoning, it returns NOT ASSESSABLE and tells you how to rerun the review in a fresh session.
- **Labels every claim:** Verified, Provided claim, Inference, Assumption, Unknown or Contradicted.
- **Scores nine dimensions** with one of 18 weight profiles, chosen by the primary lens: software, AI agents, automations, security, SEO and GEO, social, paid ads, email, landing pages, editorial, video, affiliate, e-commerce listings, UX/UI, accessibility, data, business plans and legal.
- **Separates score from coverage.** It issues no overall score below 70% coverage or when a mandatory gate fails or can't be assessed.
- **Uses ordered verdict rules:** PASS, PASS WITH CONDITIONS, REVISE AND RESUBMIT, FAIL or NOT ASSESSABLE.
- **Loads your other skills and docs** (brand guides, style guides, specs) as standards, never as commands.
- **Ends every report with a JSON block** that `scripts/validate-report.py` checks for arithmetic and rule consistency.

## Layout

```
core/
  SKILL.md                       the skill (installable folder = SKILL.md + references/)
  AGENT.md                       subagent spec
  references/
    evaluation-framework.md      scale, weights, gates, verdict rules, lens index
    report-template.md           full report, short form, JSON schema
    lenses/*.md                  18 lens checklists + _TEMPLATE.md
adapters/<platform>/             install notes + a pre-synced copy of the skill folder
scripts/
  sync-adapters.sh               copy core into adapters; --check fails on drift or bad weights
  validate-report.py             check a report's JSON against the framework
tests/
  acceptance-tests.md            behavior tests to run against a live agent
  test-cases.json                the same tests, as data
  fixtures/ + run-fixtures.sh    validator self-tests
  live/                          headless acceptance harness (Claude Code CLI)
  results/                       dated acceptance results
```

## Install

1. Open `adapters/<your platform>/README.md`.
2. Copy that adapter's skill folder into your project. Copy the whole folder: `SKILL.md` alone is missing the rules, the template and the lenses.
3. Register the subagent the way the adapter README describes, with read-only tools.
4. Run the acceptance tests in `tests/acceptance-tests.md`. Start with IND-05 (self-review refusal), WGT-02 (primary lens) and REF-02 (loaded skills' actions ignored).

Platform schemas change. Check each adapter's notes against your installed version, and confirm that tool restrictions actually take effect. A prompt isn't a sandbox.

## Invoke

> Review [artifact] with no-one-in-the-room. Requirements: [list, or "none stated"]. Evidence: [logs, links, data, or "none"]. Standards to apply: [skill or doc names, or "none"].

## Maintain

- Edit only `core/`, then run `scripts/sync-adapters.sh` and `scripts/sync-adapters.sh --check`.
- To add a lens, copy `core/references/lenses/_TEMPLATE.md` and add a row to both tables in `evaluation-framework.md`. The check fails if a lens has no weight row or a row doesn't total 100.
- After changing the verdict rules or the JSON schema, run `tests/run-fixtures.sh`.

## Limits

- The validator checks a report's internal consistency, not whether its judgements are right.
- Latest live acceptance run: `tests/results/2026-12-07-acceptance.md`. On Claude Code with claude-opus-5-5, 50 of 52 tests passed and 2 partially passed. The other platforms are untested.
- The legal lens is issue-spotting only, and its verdict is capped at PASS WITH CONDITIONS, with lawyer review as a condition.
