# Gumroad → Airtable sales sync: reliability proof (offline mock)

This is a tiny demonstration for a **freelance automation job application**, not a finished integration.

**What it demonstrates:** canonical sale ID parsing, input validation, deterministic replay deduplication, a refund/update event, and handling a simulated transient HTTP 503 error without duplicate records.

**Run** with Node.js 18+:

```shell
node demo.js
```

**Expected:** all assertions pass, one unique fictional sale record, 3 meaningful writes, zero external API calls.

**Important limitations:** `MockAirtable` is an in-memory stand-in. This code does not access real Gumroad or Airtable, persist data across restarts, validate a live Gumroad webhook signature, store credentials, or provide production-ready retries. Those parts must be implemented and tested with the client's authorized APIs and test environment.

**Implementation proposal:** authenticate Gumroad via supported seller APIs, verify incoming webhook authenticity as applicable, normalize events and identify an immutable sale ID, upsert Airtable records by external sale ID, reconcile missed events with the official sales API, handle refunds and pagination, run replay tests, add bounded retries and dead-letter alerts, and hand over a repeatable setup/runbook.

This example intentionally uses **fictional** product and email details.
