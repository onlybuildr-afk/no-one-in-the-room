# Codex adapter

## 1. Install
```bash
# from a clone of this repo, inside your project
/path/to/no-one-in-the-room/install.sh --platform codex --with-agent --dir .

# or in one line, with no clone (needs the GitHub CLI logged in with access to the repo)
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh | bash -s -- --platform codex --with-agent
```

This installs the skill folder (`SKILL.md` and `references/`) to `.agents/skills/no-one-in-the-room/`. Rerunning is safe. The installer never overwrites a changed install without `--force`, and never touches a folder that isn't this skill. Add `--uninstall` to remove it.

## 2. Register the reviewer
`--with-agent` writes `.codex/agents/no-one-in-the-room.toml` (rendered from `core/agent-prompt.md`). Check the fields against your Codex release.

Optional `AGENTS.md` guidance, so the main agent delegates instead of grading its own work:

```markdown
When an independent review is requested, delegate to `no-one-in-the-room`.
Pass the artifact, requirements and evidence explicitly. Never review your own
work inline, and never ask the reviewer to implement its recommendations.
```

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://developers.openai.com/codex/concepts/customization
- https://developers.openai.com/codex/guides/agents-md
