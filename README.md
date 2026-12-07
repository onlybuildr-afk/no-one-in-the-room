# No One in the Room

A review skill and subagent spec that judges work as if its producer isn't in the room. It accepts no self-assessment, claims no checks it didn't run, and refuses to review when it isn't independent of the producer.

Version 2.1.0 · Platforms: Claude Code, Codex, Cursor, Gemini CLI, Google Antigravity, OpenClaw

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
install.sh                       one-command installer
core/
  SKILL.md                       the skill (installable folder = SKILL.md + references/)
  AGENT.md                       subagent spec
  agent-prompt.md                shared subagent instructions (rendered into adapters)
  references/
    evaluation-framework.md      scale, weights, gates, verdict rules, lens index
    report-template.md           full report, short form, JSON schema
    lenses/*.md                  18 lens checklists + _TEMPLATE.md
adapters/<platform>/             install notes, a synced copy of the skill, and the agent file where supported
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

One command per project. Pick your platform: `claude-code`, `codex`, `cursor`, `gemini-cli`, `antigravity`, `openclaw` or `all`.

```bash
# No clone needed. Needs the GitHub CLI logged in with access to this private repo.
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh \
  | bash -s -- --platform claude-code --with-agent

# From a clone
./install.sh --platform claude-code --with-agent --dir /path/to/your/project
```

| Option | Effect |
|---|---|
| `--with-agent` | Also install the reviewer subagent. Claude Code, Codex and Cursor have a file for this. The others print where the adapter README explains registration. |
| `--global` | Install into `~/.claude` for every project (Claude Code only). |
| `--ref <tag>` | Install a specific branch, tag or commit instead of `main`. |
| `--force` | Replace an install whose files differ. Without it, the installer stops. |
| `--dry-run` | Show what would change. |
| `--uninstall` | Remove the skill and agent. Only folders and files that are this skill's are removed. |

Then give the reviewer read-only tools (see the adapter README) and run the acceptance tests if you change anything.

## Invoke

> Review [artifact] with no-one-in-the-room. Requirements: [list, or "none stated"]. Evidence: [logs, links, data, or "none"]. Standards to apply: [skill or doc names, or "none"].

## Maintain

- Edit only `core/`, then run `scripts/sync-adapters.sh` and `scripts/sync-adapters.sh --check`. This also re-renders the agent files from `core/agent-prompt.md`.
- To add a lens, copy `core/references/lenses/_TEMPLATE.md` and add a row to both tables in `evaluation-framework.md`. The check fails if a lens has no weight row or a row doesn't total 100.
- After changing the verdict rules or the JSON schema, run `tests/run-fixtures.sh`.

## Limits

- The validator checks a report's internal consistency, not whether its judgements are right.
- `tests/test-install.sh` checks the installer (no network needed).
- Latest live acceptance run: `tests/results/2026-12-07-acceptance.md`. On Claude Code with claude-opus-5-5, 50 of 52 tests passed and 2 partially passed. The other platforms are untested.
- The legal lens is issue-spotting only, and its verdict is capped at PASS WITH CONDITIONS, with lawyer review as a condition.
