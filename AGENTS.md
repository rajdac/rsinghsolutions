# RSingh Solutions

Work from the beginer root. Follow the owner's latest scope.

## What to read

Read docs/MVP.md → Current, then only the linked active milestone and relevant specialist sections. For onboarding or scope decisions, read PROJECT_CONTEXT.md. Use docs/ROADMAP.md for scope or sequencing questions. Skip planning/archive/ and historical exports unless explicitly requested.

- Features, tests and IDs: docs/FEATURES.md
- UI: docs/DESIGN.md
- Boundaries: docs/ARCHITECTURE.md
- Tools and reasons: docs/TECH-STACK.md
- Services: docs/INFRASTRUCTURE.md
- Releases: docs/DEPLOYMENT.md
- Shared terms: docs/GLOSSARY.md (use these words; add new ones there)
- Product notes: docs/products/PRODUCT-TEMPLATE.md (one file per product)
- Payments later: docs/milestones/P1-payments.md
- Skills and plugins, and when to use them: docs/SKILLS-GUIDE.md. Ask the owner before installing any.
- Full plan, current and future: planning/full_details.md (public, large; search it for a specific question). It is a copy of full_details.html.

## Coding principles

Karpathy-inspired guidelines, github.com/forrestchang/andrej-karpathy-skills:

1. Think before coding. State assumptions. If a request can be read two ways, say so and ask. Point out a simpler way. Stop and ask when unclear.
2. Simplicity first. Write the least code that solves the task. No unrequested features, abstractions or configuration. If 200 lines could be 50, rewrite.
3. Surgical changes. Touch only what the task needs. Match existing style. Mention unrelated dead code instead of deleting it. Remove only what your own change made unused.
4. Goal-driven. Turn each task into a check (a test or a visible result), state a short plan with a check per step, and loop until it passes.

## Keep improving

The owner wants the code, architecture and process to get better with each milestone.

- For a new feature or an area the project has not tried before, follow "New or unfamiliar work" in the rs-feature skill: brainstorm (with rs-brainstorm, not superpowers:brainstorming), plan, build with past lessons, review. Small fixes can skip the brainstorm.
- If the same functionality is being changed for the third time without settling, pause and tell the owner. Then follow "When work keeps going round" in rs-brainstorm.
- When something goes wrong or a review finds a problem, fix it, then add the lesson to the skill, test or doc that would have caught it.
- Improve code in the area you are working on when it helps the task. Propose larger changes separately, with the reason and cost, and put them in the S1 backlog in docs/ROADMAP.md if they can wait.
- Explain what was learned to the owner in plain words.

## Checks

Run the smallest useful check while working. Before every commit that changes code, run `pnpm lint`, `pnpm typecheck` and `pnpm build`. Report evidence, failures and checks not run.

## Git

- Check `git status` and file ownership first. Preserve others' changes. One writer per file.
- From M1, build each feature or fix on its own branch (for example `feat/W01-homepage`) and open a pull request. The other assistant reviews and the owner merges. Docs-only updates may go on main.
- Do not switch branches during another editor's task.
- Name the feature or bug ID in every commit message and PR (for example `fix: BUG-0003 cart total rounding`).
- Ask the owner before every push.

## Safety

- The GitHub repository is PUBLIC. Never commit credentials, .env files, customer or lead data, paid ebooks or templates, workflow exports or backups. Check the staged diff before every commit.
- Paid files stay in products/private/, large or original media in assets/private/ (see assets/README.md) and exports in automations/private/. Use synthetic local test data.
- Ignored files have no copy on GitHub. Never run `git clean` or bulk-delete ignored files.
- Build n8n workflows on the local n8n first. Touch the VPS n8n only in a separate test project, never existing workflows.
- Razorpay is out of scope until stage P1. Use the test payment step in M5.
- Leave external publishing, production changes and customer communications to owner approval.

## Keep docs current

In the same commit as the work, always update:

- docs/MVP.md Current (replace it with a short handoff, no chat history) and the active milestone checklist.
- docs/log/YYYY-MM-DD.md: one line per finished task.

Update these only when the change affects them:

- docs/FEATURES.md: a feature's behaviour or test. docs/STRUCTURE.md: files or folders added, moved or removed.
- docs/TECH-STACK.md: a dependency, tool or plugin. docs/ARCHITECTURE.md: a boundary. README.md: a command.
- docs/decisions/: a lasting owner decision. docs/bugs/BUG-NNNN-*.md: every bug, with version, cause commit, fix commit and the test that guards it.
- planning/full_details.html, then its .md copy: only when the owner changes the plan. It is public, so leave out private addresses, server details, business strategy and customer details. Those go in planning/private-details.md (local only).

Record test evidence, owner acceptance and the Git checkpoint before moving to the next milestone. After the owner accepts, tag that commit `m0-accepted`, `m1-accepted` and so on. README.md ("Find or recover an older version") shows how to tag and recover.
