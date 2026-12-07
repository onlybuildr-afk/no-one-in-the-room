# Google Antigravity adapter

## 1. Install
```bash
# from a clone of this repo, inside your project
/path/to/no-one-in-the-room/install.sh --platform antigravity --dir .

# or in one line, with no clone (needs the GitHub CLI logged in with access to the repo)
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh | bash -s -- --platform antigravity
```

This installs the skill folder (`SKILL.md` and `references/`) to `.agents/skills/no-one-in-the-room/`. Rerunning is safe. The installer never overwrites a changed install without `--force`, and never touches a folder that isn't this skill. Add `--uninstall` to remove it.

## 2. Register the reviewer
Antigravity invokes subagents through the host, so a file won't register one. Start a fresh subagent whose prompt is the text of `core/agent-prompt.md` followed by the handoff:

```text
Artifact:
Purpose and audience:
Requirements:
Evidence:
Standards to apply (skills or docs):
```

If your release supports reusable subagent definitions, store it there.

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://antigravity.google/docs/skills/
- https://antigravity.google/docs/subagents
