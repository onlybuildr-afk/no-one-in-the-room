# Lens: Accessibility

Use this lens when the artifact is the subject of a dedicated accessibility audit (for example against WCAG 2.2 AA) of a site, app, document or design.
Not for: a general design critique (use `ux-ui-design`).

Weight profile: the `accessibility` row in `evaluation-framework.md`, used when this is the primary lens.

- The conformance target and its legal context are stated → *Requirements alignment*
- Perceivable: text alternatives, captions, contrast measured (4.5:1 for body text, 3:1 for large text and UI) → *Audience*
- Operable: full keyboard use, visible focus, no keyboard traps, adequate target size → *Audience*
- Understandable: labels, errors identified and explained, consistent navigation → *Audience*
- Robust: semantic HTML, ARIA used correctly, name, role and value exposed → *Technical soundness*
- The method is stated (automated scan, manual review, assistive technology). Automated tools catch only some issues → *Measurement*
- Never invent: "WCAG compliant" from an automated scan alone. Cite a success-criterion number only when you are sure of it.
