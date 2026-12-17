---
name: rs-architect
description: Make or review an architecture decision for the RSingh Solutions project, such as where code belongs, a new service or dependency, a data model, a boundary between web, worker and n8n, or a structure health check.
---

Read docs/ARCHITECTURE.md, docs/TECH-STACK.md, docs/STRUCTURE.md and docs/decisions/ first. Stay inside the chosen stack: Next.js in apps/web, pg-boss worker, self-hosted PostgreSQL with Drizzle, Redis as a disposable cache, n8n for integrations, Coolify on one 8 GB VPS. No Supabase, Vercel, Kubernetes or managed cloud services without an owner decision.

## Deciding

1. State the problem and the constraints: VPS memory, the $20 plans, the public repo, payments only in P1.
2. Give at most two options with trade-offs. Recommend the simplest that meets the feature's check in docs/FEATURES.md.
3. Use these defaults unless measurement says otherwise:
   - One Next.js app plus one worker. Split into another service only when a separate scale, release cycle or failure boundary is proven.
   - PostgreSQL for anything that must survive (leads, orders, entitlements, jobs). Redis only for data that can be rebuilt.
   - pg-boss for work that must retry. n8n for integrations and notifications, never as the source of truth.
4. Draw the data flow as a short Mermaid or text diagram in the answer.

## Rules that always hold

- Money, order state and access grants are decided server-side. Prices come from the server, never the browser.
- Save the lead or order first, then notify n8n or send email. An outside outage must not lose data.
- Validate every input with zod. Query only through Drizzle (parameterized), never by joining strings.
- Layers: pages and components → src/features → src/server (db, payments, email, storage). UI never imports src/server directly; shared types live in src/types or packages/contracts.
- Secrets only from environment variables. Nothing private in the public repo.

## Structure health check (on request, or before M2 and M5)

- Circular imports and features reaching into each other's internals.
- Business logic sitting in pages or components instead of src/features or src/server.
- Unused or outdated dependencies (`pnpm outdated`). Every new dependency needs the owner's approval and a row in TECH-STACK.md.
- Files in the wrong place compared with docs/STRUCTURE.md.
Report findings with file paths. Don't refactor unasked (see the Karpathy rules in AGENTS.md).

## Recording

Record an accepted decision as docs/decisions/NNNN-title.md: context, options considered, decision, consequences, date, who decided. Then update ARCHITECTURE.md, TECH-STACK.md or STRUCTURE.md where they change. An option that is good but not right yet goes into the S1 backlog in docs/ROADMAP.md with the trigger that would activate it.
