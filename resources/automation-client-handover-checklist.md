# Free Automation Client Handover Checklist — 5 Steps 

**[Download the free 5-page printable PDF](https://github.com/riko911/riko911/blob/main/resources/automation-client-handover-checklist-5-page.pdf)** — no email, signup, or purchase required.

**New free practical guide:** [What to do when a client’s n8n automation fails after handover — 15-minute response playbook](https://github.com/riko911/riko911/blob/main/resources/n8n-client-handover-failure-response-playbook.md). Includes fictional incident scenarios, safe retry decisions, and a copy-ready record.

**Browse all free handover resources:** [Free resource index](https://github.com/riko911/riko911/tree/main/resources) — worksheet, printable PDF and incident-response guide.

**An original, free, practical worksheet for n8n, AI agent and workflow consultants.**  
No registration or purchase required. You can copy this checklist into your own client handover.

> **Automation is live. Is the handover ready?** A working workflow still needs clear ownership, recovery steps, change approvals and support boundaries.

## At a glance

- [ ] **1. Ownership and escalation:** Who is accountable if the workflow stops?
- [ ] **2. Workflow inventory and runbook:** Which automations run, where and why?
- [ ] **3. Incident and recovery history:** What broke and how was it resolved?
- [ ] **4. Change request and approval log:** What did the client request, and who approved it?
- [ ] **5. Support hours and next review:** What is included after launch, and when will you check in again?

## 1. Ownership and escalation

Before declaring a delivery complete:

- [ ] Identify a **client-side business owner**.
- [ ] Identify a **technical maintainer**, and ideally a backup.
- [ ] Document the escalation channel and agreed response window.
- [ ] Confirm that access has been handed over securely.
- [ ] Record who can authorize changes and additional support work.

**Do not paste passwords, tokens, or API keys into this worksheet.** Use an approved secrets manager.

## 2. Workflow inventory and safe runbook

Write down the purpose, owner, environment and failure response for each live workflow.

| Workflow | Purpose | Owner | Safe first response |
| --- | --- | --- | --- |
| Lead intake | Capture incoming inquiries | Client operations | Review failed jobs and input |
| Reminder | Send scheduled notifications | Support | Check trigger and delivery log |
| *Your workflow* | | | |

Also document: external dependencies, a high-level flow diagram, retry/rollback guidance, and any limits on who may change the workflow logic.

*The example rows above are fictional and are not evidence of real system integrations.*

## 3. Incident and recovery history

Keep the record small enough to update every time an issue happens.

| Date | Symptom / impact | Action | Verification / next owner |
| --- | --- | --- | --- |
| YYYY-MM-DD | Webhook delayed | Safely retried a failed job | Resolved; verified output |
| | | | |

- [ ] Record which workflow and client were affected.
- [ ] Record the failure time, impact, and recovery action.
- [ ] Verify whether the fix actually worked.
- [ ] Give unresolved follow-ups a named owner.

## 4. Change requests and approvals

An incident is not the same as a new requirement. Track client change requests separately.

| Client request | Decision / scope | Approved by | Next step |
| --- | --- | --- | --- |
| Add a field to a lead form | Pending estimate | Client owner | Quote time and cost |
| | | | |

- [ ] Capture the request in the client's own words.
- [ ] State whether it is within the agreed scope.
- [ ] Record the estimated impact and approval before delivery.
- [ ] Keep a clear history of what changed and why.

## 5. Support hours and next review

A handover should set expectations rather than imply unlimited support.

- [ ] Define the included support activities.
- [ ] Record hours used and remaining, if the contract uses a time allowance.
- [ ] Explain which changes will need a separate quote.
- [ ] Confirm the next review date and what should be checked.
- [ ] Give the client a safe process for reporting a problem.

| Date | Support work performed | Minutes | Follow-up |
| --- | --- | ---: | --- |
| YYYY-MM-DD | Checked failed runs | 20 | Review next week |
| | | | |

## Copy-ready 10-minute closeout form

```text
CLIENT / PROJECT:
HANDOVER DATE:
CLIENT-SIDE OWNER:
TECHNICAL MAINTAINER:
ESCALATION CONTACT / CHANNEL:
LIVE WORKFLOWS AND PURPOSE:
KNOWN ISSUES / SAFE RECOVERY STEPS:
PENDING CHANGES / APPROVAL STATUS:
INCLUDED SUPPORT / HOURS REMAINING:
NEXT REVIEW DATE:
```

Before closing, ask the client to explain who owns the workflows, where to find the runbook, how to report an incident and what support is included. If those answers are unclear, the handover is not yet finished.

---

### About this resource

This is a **free, manually maintained checklist**, not a live automation or monitoring system. It can be used without Remiqalto.

For consultants who prefer a reusable **offline client operations journal**, [Remiqalto v1.2](https://ashrafian834.gumroad.com/l/qzarlp?utm_source=github&utm_medium=resource&utm_campaign=remiqalto_free_handover_checklist) is an **optional $29.99 one-time paid kit** with a browser-based journal, editable templates and a 47-page English field manual.

Remiqalto does **not** monitor live n8n workflows, connect to external APIs, execute AI agents, provide encrypted storage, or run as a cloud CRM. Avoid storing confidential credentials inside it.

**Use this checklist for free. No purchase, signup, or endorsement is required.**
