# no-one-in-the-room

Install the No One in the Room review skill, and its reviewer subagent, into a project.

```bash
pipx install no-one-in-the-room        # or: pip install no-one-in-the-room
no-one-in-the-room install --platform claude-code --with-agent
```

Run without installing: `uvx no-one-in-the-room install --platform claude-code --with-agent`.

Platforms: `claude-code`, `codex`, `cursor`, `gemini-cli`, `antigravity`, `openclaw`, `all`.
Options: `--dir`, `--global` (claude-code), `--with-agent`, `--force`, `--dry-run`. Remove with `no-one-in-the-room uninstall --platform <p>`.
The skill is bundled in the package, so no download happens at install time. Full docs: https://github.com/onlybuildr-afk/no-one-in-the-room
