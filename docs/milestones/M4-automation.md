# M4 · Core n8n automation

**Working days** 12–14 · **Budget** 15 hours · **Scope** T01 · T02 · A01–A03

## Deliverable

Two clean workflow templates and tested enquiry, acknowledgement and reminder flows.

Build on the local Mac n8n first. Use the VPS n8n only in a separate staging project with its own test credentials, and leave existing workflows alone. Use test Sheets, fictional data and a test inbox. AI is optional and outside this release. T01 and T02 are paid products: keep their exports in products/private/, not in the public repo.

## Daily work

| Day | Action | Evidence |
|---|---|---|
| 12 | Build T01 on the local n8n. | A repeat submission does not duplicate the lead or owner alert. |
| 13 | Build T02 with test dates and synthetic contacts. | Due, closed and already-notified cases pass. |
| 14 | Import both clean templates, finish guides, wire the enquiry and freebie workflows to staging. | A new user can follow both guides. Staging forms reach only test destinations. |

## Tasks

- [ ] Start product notes for T01 and T02 from [the product template](../products/PRODUCT-TEMPLATE.md).
- [ ] Create T01 to capture an enquiry in Sheets, acknowledge receipt and notify the owner using a stable lead ID.
- [ ] Create T02 for due reminders and daily summaries. Set Asia/Kolkata and skip closed or already notified leads.
- [ ] Connect staging enquiry and F01 forms to the VPS n8n staging project. Keep marketing consent separate. Package both templates with clean exports, example data, setup guides and license in products/private/.
- [ ] Document retries, failed-run recovery and the handoff to the durable application lead store in M5.

## Acceptance tests

- [ ] Replay a test enquiry twice. Verify one intended row, acknowledgement and owner notification.
- [ ] Test due, future, closed and already reminded leads. Confirm the free resource arrives without unwanted subscription.
- [ ] Import both exports into a clean test context. Rebind credentials, run with synthetic data and inspect exports for secrets.

## Review and Git checkpoint

- [ ] Review the diff and test evidence independently. Record failures and skipped checks.
- [ ] Record owner acceptance with name and date. Keep the milestone open if required checks fail.
- [ ] Stage reviewed paths only. Commit only guides, manifests and code, never the workflow exports. Suggested checkpoint message: `feat: add n8n lead and follow-up integration`. Record the actual commit SHA from `git rev-parse HEAD`.
- [ ] Update [MVP progress](../MVP.md) with status, evidence, blockers and next action.

**Evidence record**

- Owner and reviewer: pending
- Test results and evidence links: pending
- Open issues and retest date: pending
- Approval and date: pending
- Commit SHA and release digest if applicable: pending

[Next milestone](M5-commerce.md)
