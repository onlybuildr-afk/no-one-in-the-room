# Lens: Legal document and contract

Use this lens when the artifact is a contract, NDA, terms of service, privacy policy, cookie policy, disclaimer, affiliate or sponsorship agreement, or a website's legal pages.
Not for: checking that an affiliate disclosure is placed correctly on a content page (use `affiliate`); data-security controls (use `security`).

Weight profile: the `legal-contract` row in `evaluation-framework.md`, used when this is the primary lens.

**Limits of this lens. Read these first:**
- This is an issue-spotting review, **not legal advice**. Say so in the report summary.
- Never conclude that a document "is legal", "is enforceable", "is compliant" or "protects you". Write "issues a qualified lawyer should confirm" instead.
- The jurisdiction must be stated. If it isn't, record it as an Assumption and cap every dimension's confidence at Low.
- Cite a law, regulation or section number only if you verified it in this review, with the date checked. Otherwise describe the topic, for example "data-subject access rights", without a citation.
- The verdict rules cap this lens at PASS WITH CONDITIONS. Review by a qualified lawyer is always a condition.

**Checklist:**
- Parties, effective date, term, renewal and termination are identified, and signature or acceptance blocks are present → *Completeness*
- Defined terms are used consistently, and no clause contradicts another → *Consistency*
- Money and exposure: payment terms, liability caps, indemnities, warranties and their disclaimers → *Risk*
- IP ownership, licenses and confidentiality: who owns what, and for how long → *Risk*
- One-sided, vague or missing protections are flagged for the side the user represents → *Strategic effectiveness*
- Governing law, venue and dispute resolution are stated → *Requirements alignment*
- Policy documents list what they must (for a privacy policy: data collected, purposes, sharing, retention, user rights, contact), checked against the stated jurisdiction → *Factual integrity*
- Plain-language readability for the intended signer or reader → *Audience*
- Never invent: case law, statute numbers, regulatory deadlines, fine amounts, or claims that "this is standard" without a source.
