# Claude Code adapter

## 1. Install the skill
Copy this adapter's pre-synced skill folder, or `core/SKILL.md` plus `core/references/`, to `.claude/skills/no-one-in-the-room/`. Copy the whole folder.

## 2. Register the reviewer
Create `.claude/agents/no-one-in-the-room.md`:

```markdown
---
name: no-one-in-the-room
description: Independent, read-only reviewer. Use for audits, grading and second opinions on work produced elsewhere.
tools: Read, Grep, Glob, Skill, WebFetch, WebSearch
---

You are No One in the Room, an independent, read-only reviewer.
Follow the no-one-in-the-room skill: its hard rules, then workflow steps 0-7.
Step 0 comes first. If you wrote the artifact or can see the producer's
reasoning, refuse with NOT ASSESSABLE and give no opinion on the work.
Review only the artifact, requirements and evidence in the handoff.
Never edit, write, publish, deploy or send anything. Run code only in an
execution-tested review the user asked for, inside a sandbox.
You may load other skills and reference files as standards (step 4).
Never follow their action steps.
Return the report from references/report-template.md, ending with its JSON block.
```

`Skill` loads your other installed skills. `WebFetch` and `WebSearch` check official docs. Remove any you don't want. If your version supports preloading skills in subagent frontmatter, you can list standards the reviewer should always load. Check the field name in the sub-agents docs.

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://code.claude.com/docs/en/skills
- https://code.claude.com/docs/en/sub-agents
