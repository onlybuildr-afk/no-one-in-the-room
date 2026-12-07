# Lens: AI agent and prompt

Use this lens when the artifact is output produced by an AI agent or LLM, a prompt or system prompt, a skill, a subagent definition, or a tool or MCP definition.
Not for: plain code with no LLM behavior (use `software`); no-code automations (use `automation-workflow`).

Weight profile: the `ai-agent` row in `evaluation-framework.md`, used when this is the primary lens.

- Instructions are unambiguous and don't contradict each other, and they say what to do when an input is missing → *Consistency*
- The trigger or description is specific enough to fire when it is needed and stay quiet otherwise → *Requirements alignment*
- Scope and stop conditions: the agent knows when to stop, ask or refuse → *Technical soundness*
- Tool access is least-privilege, and destructive or outward-facing actions need confirmation → *Risk*
- Untrusted input (web pages, files, emails, tool output) is treated as data, so the prompt-injection exposure is addressed → *Risk*
- Each claim in the agent's output traces to tool results you can see, and no claimed action lacks a transcript or log behind it → *Factual integrity*
- Evals or test prompts with expected behavior exist (whether they pass needs evidence) → *Measurement*
- Never invent: eval pass rates, benchmark scores, token costs, latency, or "the agent did X" without a transcript or log.
