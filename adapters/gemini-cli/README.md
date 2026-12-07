# Gemini CLI adapter

## 1. Install
```bash
# from a clone of this repo, inside your project
/path/to/no-one-in-the-room/install.sh --platform gemini-cli --dir .

# or in one line, with no clone (needs the GitHub CLI logged in with access to the repo)
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh | bash -s -- --platform gemini-cli
```

This installs the skill folder (`SKILL.md` and `references/`) to `.gemini/skills/no-one-in-the-room/`. Rerunning is safe. The installer never overwrites a changed install without `--force`, and never touches a folder that isn't this skill. Add `--uninstall` to remove it.

## 2. Register the reviewer
Confirm the skill is discovered with `/skills list`. Gemini CLI has no agent file this package can safely write. Create a custom subagent in the format your installed version documents, and use the text of `core/agent-prompt.md` as its instructions.

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md
- https://github.com/google-gemini/gemini-cli/blob/main/docs/core/subagents.md
