# M6 · Testing and release decision

**Working days** 19–21 · **Budget** 15 hours · **Scope** W01–W08 · production readiness

## Deliverable

An owner-approved services-only release with a verified deployment, or a documented hold.

Checkout stays disabled in this release. Product pages show buying as coming soon or as an enquiry. The commerce checks below move to [P1](P1-payments.md).

## Daily work

| Day | Action | Evidence |
|---|---|---|
| 19 | Finalize policy copy, contact details, SEO, accessibility, data permissions and provider status. | Release checklist records remaining blockers. |
| 20 | Test both journeys, restore an isolated backup and exercise a worker failure. | Evidence includes order reconciliation, restored records and recovery steps. |
| 21 | Review open defects and approve a services-only release or continued staging. | Record decision, exact release, monitoring results and next owner. |

## Tasks

- [ ] Review accessibility, mobile and desktop journeys, SEO, analytics, customer contact, policies, credentials and provider readiness.
- [ ] Rehearse an isolated backup restore and previous-image recovery. Record rollback owner, runtime settings, migration state and previous digest.
- [ ] Review the release checks. Obtain explicit owner approval before changing live DNS, enabling payments or promoting an image.
- [ ] For an approved release, promote the tested digest, verify HTTPS, callbacks, queue health and monitored destinations. Observe the first 15 minutes and the next scheduled run.

## Acceptance tests

- [ ] Confirm every public enquiry check with evidence. Record outcome as services-only release or hold on staging.
- [ ] Confirm checkout is disabled in production and the test payment step cannot run there.
- [ ] For a hold, leave M6 open, disable unready paths and assign each blocker a retest date.

## Public enquiry checks

- [ ] Approved domain, branding, truthful service copy and contact details. No fake testimonials or unlabeled simulations.
- [ ] Verify mobile at 375 px, desktop at 1440 px, keyboard navigation, focus, contrast, error states and clean browser logs.
- [ ] Confirm booking, WhatsApp contact and form validation. A duplicate test enquiry creates one lead and one intended notification.
- [ ] Confirm contact privacy, data retention and optional marketing choices. Keep management interfaces private.
- [ ] Demonstrate backup recovery and rollback. Check alerts, HTTPS, sitemap and analytics without customer details.

## Commerce checks (run in P1)

- [ ] All advertised files are final, versioned, licensed and tested by opening a clean download. Templates contain no credentials.
- [ ] Owner confirms product prices, tax treatment, invoice requirements, payment eligibility, terms, refund and delivery policies.
- [ ] Test failed, mismatched, repeated and successful payment events. No access before verification. No double fulfillment.
- [ ] Test expired links, wrong-product requests and email failure. Recover delivery without charging again.
- [ ] Confirm order reconciliation with n8n unavailable, worker restart and cache failure. Record how to support a buyer manually.
- [ ] Verify private files, live credentials, authorized callback URLs, monitored inbox and owner sign-off before enabling real checkout.

## Review and Git checkpoint

- [ ] Review the diff and test evidence independently. Record failures and skipped checks.
- [ ] Record owner acceptance with name and date. Keep the milestone open if required checks fail.
- [ ] Stage reviewed paths only. Suggested checkpoint message: `release: record production readiness and verified outcome`. Record the actual commit SHA from `git rev-parse HEAD`.
- [ ] Update [MVP progress](../MVP.md) with status, evidence, blockers and next action.

**Evidence record**

- Owner and reviewer: pending
- Test results and evidence links: pending
- Open issues and retest date: pending
- Approval and date: pending
- Commit SHA and release digest if applicable: pending

[Review the post-MVP roadmap](../ROADMAP.md)
