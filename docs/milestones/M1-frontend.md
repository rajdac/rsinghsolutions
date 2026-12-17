# M1 · Website frontend

**Working days** 3–6 · **Budget** 20 hours · **Scope** W01–W06 · frontend fixtures and previews

## Deliverable

A mobile and desktop storefront with a complete sample buyer and enquiry journey.

Use M0 preview and docs/DESIGN.md. No live transactions or outbound messages.

## Daily work

| Day | Action | Evidence |
|---|---|---|
| 3 | Build the logo, design system, navigation, homepage, seven service cards and two buyer paths. | Each main action reaches a real page or labeled preview. |
| 4 | Build JSON catalog, product details and cart using four samples. | Add, remove and empty the cart. |
| 5 | Add quote form, booking, WhatsApp link and calculator. | Validate forms and reference calculation. |
| 6 | Add sample demos, freebie flow, FAQ, metadata and draft policy pages. | Walk both customer journeys with fixtures. |

## Tasks

- [ ] Carried over from M0: recheck ESLint 10 support in eslint-plugin-react, jsx-a11y and import (fallback: ESLint 9), and open the preview on a real phone.
- [ ] Apply the RS monogram, Deep Ocean Teal tokens, navigation, hero and footer. Show all seven services and both calls to action.
- [ ] Render B01, B02, T01 and T02 from fixtures. Add detail pages, cart totals, removal, empty state and clearly marked checkout preview.
- [ ] Implement calculator, contact validation, WhatsApp link, booking, free checklist, FAQ, policy drafts and page metadata.
- [ ] Show three clearly labeled simulations for enquiry capture, follow-up and paid delivery.

## Acceptance tests

- [ ] At 375 and 1440 pixels follow both paths, check keyboard focus and confirm no page overflow or dead links.
- [ ] Verify 2 hours × 25 days × 70% × ₹500 gives 35 hours and ₹17,500. Reject invalid values.
- [ ] Run UI tests for cart and form errors. Confirm sample runs cannot send mail, charge a card or touch live records.

## Review and Git checkpoint

- [ ] Review the diff and test evidence independently. Record failures and skipped checks.
- [ ] Record owner acceptance with name and date. Keep the milestone open if required checks fail.
- [ ] Stage reviewed paths only. Suggested checkpoint message: `feat: complete storefront and service previews`. Record the actual commit SHA from `git rev-parse HEAD`.
- [ ] Update [MVP progress](../MVP.md) with status, evidence, blockers and next action.

**Evidence record**

- Owner and reviewer: pending
- Test results and evidence links: pending
- Open issues and retest date: pending
- Approval and date: pending
- Commit SHA and release digest if applicable: pending

[Next milestone](M2-staging.md)
