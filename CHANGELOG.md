# Changelog

## 2.2.0
Seven new lenses (25 in total). Framework version 2.1.
- New lenses with their own weight profiles: `documentation`, `product-spec`, `sales-outreach`, `presentation`, `crm`, `customer-support` and `taste`. Each checklist is grounded in published practitioner frameworks, cited with the date checked.
- Existing lens checklists and weights are unchanged. Routing lines in `email-marketing` and `business-plan` now point to the new lenses where they overlap.
- Clearer arithmetic: a worked example for coverage, weighted score and overall confidence, a recompute step before the report is written, and a stricter rule that a delegated report is relayed whole with its JSON block.
- `presentation` now excludes personal speeches and toasts.
- Live tests: scenarios S26 to S33 for the new lenses, `--repeat` in the runner and a delegation check. All 33 live scenarios validate.

## 2.1.1
First release published to PyPI, npm and Homebrew. The 2.1.0 tag on GitHub never reached a package registry, because the release workflow failed before publishing.
- Fix the npm publish step in the release workflow, which read `packages/npm` as a GitHub repository instead of a folder.
- Move the workflows to Node 24 versions of the GitHub actions.
- No change to the skill, the installers or the validator.

## 2.1.0
- `install.sh`: a one-command install per platform, or `all`. It works from a clone, or with no clone through `gh api ... | bash`.
  - Options: `--with-agent`, `--global` (Claude Code), `--ref`, `--force`, `--dry-run` and `--uninstall`.
  - It refuses to overwrite a changed install without `--force`, and never touches a folder that isn't this skill.
- `no-one-in-the-room validate <report|->` in both packages: the report validator, bundled from `scripts/validate-report.py`, reads from a file or standard input. The npm version needs `python3`.
- Homebrew formula (`Formula/no-one-in-the-room.rb`), installed from this repo as a tap. The release workflow updates its url and checksum.
- `testpypi` workflow: a manual dry run of the PyPI release against test.pypi.org.
- MIT license, declared in both packages.
- Packages: `packages/python` (pip, pipx, uvx) and `packages/npm` (npx). Each bundles the skill and agent files, built from `core/` by `sync-adapters.sh`, with drift checks. `tests/test-install.sh` runs the same checks against all three installers. CI and a release-triggered publish workflow are included.
- Real agent files for Claude Code, Codex and Cursor, rendered from one source (`core/agent-prompt.md`) by `sync-adapters.sh`, with drift checks. The adapter READMEs no longer embed copies of the prompt.

## 2.0.0

Changes from the original 1.0.0 package.

### Fixed
- Installed skills were missing their rules: the adapters copied only `SKILL.md`. The skill is now a self-contained folder, and `scripts/sync-adapters.sh --check` catches drift.
- "NA" (not assessable) and "N/A" (not applicable) are spelled out in full.
- Three overlapping label vocabularies are merged into one.
- The mandatory gates now judge only the artifact. Hard rules govern the reviewer.
- "Do not invent requirements" no longer conflicts with applying professional standards: unstated expectations become findings labelled Inference.
- "Normally FAIL" on a gate failure is now always FAIL.

### Added
- **Independence refusal (step 0).** No review happens if the reviewer wrote the work or can see the producer's reasoning.
- **18 lenses** in 7 families, each with "Not for" routing and its own weight profile. The cap is three lenses per review.
- **Ordered verdict rules** with thresholds. PASS needs a score of 8.0 or more, 85% coverage, all gates passing and only Low findings. When no score is issued, the best verdict is PASS WITH CONDITIONS.
- **Weighted coverage**, and an overall confidence rule.
- Dimensions backed only by Provided claims are capped at 6, and a 9 or 10 needs Verified evidence.
- **Other skills and references** load as standards, with a precedence order. Their action steps are never executed.
- **Legal lens caps:** at best PASS WITH CONDITIONS, confidence at most Medium, and lawyer review always a condition.
- **Report additions:** a short form, a JSON block with fixed dimension keys, `scripts/validate-report.py`, and fixtures.
- **Acceptance tests:** 15 became 50, kept in step with `test-cases.json`.
