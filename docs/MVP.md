# MVP progress

## Current

- Active: [M1 · Website frontend](milestones/M1-frontend.md) · W01–W06 · not started
- M0 accepted by Rajeev on 17 Dec 2026, tag `m0-accepted`. Evidence and lessons are in the [M0 file](milestones/M0-environment.md). Anything M0 turns out to need later is added as new work.
- Start date: 17 Dec 2026, five focused hours a day. Owner: Rajeev.
- Works now: local preview, lint, type check, build, GitHub, local n8n, and both assistants with their skills.
- Known limits: ESLint 10 plugin support and a real phone preview are checked in M1. Python runner for local n8n unavailable. VPS not load tested (M2). The owner backed up the whole folder on 17 Dec; repeat after each milestone.
- Next: in a new session, use rs-brainstorm for W01 (homepage), then build on a branch.

## Decisions needed

| Decision | Needed by | Status |
|---|---|---|
| Start date and focused hours per day | M0 | Done: 17 Dec 2026, five hours |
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
| [M0 · Development environment](milestones/M0-environment.md) | Accepted 17 Dec 2026 | `m0-accepted` |
| [M1 · Website frontend](milestones/M1-frontend.md) | Current · not started | — |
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
