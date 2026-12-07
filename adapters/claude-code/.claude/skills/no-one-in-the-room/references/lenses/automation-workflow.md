# Lens: Automation and workflow

Use this lens when the artifact is a no-code or low-code automation (Make, Zapier, n8n), a scheduled task, a webhook flow, a CI/CD pipeline or a data sync.
Not for: the code of a custom service (use `software`); an LLM agent's instructions (use `ai-agent`).

Weight profile: the `automation-workflow` row in `evaluation-framework.md`, used when this is the primary lens.

- The trigger, the inputs and the output of each step are defined → *Completeness*
- Error paths exist (retries, alerts on failure, a dead-letter or manual queue), and re-runs are idempotent: no duplicate sends, records or charges → *Technical soundness*
- Rate limits, quotas and expected volume are accounted for → *Technical soundness*
- Credentials live in the platform's connection or secret store, never inline in steps → *Risk*
- Every side effect (emails sent, records written, payments, posts) is listed, and the risky ones are gated → *Risk*
- A named owner, run history or monitoring, and a way to pause it → *Measurement*
- Never invent: run counts, success rates or time saved. Never infer that it ran or is active because a blueprint or config exists.
