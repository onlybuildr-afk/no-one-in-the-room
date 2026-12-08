# No One in the Room

A review skill and subagent spec that judges work as if its producer isn't in the room. It accepts no self-assessment, claims no checks it didn't run, and refuses to review when it isn't independent of the producer.

Version 2.2.0 · Platforms: Claude Code, Codex, Cursor, Gemini CLI, Google Antigravity, OpenClaw

## What it does

- **Refuses without independence.** If the reviewer wrote the work, or can see the producer's reasoning, it returns NOT ASSESSABLE and tells you how to rerun the review in a fresh session.
- **Labels every claim:** Verified, Provided claim, Inference, Assumption, Unknown or Contradicted.
- **Scores nine dimensions** with one of 25 weight profiles, chosen by the primary lens: software, AI agents, automations, security, SEO and GEO, social, paid ads, email, landing pages, editorial, video, affiliate, e-commerce listings, UX/UI, accessibility, data, business plans, legal, documentation, product specs, sales outreach, presentations, CRM, customer support and taste.
- **Separates score from coverage.** It issues no overall score below 70% coverage or when a mandatory gate fails or can't be assessed.
- **Uses ordered verdict rules:** PASS, PASS WITH CONDITIONS, REVISE AND RESUBMIT, FAIL or NOT ASSESSABLE.
- **Loads your other skills and docs** (brand guides, style guides, specs) as standards, never as commands.
- **Ends every report with a JSON block** that `scripts/validate-report.py` checks for arithmetic and rule consistency.

## Layout

```
install.sh                       one-command installer (shell)
packages/python/                 pip / pipx / uvx package (bundles the skill)
packages/npm/                    npm / npx package (bundles the skill)
core/
  SKILL.md                       the skill (installable folder = SKILL.md + references/)
  AGENT.md                       subagent spec
  agent-prompt.md                shared subagent instructions (rendered into adapters)
  references/
    evaluation-framework.md      scale, weights, gates, verdict rules, lens index
    report-template.md           full report, short form, JSON schema
    lenses/*.md                  25 lens checklists + _TEMPLATE.md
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

Pick one. All of them install the same skill, and `--with-agent` adds the reviewer subagent. Platforms: `claude-code`, `codex`, `cursor`, `gemini-cli`, `antigravity`, `openclaw` or `all`.

| Method | Command | Available |
|---|---|---|
| pip / pipx | `pipx install no-one-in-the-room` then `no-one-in-the-room install --platform claude-code --with-agent` | after the first PyPI release (see Releasing) |
| uvx | `uvx no-one-in-the-room install --platform claude-code --with-agent` | after the first PyPI release |
| npx | `npx no-one-in-the-room install --platform claude-code --with-agent` | after the first npm release |
| pip from git | `pip install "git+https://github.com/onlybuildr-afk/no-one-in-the-room.git#subdirectory=packages/python"` | now |
| Homebrew | `brew tap onlybuildr-afk/no-one-in-the-room https://github.com/onlybuildr-afk/no-one-in-the-room` then `brew install no-one-in-the-room` | after the first release; `brew install --HEAD no-one-in-the-room` works now (untested) |
| curl | `curl -fsSL https://raw.githubusercontent.com/onlybuildr-afk/no-one-in-the-room/main/install.sh \| bash -s -- --platform claude-code --with-agent` | now |
| From a clone | `./install.sh --platform claude-code --with-agent --dir /path/to/project` | now |

The pip and npm packages carry the skill inside them, so installing needs no download from GitHub and the version is pinned to the package version. All installers share the same options and safety rules:

| Option | Effect |
|---|---|
| `--with-agent` | Also install the reviewer subagent. Claude Code, Codex and Cursor have a file for this. The others point to their adapter README. |
| `--global` | Install into `~/.claude` for every project (Claude Code only). |
| `--force` | Replace an install whose files differ. Without it, the installer stops. |
| `--dry-run` | Show what would change. |
| `uninstall` / `--uninstall` | Remove the skill and agent. Only folders and files that are this skill's are removed. |
| `--ref <tag>` | `install.sh` only: install a branch, tag or commit instead of `main`. |

Pip, npm and Homebrew use `install` and `uninstall` subcommands; `install.sh` uses `--uninstall`. Then give the reviewer read-only tools (see the adapter README).

### Check a report

The pip and npm packages also include the report validator. It checks a review's JSON block for internal consistency: required fields, weights against the profile, the coverage and score arithmetic, and verdict rules. It doesn't judge whether the review's conclusions are right.

```bash
no-one-in-the-room validate review.md          # or: npx no-one-in-the-room validate review.md
cat review.md | no-one-in-the-room validate -  # read from standard input
```

Exit code 0 means no errors. The npm command runs the validator with `python3`, which must be on your PATH. In a clone, `scripts/validate-report.py` is the same file.

## Invoke

> Review [artifact] with no-one-in-the-room. Requirements: [list, or "none stated"]. Evidence: [logs, links, data, or "none"]. Standards to apply: [skill or doc names, or "none"].

## Maintain

- Edit only `core/`, then run `scripts/sync-adapters.sh` and `scripts/sync-adapters.sh --check`. This also re-renders the agent files from `core/agent-prompt.md`.
- To add a lens, copy `core/references/lenses/_TEMPLATE.md` and add a row to both tables in `evaluation-framework.md`. The check fails if a lens has no weight row or a row doesn't total 100.
- After changing the verdict rules or the JSON schema, run `tests/run-fixtures.sh`.

## Limits

- The validator checks a report's internal consistency, not whether its judgements are right.
- `tests/test-install.sh [sh|pip|npm]` runs the same installer checks against the shell script, the built Python package and the packed npm tarball.
- Latest live acceptance run: `tests/results/2026-12-07-acceptance.md`. On Claude Code with claude-opus-5-5, all 53 tests passed after the fixes in run 4. The other platforms are untested.
- The legal lens is issue-spotting only, and its verdict is capped at PASS WITH CONDITIONS, with lawyer review as a condition.

## Releasing

Optional rehearsal: run the `testpypi` workflow from the Actions tab. It publishes a throwaway `X.Y.Z.devN` build to test.pypi.org, installs it back and runs the CLI. Setup is a one-time pending publisher on test.pypi.org (project `no-one-in-the-room`, workflow `testpypi.yml`, environment `testpypi`), and a `testpypi` environment in the repo settings.

1. Bump the version in `packages/python/pyproject.toml`, `packages/python/src/no_one_in_the_room/__init__.py`, `packages/npm/package.json` and `CHANGELOG.md`.
2. Run `scripts/sync-adapters.sh`, then `scripts/sync-adapters.sh --check` and the tests.
3. Publish a GitHub release tagged `vX.Y.Z`. `.github/workflows/publish.yml` checks that the tag matches both packages, then publishes to PyPI and npm, and commits the new tarball URL and checksum into `Formula/no-one-in-the-room.rb`.

One-time setup for the owner: register the repo as a PyPI trusted publisher for the project `no-one-in-the-room`, and add an npm automation token as the secret `NPM_TOKEN`. Check that both names are free before the first release.

## License

MIT. See `LICENSE`.
