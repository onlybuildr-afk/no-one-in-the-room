# Lens: Documentation

Use this lens when the artifact is documentation people use to get something done: a README, API or SDK reference, tutorial, how-to guide, runbook, onboarding guide or changelog.
Not for: a blog post or article (use `editorial`); a product requirements doc (use `product-spec`); the content of an in-app screen (use `ux-ui-design`).

Weight profile: the `documentation` row in `evaluation-framework.md`, used when this is the primary lens.

Practitioner frameworks below are expectations, not stated requirements. Label findings from them Inference and name the source.

- Each page serves one reader need and doesn't mix them: learning by doing (tutorial), finishing a task (how-to guide), looking something up (reference), or understanding why (explanation). Diátaxis names these four → *Audience*
- A reader who follows the steps in order reaches the stated result. Prerequisites, versions and permissions come before the first step → *Completeness*
- Commands, parameters, defaults and outputs match the code or product. Check against the source when you have it, and label it Verified only for what you checked → *Factual integrity*
- Code samples are complete and copy-pasteable, and the output shown is what they produce. Run them only in an execution-tested review → *Technical soundness*
- The reference covers every parameter, error and edge case that exists, and says what is not covered → *Completeness*
- Troubleshooting covers the failures a first-time user will hit, with the symptom first and the fix second → *Audience*
- The page states which version it applies to and when it was last checked. Nothing promises features that don't exist yet (Google's style guide: don't pre-announce) → *Risk*
- Style is consistent with the project's guide, or with Google's developer style guide if none exists: second person, active voice, conditions before instructions, sentence case headings, numbered lists for sequences, descriptive link text, alt text on images, unambiguous dates → *Consistency*
- Links resolve and anchors exist. Check this only if you can fetch them → *Technical soundness*
- Secrets, tokens and internal hostnames in examples are placeholders → *Risk*

Practitioner sources (checked 2026-12-08):
- Daniele Procida, Diátaxis: https://diataxis.fr/
- Google developer documentation style guide, highlights: https://developers.google.com/style/highlights

Never invent: that a command works, a version number, a default value, an error message or a page's traffic or search rank.
