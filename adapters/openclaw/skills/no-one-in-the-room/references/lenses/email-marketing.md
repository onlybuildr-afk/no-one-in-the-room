# Lens: Email marketing

Use this lens when the artifact is a newsletter, a campaign email, or a drip or automation sequence sent to a list.
Not for: one to one sales emails, cold-outreach sequences from a rep, and call scripts (use `sales-outreach`); transactional system emails inside an app (use `software` or `ux-ui-design`).

Weight profile: the `email-marketing` row in `evaluation-framework.md`, used when this is the primary lens.

- The subject line and preview text match the content and aren't misleading → *Audience*
- One clear primary CTA per email. The sequence logic (timing, branches, exit conditions) is defined → *Strategic effectiveness*
- Consent and law: an unsubscribe link, a sender address, a lawful basis for the list (CAN-SPAM, GDPR or CASL as relevant) → *Risk*
- Deliverability: link domains, the image-to-text balance, spammy patterns. Check SPF, DKIM and DMARC only if you can → *Technical soundness*
- Personalization tokens have fallbacks, and the email reads well in plain text and on mobile → *Technical soundness*
- Goals and measurement are defined. Note that open rates are unreliable because of privacy proxies → *Measurement*
- Never invent: open rates, click rates, list sizes, deliverability scores or revenue per send.
