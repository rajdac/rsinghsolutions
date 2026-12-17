# RSingh Solutions project context

## Why we are building this

RSingh Solutions helps small business owners reduce repetitive work. The site has two customer paths. A visitor can buy a practical ebook or automation template and use it independently, or request help designing and implementing a solution. A buyer who wants help setting up a template should find that option on its product page.

The owner also wants hands-on experience developing, deploying and supporting the system on a real VPS. Use RSingh Solutions as the first working example. Later, repeat the setup for a second business with its own brand, credentials, data and backups. Explain significant commands and verify results so the owner can repeat the work.

## Confirmed setup (owner, 17 December 2026)

| Item | State |
|---|---|
| Workspace | Develop on the owner's Mac (Intel, 16 GB RAM) in the `beginer` folder. The name stays. |
| Assistants | Claude Code and Codex both work in this same folder, one writer per file. Both are on entry plans, so keep sessions short and context small. |
| Local tools | Node 26, pnpm (version pinned in package.json), Git, GitHub CLI, Docker 29.10.2. Local n8n 2.40.6 passed a clean startup check on 17 Dec. |
| Repository | `rajdac/rsinghsolutions` on GitHub, **public** (free plan). Connected to this folder as `origin`. See "Public repository rules" below. |
| VPS | Linux VPS, 4 vCPU, 8 GB RAM, 200 GB, reachable. Provider and access details are in planning/private-details.md (local only). Runs Docker, Coolify, n8n (live, with its own PostgreSQL) and Ollama (llama3.2:3b). Measure free memory before adding workloads. Preserve existing services. |
| Domain | rsinghsolutions.com is active but serves no site yet. DNS is on Cloudflare. |
| Payments | Razorpay is deferred until after the development MVP (stage P1). No payment onboarding before then. |
| Master plan | `planning/full_details.html` holds everything, current and future. Plan v5 was merged into it. |

## Folder layout

The root holds only project files. All planning material lives in `planning/`. Git ignores its archive, and Docker ignores the whole folder. The full file-by-file plan is in [docs/STRUCTURE.md](docs/STRUCTURE.md).

| Folder or file | Holds |
|---|---|
| `apps/web/` | The website (Next.js). `apps/worker/` arrives in M5. |
| `docs/` | Status, roadmap, milestones, features, design, architecture, tech stack, structure, decisions, product notes |
| `products/` | Product notes; `products/private/` (ignored) holds paid files |
| `automations/` | n8n notes; `automations/private/` and `personal/` (ignored) hold exports |
| `infra/` | Inactive Docker and CI templates; scripts later |
| `.claude/`, `.agents/`, `.vscode/` | Plugins and skills for each assistant, editor settings |
| `planning/` | full_details.html, Plan v5, handbooks and starter ZIP (public); archive (local only) |
| Root files | README (commands), PROJECT_CONTEXT, AGENTS/CLAUDE (assistant rules), CONTRIBUTING (workflow), SECURITY (public-repo rules), package and compose files |

## Development team

| Tool | Use |
|---|---|
| Claude Code plugins (project scope, `.claude/settings.json`) | superpowers and playwright from `claude-plugins-official`, installed 17 Dec. feature-dev, frontend-design and code-review follow in M1. |
| Codex | Superpowers (Codex plugin) and the Playwright CLI skill in `.agents/skills`; built-in `/review` |
| Project skills | rs-feature, rs-product, rs-handoff, rs-architect, rs-milestone, rs-brainstorm in both `.claude/skills` and `.agents/skills` |
| Usage and context | `npx ccusage@latest` and `npx @ccusage/codex@latest`; Headroom only after the basic setup works |
| Not needed now | Hermes Agent (candidate for M16); "antai" skill awaiting owner clarification |

One assistant builds, the other reviews. Tools, versions and reasons are in [docs/TECH-STACK.md](docs/TECH-STACK.md).

## Current status (17 December 2026)

M0 was accepted on 17 December 2026 (tag `m0-accepted`) and M1 is next. The workspace, Next.js scaffold, ignore rules, starter docs and plugin settings exist. The site installs, previews, lints and builds, the public repo is connected, the M0 tools are installed, and both assistants pass the fresh-session check. Check [docs/MVP.md](docs/MVP.md) for the live status.

## How to resume with Claude Code or Codex

Open the same `beginer` root. [CLAUDE.md](CLAUDE.md) imports [AGENTS.md](AGENTS.md). Both tools share files and Git history. Their chats, usage allowances and browser checklists are independent.

1. Read [MVP.md](docs/MVP.md) under **Current** for the active task, evidence and next action. Follow its link to the active milestone.
2. Use only the specialist references below that answer a question about this task. Keep `planning/` out of routine session context.
3. Check existing work before editing. One writer owns each file. Agree on branch changes in the shared checkout. Use the second assistant for an independent review or a separate task when useful.
4. Before handing off, record tests run, skipped checks, blockers and one next action in the active milestone and MVP.md. Record owner acceptance and the actual Git checkpoint before advancing.

**Suggested first prompt**

> Read PROJECT_CONTEXT.md, the Current block in docs/MVP.md and the linked milestone. Summarize our business goal, the current deliverable, what is verified and the next unfinished step. Do not install, publish or deploy anything during this orientation.

## What must work in the first release

The target is **one development MVP across seven milestones, 21 working days and roughly 105 focused hours**. Use this as a planning budget. The start date is 17 December 2026. Day 21 is a release decision, subject to evidence and owner approval.

| Milestone | Days | Outcome |
|---|---|---|
| M0 | 1–2 | Shared development environment, local preview, Git and verified handoff |
| M1 | 3–6 | Responsive storefront, service offers and sample customer journeys |
| M2 | 7 | Protected staging deployment and rollback rehearsal |
| M3 | 8–11 | Two ebooks and a free checklist with reviewed sales copy |
| M4 | 12–14 | Two reusable n8n templates and tested lead workflows |
| M5 | 15–18 | Orders, protected digital delivery and recovery, using a test payment step |
| M6 | 19–21 | Recovery checks, owner decision and a services-only release if ready |
| P1 | after M6 | Razorpay checkout, receipts and real-money release checks |

**Storefront.** Use a minimal RS monogram and wordmark, Deep Ocean Teal, real product previews and two prominent actions, “Explore products” and “Book a free call”. Demonstrate lead capture, follow-up and purchase delivery using labeled sample data. Include a savings calculator, booking, WhatsApp contact, FAQs and policies.

**Launch catalog.** B01 is *AI for Small Business Owners*, B02 is *25 Business Tasks You Can Automate*, T01 captures enquiries in Google Sheets, T02 sends follow-up reminders and daily lead summaries, and F01 is a free business automation checklist. Working prices from the plan are ₹299, ₹399, ₹999 and ₹1,499; titles and prices need owner confirmation. Verify every package as a buyer and keep paid originals private.

**Services.** Offer n8n workflows, AI agents, WhatsApp automation, call automation, Google Sheets and Apps Script, Python automation and custom software. Demonstrating an offering does not require implementing every service in the MVP.

**Release boundary.** The MVP release is services-only: enquiries, booking, WhatsApp contact, the free checklist and product pages, with buying shown as "coming soon" or as an enquiry. M5 builds and tests the full order and delivery path with a test payment step that only works locally and on staging. Real checkout starts in P1, after Razorpay onboarding and the commerce checks pass. A successful payment unlocks only the purchased files. Failed or duplicate events must never create extra grants.

## Public repository rules

The GitHub repository is public, so anyone can read every committed file and every Actions log.

- Commit only application code, docs and sample fixtures. Never commit credentials, `.env` files, customer or lead data, paid ebooks, paid n8n templates, private workflow exports or backups.
- Paid products live in `products/private/` and internal workflow exports in `automations/private/`. Both are ignored by Git and the Docker build. Git keeps only a manifest with version and checksum.
- Secrets go in GitHub Actions secrets, Coolify and local `.env` files only. Workflows must not print them.
- Container images go to GHCR as a **private** package. Check its visibility after the first push, because package visibility is set separately from the repository.
- Do not document internal admin URLs, IP addresses, hosting provider, access tools or private network names in committed files.
- The main planning files are public by owner decision on 17 December 2026, with server details, private addresses and business strategy removed. planning/archive/ is ignored and stays on the Mac.

## Architecture and deployment

- Build the frontend with fixtures first. Use a pnpm workspace, Next.js, React and TypeScript in `apps/web`. Keep business logic server-side. Add `apps/worker` for reliable fulfillment. Use Python for specialized work when needed.
- Self-host PostgreSQL with a separate application database. Redis caches replaceable data. Use pg-boss for durable work and Coolify schedules for maintenance. No Supabase service dependency.
- n8n is core to the MVP. Build and test workflows on the local Mac n8n with synthetic data. The VPS n8n serves staging and, after approval, live use; test there in a separate, clearly named project or folder. Preserve leads in the application before dispatching acknowledgements, Sheet updates, reminders and reporting. Keep payment validation and access control in the application. A model or integration outage must not block an order or lose a lead.
- Proposed services: transactional email and private object storage now; Razorpay in P1. Use test credentials, synthetic leads and controlled recipients during development.
- Delivery path: local Git → public GitHub repository → GitHub Actions → private GHCR image → Coolify at `staging.rsinghsolutions.com` → owner approval → same digest at `rsinghsolutions.com`. Verify credentials, backup recovery and rollback before going live.

## Later work

P1 adds Razorpay. M7–M17 cover a public JSON chatbot, Jev classification, WhatsApp text and media, CMS and blog, CRM at `crm.rsinghsolutions.com`, courses at `learn.rsinghsolutions.com`, optional pgvector retrieval, personal AI employees (Hermes Agent is a candidate runtime) and client deployment. Keep personal records separate. Use deterministic rules for routine work. Retain local inference unless measurement supports changing providers. Do not make future modules launch dependencies.

## Where to look

| Question | Reference |
|---|---|
| What is active, blocked or undecided? | [Shared status](docs/MVP.md) |
| What comes next? | [M0–M17 roadmap](docs/ROADMAP.md) |
| What should the visitor be able to do? | [Feature checks and IDs](docs/FEATURES.md) and [design](docs/DESIGN.md) |
| Which component owns this work? | [Architecture](docs/ARCHITECTURE.md) |
| Which tools and why? | [Tech stack](docs/TECH-STACK.md) |
| Where does each file go? | [Folder structure](docs/STRUCTURE.md) |
| What was decided and when? | [Decisions](docs/decisions/) |
| Which skill do I use when? | [Skills guide](docs/SKILLS-GUIDE.md) |
| How do we work together? | [Contributing](CONTRIBUTING.md) and [security](SECURITY.md) |
| How do we operate or release it? | [Infrastructure](docs/INFRASTRUCTURE.md) and [deployment](docs/DEPLOYMENT.md) |
| Where are the detailed examples? | [Full details](planning/full_details.html), the owner's master plan for current and future work. It includes all of the [Version 5 plan](planning/RSingh-Plan-v5.html). Also the [development handbook](planning/RSingh-Development.html) and [skills handbook](planning/RSingh-Skills.html). All are local only, not in Git. |

The latest owner instructions, verified project state and active Markdown documents guide implementation. Update planning/full_details.html when the plan changes; Plan v5 is now its source edition and is not maintained separately. Where the HTML handbooks differ from this file (for example on payments in M5 or a private repository), this file wins. Earlier drafts in `planning/archive/` are historical. The starter ZIP (planning/RSingh-Development-Kit-v5.zip) is a portable snapshot. Do not extract its templates over newer live files.
