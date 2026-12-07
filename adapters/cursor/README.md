# Cursor adapter

## 1. Install
```bash
# from a clone of this repo, inside your project
/path/to/no-one-in-the-room/install.sh --platform cursor --with-agent --dir .

# or in one line, with no clone (needs the GitHub CLI logged in with access to the repo)
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh | bash -s -- --platform cursor --with-agent
```

This installs the skill folder (`SKILL.md` and `references/`) to `.cursor/skills/no-one-in-the-room/`. Rerunning is safe. The installer never overwrites a changed install without `--force`, and never touches a folder that isn't this skill. Add `--uninstall` to remove it.

## 2. Register the reviewer
`--with-agent` writes `.cursor/agents/no-one-in-the-room.md` (rendered from `core/agent-prompt.md`). That only helps where your build supports custom agents. If it doesn't, open a new chat, invoke the skill there, and paste only the artifact, requirements and evidence. The new chat is what makes step 0 pass.

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://cursor.com/changelog/2-4 (feature announcement; check the current docs for your build)
