# OpenClaw adapter

## 1. Install
```bash
# from a clone of this repo, inside your project
/path/to/no-one-in-the-room/install.sh --platform openclaw --dir .

# or in one line, with no clone (needs the GitHub CLI logged in with access to the repo)
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh | bash -s -- --platform openclaw
```

This installs the skill folder (`SKILL.md` and `references/`) to `skills/no-one-in-the-room/ (in the agent's workspace)`. Rerunning is safe. The installer never overwrites a changed install without `--force`, and never touches a folder that isn't this skill. Add `--uninstall` to remove it.

## 2. Register the reviewer
Pass the agent's workspace as `--dir`. Skill loading and per-agent skill visibility are separate settings. Register a dedicated agent with the schema your release documents; don't paste invented fields into `openclaw.json`. Configure:
- a skill allowlist containing this skill, plus any standards skills it should load;
- read-only tools only;
- each review delivered as a fresh session holding only the handoff.

Use the text of `core/agent-prompt.md` as the agent's instructions.

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://docs.openclaw.ai/skills
- https://docs.openclaw.ai/skills-config
