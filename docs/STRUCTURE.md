# RSingh Solutions · full folder structure (updated 17 Dec 2026)

Key: ✅ exists now · 🆕 create in M0, before coding · ⏳ later milestone (shown in brackets) · 🔒 ignored by Git (never public)
✅ items exist. Remaining 🆕: LICENSE (owner to choose).

```
beginer/
│
│ ── Instructions and context ─────────────────────────────────────────────
├── PROJECT_CONTEXT.md ............ ✅ Why we build this, owner decisions, public-repo rules
├── AGENTS.md ..................... ✅ Shared rules for Claude Code and Codex
├── CLAUDE.md ..................... ✅ One line: @AGENTS.md
├── README.md ..................... ✅ Verified setup and daily commands
├── CONTRIBUTING.md ............... ✅ Branch, PR, review and commit rules for both assistants
├── SECURITY.md ................... ✅ Public-repo note: how to report an issue, what is never committed
├── LICENSE ....................... 🆕 Owner to choose (code licence; products have their own)
│
│ ── Root configuration ───────────────────────────────────────────────────
├── .gitignore .................... ✅ Secrets, paid files, exports, local docs
├── .dockerignore ................. ✅ Same, for image builds
├── .env.example .................. ✅ Variable names only
├── .env .......................... ✅🔒 Local Postgres password for compose
├── .editorconfig ................. ✅ Same spacing and line endings
├── .nvmrc ........................ ✅ Node 26
├── package.json .................. ✅ Workspace scripts (dev, build, lint, typecheck) · ⏳ test, test:e2e, db:* (M1/M5)
├── pnpm-workspace.yaml ........... ✅ apps/* (⏳ add packages/* when used)
├── pnpm-lock.yaml ................ ✅ Exact dependency versions
├── compose.local.yaml ............ ✅ Local Postgres, Redis, Mailpit
├── sync-skills.sh ................ ✅ Copies .agents/skills to .claude/skills
│
│ ── Docs ──────────────────────────────────────────────────────────────────
├── docs/
│   ├── MVP.md .................... ✅ Current task, decisions needed, status table
│   ├── ROADMAP.md ................ ✅ M0–M6, P1, M7–M17 with hours
│   ├── STRUCTURE.md .............. ✅ This tree, kept up to date
│   ├── GLOSSARY.md ............... ✅ Shared project terms
│   ├── TECH-STACK.md ............. ✅ Each tool, why, and when it arrives
│   ├── FEATURES.md ............... ✅ IDs and release checks W01–W08
│   ├── DESIGN.md ................. ✅ Brand tokens, fonts, UI checks
│   ├── ARCHITECTURE.md ........... ✅ Ownership and boundaries
│   ├── INFRASTRUCTURE.md ......... ✅ Mac, VPS, ports, testing tools
│   ├── DEPLOYMENT.md ............. ✅ Release procedure
│   ├── TESTING.md ................ ⏳ (M1) How to run unit, browser and accessibility tests
│   ├── RUNBOOK.md ................ ⏳ (M2) Rollback, restore and incident steps
│   ├── CONTENT.md ................ ⏳ (M1) Approved site copy, taglines, FAQ answers
│   ├── milestones/
│   │   ├── M0-environment.md ..... ✅ Setup, Git, plugins
│   │   ├── M1-frontend.md ........ ✅ Storefront with fixtures
│   │   ├── M2-staging.md ......... ✅ CI, GHCR, Coolify staging, rollback
│   │   ├── M3-products.md ........ ✅ B01, B02, F01
│   │   ├── M4-automation.md ...... ✅ T01, T02, n8n flows
│   │   ├── M5-commerce.md ........ ✅ Orders, delivery, test payment
│   │   ├── M6-launch.md .......... ✅ Services-only release decision
│   │   └── P1-payments.md ........ ✅ Razorpay after the MVP
│   ├── products/
│   │   ├── PRODUCT-TEMPLATE.md ... ✅ Template for product notes
│   │   ├── B01.md ................ ⏳ (M3) AI for Small Business Owners
│   │   ├── B02.md ................ ⏳ (M3) 25 Business Tasks You Can Automate
│   │   ├── F01.md ................ ⏳ (M3) Free automation checklist
│   │   ├── T01.md ................ ⏳ (M4) Enquiry to Google Sheets
│   │   └── T02.md ................ ⏳ (M4) Follow-up reminder and daily summary
│   ├── releases/
│   │   └── RELEASE-TEMPLATE.md ... ⏳ (M2) Digest, SHA, checks, approval per release
│   ├── log/
│   │   ├── README.md ............. ✅ How to log each finished task
│   │   └── YYYY-MM-DD.md ......... ✅ One file per working day (from M0)
│   ├── bugs/
│   │   ├── README.md ............. ✅ How to trace a bug
│   │   ├── BUG-TEMPLATE.md ....... ✅ Bug record template
│   │   └── BUG-NNNN-*.md ......... ✅ One per bug (including BUG-0001)
│   ├── designs/ .................. ⏳ (M1) One approved short design per new feature
│   ├── decisions/
│   │   └── 0001-public-repo.md ... ✅ Short decision records (public repo, Razorpay later, no Supabase)
│   └── modules/ .................. ⏳ (after launch) one file per module
│       ├── CHATBOT.md ............ ⏳ M7 JSON knowledge chatbot
│       ├── JEV.md ................ ⏳ M8 routing
│       ├── WHATSAPP.md ........... ⏳ M9 / M12 messaging and media
│       ├── CMS.md ................ ⏳ M10 admin and CMS
│       ├── BLOG.md ............... ⏳ M11 blog
│       ├── CRM.md ................ ⏳ M13 CRM
│       ├── LMS.md ................ ⏳ M14 courses
│       ├── RAG.md ................ ⏳ M15 optional pgvector
│       ├── AI-EMPLOYEES.md ....... ⏳ M16 private assistants
│       └── CLIENT-DEPLOYMENT.md .. ⏳ M17 second business
│
│ ── Assistant skills and plugins ─────────────────────────────────────────
├── .claude/
│   ├── settings.json ............. ✅ Team plugins at project scope (no secrets):
│   │                                  superpowers, playwright
│   │                                  @claude-plugins-official (others in M1)
│   ├── settings.local.json ....... 🔒 Personal overrides
│   └── skills/
│       ├── rs-feature/SKILL.md ... ✅ Build or review one feature by ID
│       ├── rs-product/SKILL.md ... ✅ Prepare one product for a buyer test
│       ├── rs-handoff/SKILL.md ... ✅ Update Current for the other assistant
│       ├── rs-architect/SKILL.md . ✅ Architecture decisions within our stack
│       ├── rs-milestone/SKILL.md . ✅ Save, publish, close and recover milestones
│       └── rs-brainstorm/SKILL.md  ✅ Agree what to build before any code
├── .agents/
│   └── skills/
│       ├── rs-feature/SKILL.md ... ✅ Same skill for Codex
│       ├── rs-product/SKILL.md ... ✅
│       ├── rs-handoff/SKILL.md ... ✅
│       ├── rs-architect/SKILL.md . ✅
│       ├── rs-milestone/SKILL.md . ✅
│       ├── rs-brainstorm/SKILL.md  ✅
│       └── playwright-cli/ ....... ✅ (playwright-cli install --skills=agents)
│   (Codex Superpowers is a Codex plugin, installed from its Plugins screen, outside the repo) ✅
├── .vscode/
│   ├── extensions.json ........... ✅ Recommended extensions
│   └── settings.json ............. ✅ Format on save, ESLint
│
│ ── Website: apps/web ────────────────────────────────────────────────────
├── apps/web/
│   ├── package.json .............. ✅ Next 16.5.3, React 19, Tailwind 4
│   ├── README.md ................. ✅ App commands and rules
│   ├── AGENTS.md ................. ✅ Next.js version notes (auto-generated)
│   ├── CLAUDE.md ................. ✅ One line: @AGENTS.md, so Claude Code reads those notes
│   ├── next.config.ts ............ ✅
│   ├── tsconfig.json ............. ✅
│   ├── eslint.config.mjs ......... ✅
│   ├── .env.local ................ ✅🔒 Local site settings
│   ├── Dockerfile ................ ⏳ (M2) from infra/web.Dockerfile.example
│   ├── vitest.config.ts .......... ⏳ (M1) unit tests
│   ├── playwright.config.ts ...... ⏳ (M1) browser tests at 375 and 1440 px
│   ├── public/
│   │   ├── brand/ ................ ✅ Empty; logo, monogram, og-image in M1
│   │   ├── images/ ............... ✅ Empty; web-ready page images from M1
│   │   └── previews/ ............. ✅ Empty; sample pages in M3, never full paid files
│   ├── src/app/
│   │   ├── layout.tsx ............ ✅ Fonts, metadata
│   │   ├── globals.css ........... ✅ Brand tokens
│   │   ├── page.tsx .............. ✅ Home (placeholder → M1)            W01
│   │   ├── favicon.ico ........... ✅ (⏳ replace with RS monogram)
│   │   ├── store/page.tsx ........ ⏳ (M1) Catalog                         W02
│   │   ├── store/[slug]/page.tsx . ⏳ (M1) Product detail + "Request setup"
│   │   ├── cart/page.tsx ......... ⏳ (M1) Cart, totals, empty state
│   │   ├── checkout/page.tsx ..... ⏳ (M1 preview, M5 test step, P1 Razorpay)  W07
│   │   ├── services/page.tsx ..... ⏳ (M1) Seven services                  W03
│   │   ├── services/[slug]/page.tsx ⏳ (M1) One service + enquiry form
│   │   ├── book/page.tsx ......... ⏳ (M1) Free call booking link
│   │   ├── contact/page.tsx ...... ⏳ (M1) Enquiry form, WhatsApp link
│   │   ├── calculator/page.tsx ... ⏳ (M1) Savings calculator             W04
│   │   ├── free-checklist/page.tsx ⏳ (M1) F01 request, separate opt-in   W05
│   │   ├── demos/page.tsx ........ ⏳ (M1) Three labelled simulations
│   │   ├── faq/page.tsx .......... ⏳ (M1)                                  W06
│   │   ├── policies/privacy/page.tsx  ⏳ (M1 draft, M6 final)
│   │   ├── policies/terms/page.tsx    ⏳
│   │   ├── policies/refund/page.tsx   ⏳ (needed for Razorpay in P1)
│   │   ├── policies/delivery/page.tsx ⏳
│   │   ├── orders/[id]/page.tsx .. ⏳ (M5) Order status and downloads
│   │   ├── not-found.tsx error.tsx  ⏳ (M1) Friendly error pages
│   │   ├── sitemap.ts robots.ts .. ⏳ (M1)
│   │   └── api/
│   │       ├── health/route.ts ... ⏳ (M2) Health probe for Coolify
│   │       ├── enquiries/route.ts  ⏳ (M4) Save lead, then notify n8n
│   │       ├── freebie/route.ts .. ⏳ (M4) F01 request
│   │       ├── orders/route.ts ... ⏳ (M5) Create order from server prices
│   │       ├── payments/test/route.ts ⏳ (M5) Test payment step, off in production
│   │       ├── downloads/[token]/route.ts ⏳ (M5) Expiring download link
│   │       └── webhooks/razorpay/route.ts ⏳ (P1)
│   ├── src/components/ ........... ⏳ (M1) Header, Footer, Hero, ProductCard, ServiceCard, CTA, Logo
│   ├── src/features/
│   │   ├── catalog/ .............. ⏳ (M1) Product list and detail logic
│   │   ├── cart/ ................. ⏳ (M1) Cart state and totals
│   │   ├── calculator/ ........... ⏳ (M1) Savings formula + tests
│   │   ├── enquiry/ .............. ⏳ (M1 form, M4 server)
│   │   └── checkout/ ............. ⏳ (M5)
│   ├── src/content/
│   │   ├── products.json ......... ⏳ (M1) B01, B02, T01, T02 fixtures
│   │   ├── services.json ......... ⏳ (M1) Seven services
│   │   └── faq.json .............. ⏳ (M1)
│   ├── src/lib/ .................. ⏳ (M1) env, format (₹), validation (zod)
│   ├── src/server/ ............... ⏳ (M5) db, payments (interface + test provider), email, storage
│   ├── src/types/ ................ ⏳ (M1)
│   └── tests/
│       ├── unit/ ................. ⏳ (M1) calculator, cart
│       └── e2e/ .................. ⏳ (M1) both journeys, keyboard, axe
│
│ ── Worker and shared packages ───────────────────────────────────────────
├── apps/worker/ .................. ⏳ (M5) pg-boss jobs: fulfilment, email retry, reconciliation
│   ├── package.json src/index.ts src/jobs/  ⏳
│   └── Dockerfile ................ ⏳
├── apps/crm/ ..................... ⏳ (M13) crm.rsinghsolutions.com
├── apps/learn/ ................... ⏳ (M14) learn.rsinghsolutions.com
├── packages/ ..................... ⏳ only when two apps share code
│   ├── database/ ................. ⏳ (M5) Drizzle schema and migrations
│   ├── contracts/ ................ ⏳ (M5) Event and API types shared by web and worker
│   ├── config/ ................... ⏳ Shared ESLint/TS config
│   ├── ui/ ....................... ⏳ (M10+) Shared components
│   └── auth/ ..................... ⏳ (M10+) Admin sign-in
│
│ ── Products and automations ─────────────────────────────────────────────
├── products/
│   ├── README.md ................. ✅ Rule: paid files live only in private/
│   ├── manifest.json ............. ⏳ (M3) IDs, versions, checksums (no URLs)
│   └── private/ .................. ✅🔒
│       ├── B01/ B02/ F01/ ........ ✅🔒 Empty; sources and PDFs in M3
│       └── T01/ T02/ ............. ✅🔒 Empty; M4: clean n8n exports, guides, sample data
├── automations/
│   ├── README.md ................. ✅ What may be committed
│   ├── n8n/README.md ............. ⏳ (M4) Workflow list, triggers, retry notes (no exports)
│   ├── python/ ................... ⏳ Later helper scripts
│   ├── private/ .................. ✅🔒 Site's own workflow exports
│   └── personal/ ................. ✅🔒 Personal automations
├── assets/
│   ├── README.md ................. ✅ Which media goes where, sizes and names
│   ├── branding/ ................. ✅ Empty; logo source files in M1
│   ├── mockups/ .................. ✅ Empty; design screenshots in M1
│   └── private/ .................. ✅🔒 images/ video/ audio/ marketing/ originals
│
│ ── Infrastructure and CI ────────────────────────────────────────────────
├── infra/
│   ├── web-ci.yml.example ........ ✅ Inactive CI template
│   ├── web.Dockerfile.example .... ✅ Inactive image template
│   ├── scripts/ .................. ⏳ (M2) backup.sh, restore-test.sh
│   └── monitoring/ ............... ⏳ (M6) Health and alert notes
├── .github/
│   ├── workflows/checks.yml ...... ⏳ (M2) Lint, types, tests, build on each PR
│   ├── workflows/release.yml ..... ⏳ (M2) Build, smoke-test, push private GHCR image
│   ├── pull_request_template.md .. ⏳ (M1) Feature ID, tests, risks, rollback
│   └── dependabot.yml ............ ⏳ (M2) Dependency updates
│
│ ── Local only, never in Git 🔒 ───────────────────────────────────────────
├── planning/ ...................... ✅ Plan and handbooks, public; archive/ 🔒 local only
│   ├── README.md ................. ✅ What each file is
│   ├── full_details.html ......... ✅ Master plan (update this one)
│   ├── RSingh-Plan-v5.html ....... ✅ Source edition of the master plan
│   ├── RSingh-Development.html ... ✅ Development handbook
│   ├── RSingh-Skills.html ........ ✅ Skills and plugins handbook
│   ├── *.md ...................... ✅ Markdown copy of each HTML file above
│   ├── RSingh-Development-Kit-v5.zip ✅ Portable snapshot
│   └── archive/ .................. ✅ Earlier drafts
└── node_modules/ ................. ✅🔒 pnpm store (rerun pnpm install)
```

## Plugins and tools (M0 set installed, the rest after go-ahead)
- Claude Code, project scope: superpowers and playwright in M0; feature-dev, frontend-design and code-review in M1 (`@claude-plugins-official`).
- Codex: Superpowers (Codex Plugins screen), Playwright CLI skill (.agents/skills), built-in /review.
- Both: `npx ccusage@latest` / `npx @ccusage/codex@latest` for plan usage; Headroom last.
- "antai" skill: waiting for the owner's answer.
