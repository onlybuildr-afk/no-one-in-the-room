# Gemini CLI adapter

## 1. Install the skill
Copy this adapter's pre-synced skill folder, or `core/SKILL.md` plus `core/references/`, to `.gemini/skills/no-one-in-the-room/ (a project-local candidate; confirm with `/skills list`)`. Copy the whole folder.

## 2. Register the reviewer
Use this as the custom subagent's instructions, in the custom-agent format your installed version documents:

```text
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

## 3. Access
Grant read access to the artifact, your other installed skills, the project's reference files and web docs. Keep write, send and publish tools off. Instructions are not a sandbox: confirm in your installed version that the restrictions actually apply.

## Docs
- https://github.com/google-gemini/gemini-cli/blob/main/docs/cli/skills.md
- https://github.com/google-gemini/gemini-cli/blob/main/docs/core/subagents.md
