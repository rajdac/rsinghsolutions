# Tech stack

Each choice, what it does and why it was picked. Versions are the pinned ones in package.json or the latest checked. "When" is the milestone it arrives in. Change a row only with owner approval, and note the reason.

## Versions in use (checked on the Mac, 17 Dec 2026)

| Tool | Version | Set in |
|---|---|---|
| Node.js | 26.15.0 | .nvmrc (26) and package.json (>=26 <27) |
| npm | 11.21.3 | Comes with Node |
| pnpm | 12.29.0 | package.json, exact |
| Next.js | 16.5.3 | apps/web/package.json, exact |
| React | 19.3.1 | apps/web/package.json, exact |
| TypeScript | 5.9.3 | pnpm-lock.yaml |
| Tailwind CSS | 4.3.3 | apps/web/package.json, exact |
| ESLint | 10.17.0 | pnpm-lock.yaml |
| Python | 3.10.18 | Not pinned; no project code uses it yet. Choose a supported version before it does |
| Git | 2.56.1 | Mac |
| GitHub CLI | 2.108.0 | Mac, Homebrew |
| Docker | Client 29.10.2, engine 29.7.2, Compose 5.5.0 | Mac |
| n8n (local) | 2.40.6 | Mac, global npm |

Planned services: PostgreSQL 17 and Redis 7, set in compose.local.yaml. Update this table when a version changes.

## Website and application

| Layer | Choice | Purpose | Why this choice | When |
|---|---|---|---|---|
| Language | TypeScript 5 | All app code | Catches mistakes before runtime; both assistants write it well | M0 |
| Runtime | Node.js 26 (.nvmrc) | Runs the site, tools and worker | Already working on the Mac; current LTS line; same version in CI and Docker | M0 |
| Package manager | pnpm 12.29.0 (pinned) | Installs dependencies, runs the workspace | Fast, strict, one lockfile for web and worker; workspaces without extra tools | M0 |
| Repo layout | pnpm workspace (apps/*, later packages/*) | Keeps web, worker and later CRM/LMS in one repo | Shared code without publishing packages; Turborepo only if builds get slow | M0 |
| Framework | Next.js 16.5.3 + React 19 | Pages, routing, server code and API routes | Server rendering for SEO, server-side prices and checks, one app for site and API | M0 |
| Styling | Tailwind CSS 4 | Layout and brand tokens | Fast to build responsive UI; tokens from DESIGN.md live in globals.css | M0 |
| Fonts | Manrope (headings), Inter (body) via next/font | Brand typography | Clean, readable, free; self-hosted by Next so no runtime font calls | M0 |
| UI parts | shadcn/ui components, lucide-react icons | Buttons, forms, dialogs, icons | Copy-in components we own and can restyle; add only what is used | M1 |
| Validation | zod | Check form and API input | Same rules on client and server; rejects bad input before it reaches data | M1 |
| Content | JSON fixtures in src/content | Products, services, FAQ | Build and test the whole site before any database; easy to edit | M1 |
| Database | PostgreSQL 17 (self-hosted) | Leads, orders, entitlements | Reliable for money and access records; runs in Coolify; no Supabase lock-in or bill | M5 |
| ORM / migrations | Drizzle ORM + drizzle-kit | Typed queries and schema changes | Light, TypeScript-first, plain SQL migrations we can review | M5 |
| Cache | Redis 7 | Cache public catalog reads | Fast and disposable; the site still works with an empty cache | M5 |
| Background jobs | pg-boss + apps/worker | Fulfilment, email retries, reconciliation | Jobs stored in PostgreSQL, so no extra queue service; survives restarts | M5 |
| Payments | Test payment step (M5), Razorpay (P1) | Take INR payments | Interface first so the order flow is tested without money; Razorpay suits Indian buyers (UPI, cards) | M5 / P1 |
| Email | Mailpit locally; provider to choose (e.g. Resend) | Receipts, downloads, notices | Mailpit catches all local mail so nothing reaches real people | M4–M5 |
| File storage | Private S3-compatible storage (e.g. Cloudflare R2) | Paid files, expiring download links | Keeps paid files out of Git and the image; signed links expire | M5 |
| Python | Python 3 with uv | Specialised scripts later | Already installed; used only where it beats TypeScript | Later |

## Automation and AI

| Layer | Choice | Purpose | Why | When |
|---|---|---|---|---|
| Workflows | n8n (local on Mac, VPS for staging/live) | Sheets, reminders, summaries, alerts | Already running; visual and sellable as templates (T01, T02) | M4 |
| Sheets | Google Sheets | T01 lead log for buyers | What small businesses already use | M4 |
| Local AI | Ollama llama3.2:3b on the VPS | Later chatbot and routing | Already installed; no per-message API cost; not needed for the MVP | M7+ |
| Retrieval | pgvector (optional) | Later knowledge search | Reuses PostgreSQL; adopted only if it beats the JSON baseline | M15 |

## Testing and quality

| Tool | Purpose | Why | When |
|---|---|---|---|
| ESLint + TypeScript checks | Catch code issues | Comes with Next.js; runs in CI | M0 |
| Vitest | Unit tests (calculator, cart, prices) | Fast, TypeScript-native | M1 |
| Playwright + axe-core | Browser journeys at 375 and 1440 px, accessibility | Real browser tests; same tool the assistants use to check pages | M1 |

## Delivery and hosting

| Layer | Choice | Purpose | Why | When |
|---|---|---|---|---|
| Source control | Git + GitHub (public rajdac/rsinghsolutions) | History, pull requests, reviews | Free plan includes Actions; public means strict secret rules | M0 |
| GitHub access | GitHub CLI (gh) 2.108.0, via Homebrew | Sign in, push, pull requests from the terminal | Official tool; keeps the sign-in in the Mac keychain | M0 |
| CI | GitHub Actions | Lint, test, build, publish image | Free for public repos; builds off the 8 GB VPS | M2 |
| Images | Docker + GHCR (private package) | Package the site for deployment | Same tested image goes to staging and live | M2 |
| Deploy | Coolify on the VPS | Run staging and live containers | Already installed; manual digest promotion and easy rollback | M2 |
| DNS and TLS | Cloudflare | Domain, HTTPS, protection | Domain already on Cloudflare | M2 |
| Private admin | Private network access | SSH, Coolify and DB access | Keeps admin tools off the public internet | M2 |
| Local services | Docker Compose (compose.local.yaml) | Postgres, Redis, Mailpit on the Mac | Same services as the VPS, bound to localhost only | M0–M5 |

## Development team

| Tool | Purpose | Why |
|---|---|---|
| Claude Code + Codex | Two assistants in one folder | One builds, the other reviews; both on $20 plans |
| Plugins: superpowers, feature-dev, frontend-design, playwright, code-review | Method, feature flow, UI quality, browser checks, PR review | Official marketplace; project scope so both sessions in this folder match |
| Installed in M0: superpowers 7.0.2 and playwright (Claude plugins), Playwright CLI 0.1.26 (global npm) with its skill in .agents/skills | Method and browser checks | Superpowers adds a short prompt at session start; the Playwright plugin downloads its server through npx when used |
| Project skills: rs-feature, rs-product, rs-handoff, rs-architect, rs-milestone, rs-brainstorm | Repeatable project tasks | Short, shared by both assistants |
| Anthropic document-skills (M3), skill-creator, Vercel React and web-design skills (M1), /security-review | PDFs for ebooks, new project skills, React quality, security checks | Fill gaps the five plugins don't cover; see docs/SKILLS-GUIDE.md |
| Karpathy coding principles (in AGENTS.md) | Think first, keep it simple, change only what's needed, verify | Read by both assistants with no plugin cost; the Claude plugin version is optional |
| ccusage | See plan usage | Keeps the $20 plans in budget |
| Headroom (later) | Compress context | Try last; Intel Mac and proxy caveats |
| VS Code | Shared editor | Recommended extensions in .vscode |

## Deliberately not used

| Not used | Reason |
|---|---|
| Supabase, managed Postgres or Redis | VPS already covers them; avoids extra bills and lock-in |
| Vercel hosting | Coolify on our VPS is already paid for and is a learning goal |
| n8n Cloud | Self-hosted n8n is already live |
| Paid AI APIs in the MVP | Launch flows use rules; local Ollama later |
| Razorpay before P1 | Owner decision: finish the development MVP first |
