# P1 · Razorpay payments

**When** after M6 · **Budget** 15–20 hours, plus onboarding time · **Scope** PAY-001 · W07

## Deliverable

Real INR guest checkout through Razorpay, replacing the M5 test payment step, with owner sign-off.

Deferred by the owner on 17 December 2026 until the development MVP is done. Do not start onboarding or add Razorpay code before then.

## Tasks

- [ ] Start Razorpay onboarding. The live site from M6 already has contact, terms, refund and delivery policy pages.
- [ ] Implement the Razorpay provider behind the M5 payment interface using test keys on staging. Verify signature, payment identity, order, amount and currency server-side.
- [ ] Confirm tax treatment and invoice or receipt requirements with the owner.
- [ ] Store live keys only in Coolify. Register production callback and webhook URLs.

## Acceptance tests

- [ ] Run every check in "Commerce checks (run in P1)" in [M6](M6-launch.md) on staging with test keys.
- [ ] Owner approves enabling live checkout. Never assume a real charge is authorized.

## Review and Git checkpoint

- [ ] Review the diff and test evidence independently. Record owner acceptance with name and date.
- [ ] Suggested checkpoint message: `feat: enable razorpay checkout`. Record the actual commit SHA and release digest.
- [ ] Update [MVP progress](../MVP.md).
