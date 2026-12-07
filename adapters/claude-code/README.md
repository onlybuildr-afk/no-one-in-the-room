# Claude Code adapter

## 1. Install
```bash
# from a clone of this repo, inside your project
/path/to/no-one-in-the-room/install.sh --platform claude-code --with-agent --dir .

# or in one line, with no clone (needs the GitHub CLI logged in with access to the repo)
gh api -H "Accept: application/vnd.github.raw" repos/onlybuildr-afk/no-one-in-the-room/contents/install.sh | bash -s -- --platform claude-code --with-agent
```

This installs the skill folder (`SKILL.md` and `references/`) to `.claude/skills/no-one-in-the-room/`. Rerunning is safe. The installer never overwrites a changed install without `--force`, and never touches a folder that isn't this skill. Add `--uninstall` to remove it.

## 2. Register the reviewer
`--with-agent` writes `.claude/agents/no-one-in-the-room.md` (source: `adapters/claude-code/.claude/agents/`, rendered from `core/agent-prompt.md`). Its tools are `Read, Grep, Glob, Skill, WebFetch, WebSearch`. `Skill` lets it load your other skills, and the web tools let it check official docs. Remove any of them to narrow access. Use `--global` to install into `~/.claude` for every project.

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/sub-agents
