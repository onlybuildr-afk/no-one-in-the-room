# Lens: CRM and sales operations

Use this lens when the artifact is a CRM setup or its data: a pipeline and stage design, property or field schema, lead routing or scoring rules, automations and workflows, an integration or sync, an import file, a data cleanup plan or a pipeline report.
Not for: the sales messages themselves (use `sales-outreach`); a dashboard's chart design or SQL (use `data-analytics`); a generic automation outside the CRM (use `automation-workflow`).

Weight profile: the `crm` row in `evaluation-framework.md`, used when this is the primary lens.

You will usually see a config export, screenshots, a spec or a sample of records. You can't see live data. Say which you reviewed. Practitioner and vendor guidance below are expectations, not stated requirements. Label findings from them Inference and name the source.

- The data model is documented: objects, properties, and how records associate (contact, company, deal, ticket). Each property has an owner and a meaning → *Completeness*
- Required fields are the few needed to act and report, such as owner, stage, next step and its date, and amount. Fields that nobody uses are removed or archived → *Strategic effectiveness*
- Values that need consistency use picklists, validation and unique IDs, not free text → *Technical soundness*
- Every stage has entry and exit criteria that two reps would apply the same way. Moving to the key stages requires the fields that downstream teams need → *Consistency*
- Ownership and routing are explicit: who owns each record type, how new records are assigned, and what the follow-up time limit is → *Requirements alignment*
- Duplicates are prevented where records enter, merged by a defined process, and monitored. Forms and imports are protected against spam and bad data → *Technical soundness*
- Integrations say which system is the source of truth for each field, the sync direction, and what happens on failure or conflict → *Technical soundness*
- Automations can't loop, overwrite good data, or email people unintentionally. Each has an owner and a way to switch it off → *Risk*
- Consent, lawful basis, opt out status and marketing preferences are stored and respected. Sensitive fields have restricted access, and there is a retention and deletion process → *Risk*
- Data quality is measured on a schedule: duplicate rate, required-field completeness, stale records, sync errors. Reports define their terms, so stage conversion and forecast figures can be reproduced → *Measurement*

Practitioner and vendor sources (checked 2026-12-08):
- HubSpot, Maintain a trusted source of customer data (updated 2026-08-24): https://knowledge.hubspot.com/data-management/maintain-a-trusted-source-of-customer-data

Never invent: record counts, duplicate or completeness rates, pipeline values, forecast accuracy, or that an automation or sync is running because its configuration exists.
