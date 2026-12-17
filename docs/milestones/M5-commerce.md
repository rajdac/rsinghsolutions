# M5 · Backend and protected delivery

**Working days** 15–18 · **Budget** 20 hours · **Scope** W07–W08 · A04–A06

## Deliverable

A verified test purchase with recoverable delivery for each listed product.

Requires approved product versions, staged templates, test credentials and a private object store. Razorpay is deferred to [P1](P1-payments.md). Use a test payment step behind the same server-side interface Razorpay will use later. It must refuse to run in production.

## Daily work

| Day | Action | Evidence |
|---|---|---|
| 15 | Create separate application PostgreSQL, migrations and order records. Add a bounded Redis cache for public catalog reads. | Orders survive a restart. The site works with a cold cache. |
| 16 | Add the payment interface, a test payment step and authoritative server prices. | Simulated successful, failed and duplicate events tested. |
| 17 | Add fulfillment worker, private versioned files and expiring download links. | Wrong-product and expired requests fail. Valid buyer gets the exact package. |
| 18 | Add email, invoice or receipt, safe retries and n8n sale notifications. Save enquiries before notifying n8n. | Failed email can be recovered. n8n outage loses no lead or entitlement. |

## Tasks

- [ ] Create the application PostgreSQL database and Drizzle migrations. Add bounded Redis caching for public content and pg-boss worker jobs.
- [ ] Create test orders from server prices. Check order, amount and currency in the test payment step. Persist payment and fulfillment work atomically. Confirm the step is disabled when NODE_ENV is production.
- [ ] Generate invoice or receipt, item-specific access and limited expiring download links. Send test mail and track retries.
- [ ] Persist leads before n8n notifications. Add sales alerts, maintenance schedules, reconciliation and a documented manual recovery path.

## Acceptance tests

- [ ] Test paid, failed, wrong-amount and duplicate events. Verify one correct entitlement per item and no release before verification.
- [ ] Reject expired and wrong-product access. Download each purchased package and check its version. Simulate email failure and retry without recharging.
- [ ] Stop and resume staging workers and n8n. Check pending jobs and leads recover. Clear staging cache and confirm correct prices and intact orders.

## Review and Git checkpoint

- [ ] Review the diff and test evidence independently. Record failures and skipped checks.
- [ ] Record owner acceptance with name and date. Keep the milestone open if required checks fail.
- [ ] Stage reviewed paths only. Suggested checkpoint message: `feat: verify order fulfillment and failure recovery`. Record the actual commit SHA from `git rev-parse HEAD`.
- [ ] Update [MVP progress](../MVP.md) with status, evidence, blockers and next action.

**Evidence record**

- Owner and reviewer: pending
- Test results and evidence links: pending
- Open issues and retest date: pending
- Approval and date: pending
- Commit SHA and release digest if applicable: pending

[Next milestone](M6-launch.md)
