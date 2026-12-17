# RSingh Solutions roadmap

One development MVP, seven acceptance decisions and one services-only production release. Razorpay payments follow in P1. Days are working days. Estimates assume five focused hours per day and include setup. No start date is set yet.

## Release 1

| Milestone | Days | Hours | Deliverable |
|---|---|---:|---|
| [M0 · Development environment](milestones/M0-environment.md) | 1–2 | 10 | A local Next.js preview and a verified handoff between Codex and Claude Code. |
| [M1 · Website frontend](milestones/M1-frontend.md) | 3–6 | 20 | A mobile and desktop storefront with a complete sample buyer and enquiry journey. |
| [M2 · Private staging](milestones/M2-staging.md) | 7 | 5 | A restricted HTTPS preview at staging.rsinghsolutions.com and a demonstrated rollback. |
| [M3 · Digital books and free resource](milestones/M3-products.md) | 8–11 | 20 | Two buyer-ready ebooks and a free checklist with approved previews and terms. |
| [M4 · Core n8n automation](milestones/M4-automation.md) | 12–14 | 15 | Two clean workflow templates and tested enquiry, acknowledgement and reminder flows. |
| [M5 · Backend and protected delivery](milestones/M5-commerce.md) | 15–18 | 20 | A verified test purchase, using the test payment step, with recoverable delivery for each listed product. |
| [M6 · Testing and release decision](milestones/M6-launch.md) | 19–21 | 15 | An owner-approved services-only release with a verified deployment, or a documented hold. |

**Total: 21 working days · 105 hours.**

## Payments stage

| Stage | Hours | Deliverable |
|---|---:|---|
| [P1 · Razorpay payments](milestones/P1-payments.md) | 15–20 | Razorpay replaces the test payment step, the commerce checks pass and the owner approves real checkout. Onboarding and KYC time are outside this estimate. |

 [Current milestone and handoff](MVP.md). For each milestone, verify tests, review the diff, record owner approval and checkpoint, then advance. If a dependency slips, record a new forecast. Planning documents are not completion evidence.

## Scalability and improvements backlog (S1)

Ideas that don't suit the MVP but may later. Nothing here starts on its own: when a trigger is met, run an rs-architect review, get owner approval, and move the item into a milestone. Add new deferred ideas here with their trigger instead of dropping them.

| Item | Activate when | Likely milestone |
|---|---|---|
| Split the worker or a module into its own service | One part needs its own scaling, release cycle or failure isolation | After M13 |
| Turborepo for builds | Workspace builds or CI regularly take over ~5 minutes | With M10/M13 |
| Second VPS, larger host or managed PostgreSQL/Redis | VPS memory stays above ~80%, swap is used, or backups/restores get slow | After launch, by measurement |
| Kubernetes or a cloud provider (AWS/GCP/Azure) | Several hosts or clients need orchestration Coolify can't handle | M17 or later |
| Move the whole system to AWS or Azure | A larger VPS no longer meets measured load, uptime or client needs. Needs a full design first: cost compared with the VPS, data move, security, rehearsed cutover and rollback | M17 or later |
| Terraform (servers and cloud resources defined as code) | More than one server or cloud account must be rebuilt the same way, or with any AWS/Azure move | M17 or later |
| Advanced CI/CD (several environments, staged rollouts, automatic rollback) | Several services or people release often, and the M2 pipeline causes delays or failed releases | M13 or later |
| Workflow engine for many linked background jobs | Jobs depend on each other, run for hours or need replay, and the worker with Redis/BullMQ and n8n can't track them reliably | After M13 |
| Kafka or another event stream | Several services must read the same events, replay history or handle volume that Redis/BullMQ measurably can't | After M17 |
| Snowflake or another data warehouse | Reports combine several large sources, or slow the app's PostgreSQL even with a read copy | After M17 |
| Supabase or another hosted backend | Only if self-hosting cost or effort clearly exceeds it | Re-evaluate at M17 |
| CDN or edge caching beyond Cloudflare defaults | Page load or traffic measurements show a need | After launch |
| Monitoring stack (uptime, logs, alerts dashboard) | First paying customers in P1 | P1 / M6 follow-up |
| Automated dependency and circular-import analysis (e.g. madge, extra CI checks) | Codebase grows past the website and worker, or reviews keep finding the same issues | M10+ |
| Third-party skill packs (senior-architect scripts, jeffallan/claude-skills, UI/UX Pro Max, AccessLint) | A gap appears that our rs-* skills and plugins don't cover | Any, after review |
| Matt Pocock skills pack (`claude plugin install mattpocock-skills@claude-plugins-official`; Codex: `codex plugin marketplace add mattpocock/skills`) | Superpowers feels too heavy or lacking; replace it rather than run both | Any |
| Marketing skills: coreyhaines31/marketingskills, picked per milestone, not all at once (`npx skills add coreyhaines31/marketingskills --skill <names>`) | copywriting, cro, free-tools, lead-magnets (M1 copy and F01); pricing, offers (M3); emails (M4); seo-audit, schema, ai-seo, launch (M6); content-strategy (M11 blog) | M1 onward |
| Headroom context compression | Assistant plans run out regularly (check with ccusage) | Any |
| Graphify (code knowledge graph for cheaper search) | Codebase is large enough that assistants spend many tokens searching, likely after M3 | Any |
| Hermes Agent | M16 AI employees pilot | M16 |
| Paid AI APIs instead of local Ollama | Measured quality or speed of local models is not enough | M7+ |
| pgvector retrieval | JSON knowledge base stops giving good answers | M15 |
| Complex RAG and a larger knowledge system (many sources, access rules, separate search service) | pgvector fails a fixed set of test questions, or the content and users outgrow it | After M15 |
| Full planning methods: Superpowers full design with builder check, Matt Pocock wayfinder-style decision map | A project is too large for one session or a one-page design, such as complex RAG, a cloud move or many linked pipelines. Used through "Large projects" in rs-brainstorm | With that project |

## After launch

These are provisional priorities. Start only after a separate scope review. M15 and M16 are optional.

| ID | Module | Evidence | Extra hours |
|---|---|---|---|
| M7 | JSON knowledge chatbot | Answer from approved public JSON, with fallback to staff. | 12–20 |
| M8 | Jev routing | Evaluate ambiguous intent against labeled synthetic examples. | 8–16 |
| M9 | WhatsApp text automation | Handle deduplication, text and human handoff. | 12–20 |
| M10 | CMS and admin | Edit, preview, publish and restore approved sections. | 60–100 combined with M11 |
| M11 | Blog | Publish articles at /blog with metadata and redirects. | Included with M10 |
| M12 | Multimodal automation | Add voice, images, documents and video in separate tested steps. | 44–84 |
| M13 | CRM | Move pipeline ownership to crm.rsinghsolutions.com. | 50–90 |
| M14 | LMS | Verify enrollment, protected lessons and progress at learn.rsinghsolutions.com. | 80–130 |
| M15 | Optional pgvector and RAG | Benchmark retrieval against the JSON baseline before adopting. | 16–32 extra |
| M16 | AI employees | Pilot a private read-only planning assistant before adding roles. Candidate runtime: Hermes Agent (Nous Research, open source), compared with an n8n + Ollama baseline. | 6–12 extra for pilot |
| M17 | Client deployment and replication | Restore on a clean host and prove data separation for a second business. | 40–70 |

Candidate to evaluate, not a launch dependency: Hermes Agent for M16 (and as a WhatsApp option in M9). It needs a model with 64k-token context, so check model cost and run it isolated from the live site, with approvals and allowlists on.

Base expansion: 306–530 hours. Combined with launch: 411–635 hours, or 426–655 hours with P1. Count M10–M11 once. Optional M15 and M16 add 22–44 hours together, plus a week of observation for M16. Full course production, client customization and provider approval delays are outside this estimate.
