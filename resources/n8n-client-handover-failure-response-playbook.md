# What to do when a client’s n8n automation fails after handover

**Free 15-minute incident-response playbook for automation consultants.** Written for a consultant and client-side owner who need a safe first response, not a live-monitoring service. Works as a manual worksheet; no account, installation, or purchase is required.

> **The first question is not “Should we hit Retry?” It is “What already happened, and what could repeat?”**

When a workflow fails after delivery, a failed node might have already completed some external actions before the error. n8n’s [official execution-retry documentation](https://docs.n8n.io/workflows/executions/all-executions/) explains that retrying the failed node can process previously handled items again. Check the destination system before you retry a payment, email, CRM creation, or other side-effecting operation.

## A 15-minute response plan

| Time | Owner | Action | Record |
| --- | --- | --- | --- |
| 0–2 min | Client-side owner | Identify affected workflow, impact, last known good result and whether the run could still be active | Incident ID, workflow name, time, owner |
| 2–5 min | Technical maintainer | Find the execution and inspect failed node/error, without copying secrets or customer payloads into the incident note | Execution reference, failed step, sanitized error category |
| 5–8 min | Technical maintainer + business owner | Check destination systems for work already completed: duplicate records, messages, charges or partial updates | **Already completed?** yes / no / unknown |
| 8–11 min | Authorized maintainer | Choose a safe action: pause and investigate, repair access, replay an idempotent step, or escalate for approval | Proposed action, approver |
| 11–15 min | Maintainer + client | Check the outcome and assign any unresolved work; confirm whether customers need to be notified | Verification, status, next owner, review date |

**Do not blindly retry a financial or customer-facing action.** If you cannot confirm whether a side effect completed, stop and reconcile with the destination system first. Only the authorized operator should change a production workflow.

## Three fictional examples (not customer cases)

### 1. A webhook says "failed" after creating a CRM record

*Situation:* A lead intake workflow creates a CRM contact, then a later message step fails.

*Unsafe reaction:* Rerun the whole workflow from the trigger; this could create a second contact or send a duplicate message.

*Safer sequence:* Search the CRM by stable lead reference, check sent messages, and identify the exact failed step. If an authorized retry is necessary, make its side effects idempotent or use a supported update/upsert behavior. Record the existing contact ID before continuing.

*Record:* execution ID, contact reference (not private payload), error step, operator, replay decision, proof of one intended outcome.

### 2. An OAuth connection stops working after delivery

*Situation:* Several workflows fail because an external service needs the owner to reconnect access.

*Unsafe reaction:* Ask the client to paste access tokens into email or the incident log.

*Safer sequence:* Identify the affected integration and its authorized account owner. Have the owner reconnect/rotate the credential through the platform’s supported secure flow, test with a harmless sample and verify the intended automation output. Record the credential **owner and renewal procedure**, never the secret.

*Record:* affected workflows, service owner, sanitized error, permission to reconnect, successful test date.

### 3. A client asks for a new field while support is fixing an incident

*Situation:* A lead form stopped working; during recovery the client asks for a new CRM field and extra notifications.

*Unsafe reaction:* Treat both requests as a single free bug fix.

*Safer sequence:* Restore the originally agreed behavior first. Log the added field/notification separately as a change request, estimate impact, and ask the named business owner to approve it before implementation.

*Record:* incident resolution, new change-request ID, scope decision, approval and support-hour impact.

## Copy-ready incident note

Use the following format in your own notes or spreadsheet:

```text
INCIDENT ID:
CLIENT / WORKFLOW:
REPORTED AT / TIMEZONE:
BUSINESS IMPACT:
CLIENT-SIDE OWNER:
TECHNICAL MAINTAINER:
EXECUTION REFERENCE (NO PAYLOAD):
FAILED STEP / SANITIZED ERROR:
EXTERNAL ACTIONS ALREADY COMPLETED? (YES / NO / UNKNOWN):
DUPLICATE / SECURITY RISK CHECK:
RETRY OR PAUSE DECISION + APPROVER:
ACTION PERFORMED:
VERIFICATION / PROOF (NO SECRETS):
STATUS (OPEN / WATCHING / RESOLVED):
FOLLOW-UP OWNER / DUE DATE:
CHANGE REQUEST NEEDED? (ID):
```

### A one-question handover test

Ask the client: **“If this workflow fails while I’m unavailable, who checks what was already sent, who is allowed to retry, and who receives the escalation?”** If the answer is uncertain, the handover runbook needs another pass.

## Free companion resources

- [Free 5-page Automation Client Handover Checklist (PDF)](https://github.com/riko911/riko911/blob/main/resources/automation-client-handover-checklist-5-page.pdf) — ownership, workflow inventory, incidents, approvals and support boundaries.
- [Copyable 5-step handover worksheet](https://github.com/riko911/riko911/blob/main/resources/automation-client-handover-checklist.md) — Markdown, no signup.
- [Official n8n guide to executions and retry behavior](https://docs.n8n.io/workflows/executions/all-executions/) — platform-specific reference. This free article is independent of n8n and is **not** an official n8n resource.

## Optional product (clear disclosure)

This is an **original free resource** created as part of the Remiqalto project; you can use everything on this page without buying anything.

If you need a reusable **manual, offline** operations journal for handovers, incidents, change approvals and support hours across clients, [Remiqalto v1.2](https://ashrafian834.gumroad.com/l/qzarlp?utm_source=github&utm_medium=free_playbook&utm_campaign=remiqalto_2026) is an optional **$29.99 one-time** download with editable templates and a 47-page English field manual.

Remiqalto does **not** run or monitor n8n workflows, connect to APIs, synchronize to a cloud CRM, execute AI agents, or encrypt stored secrets. Do not store passwords, API keys, tokens, or sensitive customer data in its offline browser storage.

*Examples are fictional and instructional, not proof of client results, sales, or verified compliance.*
