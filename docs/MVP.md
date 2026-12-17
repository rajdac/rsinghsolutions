# MVP progress

## Current

- Active: [M0 · Development environment](milestones/M0-environment.md) · DEV-001 · In progress
- Start date: not set. Owner: Rajeev. No milestones accepted.
- Verified 17 Dec: dependency install, preview at 375 and 1440 px, hot reload, lint, type check and build. `main` pushed to the public GitHub repo. Evidence is in the M0 file.
- Installed: Superpowers and Playwright (Claude Code), Superpowers, Playwright CLI and its skill (Codex).
- Reviewed by Codex on 17 Dec. Its fixable findings are closed; details are in the M0 file.
- Not done: owner acceptance and the start date. ESLint 10 plugin support is rechecked in M1.
- Codex code review: no blocking defects; its three template findings are fixed (BUG-0002).
- Local n8n startup verified with empty data after BUG-0001 repair. Python runner unavailable.
- Next: owner accepts M0.

## Decisions needed

| Decision | Needed by | Status |
|---|---|---|
| Start date and focused hours per day | M0 | Open |
| Transactional email provider | M4 | Open |
| Private object storage and off-site backup target | M5 | Open (up to 50 GB expected. Cloudflare R2: 10 GB free per month, then $0.0185 per GB from January 2027, so about $0.74 a month for 50 GB; checked 17 Dec 2026) |
| Booking tool and WhatsApp business number | M1 (links), M6 (live) | Open |
| Analytics tool (no customer details) | M6 | Open |
| Final titles and prices for B01, B02, T01, T02 | M3 | Open (working: ₹299, ₹399, ₹999, ₹1,499) |
| Razorpay onboarding | P1 | Deferred by owner |

Settled on 17 Dec 2026: keep the `beginer` folder; use Claude Code and Codex in this folder; public GitHub repo rajdac/rsinghsolutions; local n8n for development and VPS n8n for staging and live; Razorpay after the MVP.

## Shared status

| Milestone | State | Checkpoint |
|---|---|---|
| [M0 · Development environment](milestones/M0-environment.md) | Current · in progress | — |
| [M1 · Website frontend](milestones/M1-frontend.md) | Pending | — |
| [M2 · Private staging](milestones/M2-staging.md) | Pending | — |
| [M3 · Digital books and free resource](milestones/M3-products.md) | Pending | — |
| [M4 · Core n8n automation](milestones/M4-automation.md) | Pending | — |
| [M5 · Backend and protected delivery](milestones/M5-commerce.md) | Pending | — |
| [M6 · Testing and release decision](milestones/M6-launch.md) | Pending | — |
| [P1 · Razorpay payments](milestones/P1-payments.md) | Deferred until after M6 | — |
| [S1 · Scalability and improvements](ROADMAP.md#scalability-and-improvements-backlog-s1) | Backlog, activated by triggers | — |

## Handoff rule

Update Current in place and change the matching row after verification. Record owner, test evidence, Git SHA, any blocker and one next action. Detailed checklists live in the linked files. Browser checks do not sync to this file. Do not advance on a failed required check. Each accepted milestone gets a Git tag, such as `m0-accepted`, recorded in the Checkpoint column; [README](../README.md#find-or-recover-an-older-version) shows how to open or restore files from it. The MVP release is services-only; product sales open only after P1.

[Full M0–M17 roadmap](ROADMAP.md)
