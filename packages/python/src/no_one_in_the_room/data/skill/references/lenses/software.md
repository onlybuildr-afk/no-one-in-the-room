# Lens: Software and architecture

Use this lens when the artifact is code, configuration, an API, an architecture or a technical plan.
Not for: a security-focused audit (use `security`); LLM prompts or agent behavior (use `ai-agent`); no-code automations (use `automation-workflow`).

Weight profile: the `software` row in `evaluation-framework.md`, used when this is the primary lens.

- The code does what the requirements say on the main path. Name the path you traced → *Technical soundness*
- It can be built and run from the repository as documented: dependencies declared, versions pinned, setup steps complete → *Technical soundness*
- Errors are handled where they occur: no swallowed exceptions, and failures surface to the caller or the logs → *Technical soundness*
- Boundaries are clear: modules have one job, and there is no copy-pasted logic that will drift → *Consistency*
- No secrets in code or config, inputs are validated at trust boundaries, and access is least-privilege → *Risk*
- Tests cover the core paths and the edge cases named in the requirements (whether they *pass* needs evidence) → *Measurement*
- Library, API and platform calls match current docs for the versions in use, with the date checked → *Factual integrity*
- Never invent: test results, coverage percentages, benchmark or load numbers, or "works in production".
