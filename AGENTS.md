# RSingh Solutions
Work from the beginer root. Follow the owner's latest scope.
For onboarding or scope decisions, read PROJECT_CONTEXT.md. Skip planning/archive/ and historical exports unless explicitly requested.
Read docs/MVP.md → Current, then only the linked active milestone and relevant specialist sections. Use docs/ROADMAP.md for scope or sequencing questions.
- Features, tests and IDs: docs/FEATURES.md
- UI: docs/DESIGN.md
- Boundaries: docs/ARCHITECTURE.md
- Tools and reasons: docs/TECH-STACK.md
- Services: docs/INFRASTRUCTURE.md
- Releases: docs/DEPLOYMENT.md
- Shared terms: docs/GLOSSARY.md (use these words; add new ones there)
- Product notes: docs/products/PRODUCT-TEMPLATE.md (one file per product)
- Payments later: docs/milestones/P1-payments.md
- Full plan, current and future: planning/full_details.html (local only, large; open only for a specific question)
Which skill when: docs/SKILLS-GUIDE.md
Skills: .agents/skills and .claude/skills (rs-feature, rs-product, rs-handoff, rs-architect). Claude Code plugins, installed as required with owner approval (see docs/SKILLS-GUIDE.md): superpowers and playwright now; feature-dev, frontend-design, code-review from M1. Codex uses Superpowers skills and its own /review.

Coding principles (Karpathy-inspired guidelines, github.com/forrestchang/andrej-karpathy-skills):
1. Think before coding. State assumptions. If a request can be read two ways, say so and ask. Point out a simpler way. Stop and ask when unclear.
2. Simplicity first. Write the least code that solves the task. No unrequested features, abstractions or configuration. If 200 lines could be 50, rewrite.
3. Surgical changes. Touch only what the task needs. Match existing style. Mention unrelated dead code instead of deleting it. Remove only what your own change made unused.
4. Goal-driven. Turn each task into a check (a test or a visible result), state a short plan with a check per step, and loop until it passes.

Check Git status and file ownership first. Preserve others' changes. One writer per file.
Do not switch branches during another editor's task. Use synthetic local test data.
The GitHub repository is PUBLIC. Never commit credentials, .env files, customer or lead data, paid ebooks or templates, workflow exports or backups. Paid files stay in products/private/ and exports in automations/private/. Check the staged diff before every commit.
Razorpay is out of scope until stage P1. Use the test payment step in M5.
Build n8n workflows on the local n8n first. Touch the VPS n8n only in a separate test project, never existing workflows.
Run the smallest useful checks. Report evidence, failures and checks not run.
The task owner updates the active checklist and replaces Current with a short handoff. Record test evidence, owner acceptance and the Git checkpoint before advancing. Avoid appending chat history.
Leave external publishing, production changes and customer communications to owner approval.
Keep docs current as part of every task, in the same commit as the code:
- docs/MVP.md Current and the active milestone checklist: always.
- docs/FEATURES.md when a feature's behaviour or test changes. docs/STRUCTURE.md when files or folders are added, moved or removed.
- docs/TECH-STACK.md when a dependency, tool or plugin is added or replaced. docs/ARCHITECTURE.md when a boundary changes.
- README.md when a command changes. docs/decisions/ for any lasting owner decision.
- planning/full_details.html only when the owner changes the plan.
- docs/log/YYYY-MM-DD.md: one line per finished task (time, assistant, ID, change, tests, branch/commit).
- docs/bugs/BUG-NNNN-*.md for every bug: version, cause commit, fix commit and the test that guards it.
A task is not done until the matching docs are updated.
Traceability: every commit message and PR names its feature or bug ID (for example `fix: BUG-0003 cart total rounding`).
