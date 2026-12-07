# Lens: Security

Use this lens when the artifact is the subject of a security-focused review: a threat model, an auth flow, secret handling, an infrastructure or cloud config, a dependency audit or a pre-launch security check.
Not for: general code review (use `software`, which already covers basic security).

Weight profile: the `security` row in `evaluation-framework.md`, used when this is the primary lens.

- Authentication and authorization hold at every entry point, and no security decision relies on client-side checks → *Technical soundness*
- Input handling covers injection (SQL, command, template, prompt), XSS, SSRF and path traversal → *Risk*
- Secrets: none hard-coded, logged or shipped to clients, and there is a rotation path → *Risk*
- Data: encryption in transit and at rest, minimal personal data, a stated retention period → *Risk*
- Vulnerable dependencies checked against an advisory source, with the date checked → *Factual integrity*
- The attack surface or threat model is documented, and security events are logged → *Completeness*
- Never invent: exploitability you didn't demonstrate in an authorized sandbox. Never write "no vulnerabilities", only "none found by [method]". Describe a vulnerability's class and location, and don't include working exploit payloads in the report.
