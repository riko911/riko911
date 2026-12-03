# Free Automation Consultant Support Scope & Change Request Templates

**For freelancers delivering n8n, Make or Zapier workflows to clients.** A free, copyable scope and handover kit: what happens after launch, which requests count as maintenance, and how to ask for explicit approval of added work. No login, purchase or AI service required.

> A workflow being live does not automatically mean that every future change or business request is included in the original delivery.

This worksheet is educational, not legal advice or a substitute for your actual services agreement. Define your own commercial terms with your client. The example situations and messages below are **fictional**.

## 1. Agree what the client is receiving

Copy this short summary into your project's handover record:

| Field | Fill it in |
| --- | --- |
| Client organization / business owner | |
| Technical maintenance contact and backup | |
| Automation platform / instance owner | |
| Delivered workflows and business purpose | |
| Handover date and acceptance contact | |
| Included support period, hours or incident limit | |
| Response hours / timezone / contact method | |
| Approved testing procedure and test-data owner | |
| Known limitations and external dependencies | |
| Credential rotation owner (do not paste secrets) | |
| Change request approver and billing method | |
| Next scheduled check-in | |

A good handover describes **responsibility**, not just the URL of a working workflow. The consultant may deliver the automation while the client remains responsible for subscription renewals, platform limits or its own third-party permissions, depending on the actual agreement.

## 2. Support scope decision matrix

These are **examples to discuss, not automatic billing rules**. Your written contract or statement of work takes priority.

| Client request after launch | Typical classification to review | Who decides? | What to record |
| --- | --- | --- | --- |
| Original agreed trigger no longer starts because of a coding defect | Potential defect remediation | Named maintenance owner | Incident ID, impact, root cause, fix evidence |
| Client changes form fields or routing rules | New requirement / scope change | Business approver | Proposed change, estimate, written authorization |
| OAuth token expires or permissions change | Operational maintenance, ownership varies | Account owner / maintainer | Affected integration, rotation owner, safe test |
| Client asks for a new CRM or WhatsApp integration | New integration / scope change | Business approver | Access needs, constraints, price/time decision |
| Third-party platform outage prevents execution | External dependency incident | Client and technical owner | Vendor status, mitigation, communication owner |
| A failed run might have already created a CRM record | Incident with possible duplicate side effect | Authorized technical owner | Destination reconciliation BEFORE any retry |
| Client asks for a weekly report that was not in the brief | Change request | Business approver | Output definition, schedule, estimate and approval |
| Client requests ongoing 24/7 monitoring | Separate service / support agreement | Business approver | Monitoring scope, alert ownership, service level |
| An employee leaves and access ownership changes | Access transition / governance task | Account owner | New owner, permissions review, test result |

For platform-specific error behavior consult [n8n's official execution documentation](https://docs.n8n.io/workflows/executions/all-executions/) and [Make's incomplete execution documentation](https://help.make.com/incomplete-executions). An execution failure is not proof that earlier external side effects did not happen. Avoid rerunning payment, email, CRM creation or customer-notification steps before verifying the destination state.

## 3. Five short, copyable client messages

Use your normal email or client ticket tool, and customize the placeholders. These messages are models, not legal notices or guaranteed commitments.

### A. Final handover and acceptance request

**Subject:** [Project] — automation handover and acceptance check

Hi [Client contact],

The agreed workflows for [project] are ready for the handover review. Here is the inventory of the delivered flows and where the approved owner can inspect their run history: [secure reference].

Before we mark delivery accepted, could you confirm:
1. Who owns the production account and incoming alerts?
2. Where should an incident be reported during [support window/timezone]?
3. Which work is included in the agreed [duration or hour allowance]?
4. Who can approve a retry or a change request that affects customers?

We can review one safe, non-sensitive example together. Please reply with acceptance or a list of remaining items against the original agreed scope.

Thanks,
[Your name]

### B. Incident acknowledgement (without claiming a fix)

**Subject:** [Project] — incident acknowledged, verification underway

Hi [Client contact],

I received the report at [time/timezone] about [workflow and impact]. I am checking the execution history and the external systems it may have updated. Please do not manually retry the flow until we confirm whether any emails, CRM records or other side effects were already completed.

Current status: [investigating / paused / waiting for authorized access].

Next planned update: [time]. Decision owner: [name/role].

### C. New requirement needs a change approval

**Subject:** [Project] — proposed scope change: [feature]

Hi [Client contact],

Your request to [describe requirement] appears different from the original accepted behavior [brief reference]. Here is the proposed scope:
- New behavior and affected workflow: [details]
- Acceptance test: [test]
- Estimated effort or cost: [estimate]
- Possible impact on support and existing integrations: [impact]

I won't change production until [authorized approver] approves the revised scope in writing.

### D. Support-hour summary

**Subject:** [Project] — support record for [date range]

Hi [Client contact],

Here is a short summary of the agreed support work completed in [date range]:
- [Work item and date]: [minutes or hours]
- [Work item and date]: [minutes or hours]
- Included support budget: [if applicable]
- Remaining allowance: [if applicable]
- Open follow-up items: [owner and target date]

Any additional scope is listed separately for approval. This is a manual record, not an automated billing meter.

### E. Closing an incident after verification

**Subject:** [Project] — incident resolved and verified

Hi [Client contact],

For incident [reference], we verified [specific expected outcome] on [date/timezone]. The issue was [brief cause, if known], and the approved action was [fix or recovery].

We also checked [relevant external destination / possible duplicates]. Remaining follow-up: [owner/action/date], if any.

Please report unexpected results through [agreed support channel].

## 4. Copy-ready change request record

Use this for one request at a time:

\`\`\`text
REQUEST ID:
CLIENT / BUSINESS OWNER:
SUBMITTED AT / TIMEZONE:
ORIGINAL AGREED BEHAVIOR:
REQUESTED NEW BEHAVIOR:
WORKFLOWS / SYSTEMS AFFECTED:
DATA / ACCESS / PRIVACY IMPACT:
ESTIMATED HOURS OR FIXED COST:
DEPENDS ON THIRD-PARTY APPROVAL?:
SAFE TEST PLAN:
APPROVAL STATUS (PENDING / APPROVED / DECLINED):
APPROVED BY / DATE:
DEPLOYMENT OWNER / DATE:
ACCEPTANCE RESULT:
FOLLOW-UP / SUPPORT IMPACT:
\`\`\`

Never paste customer passwords, access tokens or full private records into a public template, unsecured local HTML journal or GitHub issue. Use the approved credential manager and your client's private issue/record system.

## 5. Before the client signs off

Ask the client to answer three questions in their own words: **Where do I report a problem? Who checks whether an external action already happened? Who approves a new feature?**

If any answer is unclear, the delivery documentation needs another review. A concise sign-off record often avoids future ambiguity between bug repair, operational maintenance and paid change requests.

### Free companion materials

- [Printable 5-page client handover checklist (PDF)](automation-client-handover-checklist-5-page.pdf)
- [Five-step automation client handover worksheet](automation-client-handover-checklist.md)
- [Fifteen-minute n8n failure-response playbook](n8n-client-handover-failure-response-playbook.md)
- [Browse all free materials](README.md)

### Optional paid Remiqalto toolkit — creator disclosure

I created these free guides and also sell **[Remiqalto v1.2 — Client Operations Journal & Automation Maintenance Kit](https://ashrafian834.gumroad.com/l/qzarlp?utm_source=github&utm_medium=scope_templates&utm_campaign=remiqalto_2026)**, an optional **$29.99 one-time** offline, **manually updated** browser-based journal, with editable templates and a 47-page English field manual for recording multiple client handovers, incidents, scope changes and support hours.

**Remiqalto is not live n8n/Make/Zapier monitoring, a cloud CRM, an AI-agent runner or an encrypted secrets vault.** The free messages and records above work on their own, without any purchase or signup. Example entries are fictional; no results from paying customers are claimed.
