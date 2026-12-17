# Which skill to use, and when

You rarely need to name a skill. Skills load by themselves when the request matches them, so plain words usually work. Name one when you want to be sure. In Claude Code, type `/` to see the exact command names the installed plugins add (they look like `/plugin-name:skill`).

## Install as required (owner decision, 17 Dec 2026)

Install a plugin or skill only when the current milestone needs it, and ask the owner before each install: say what it is, why now, and the command. Record it in TECH-STACK.md and the daily log.

| When | Install |
|---|---|
| M0 | Superpowers and Playwright (Claude plugins); Superpowers skills and Playwright CLI skill (Codex) |
| M1 | frontend-design, feature-dev, code-review, Vercel React skills, first marketing skills |
| M3 | Anthropic document-skills |
| Later | See the S1 backlog in ROADMAP.md |

Project skills (rs-feature, rs-product, rs-handoff, rs-architect, rs-milestone) are kept in both .agents/skills and .claude/skills.

## Daily flow

| Moment | Claude Code | Codex | Say this |
|---|---|---|---|
| Start of a session | rs-handoff (read side) | rs-handoff | "Read Current in docs/MVP.md and tell me the next step." |
| New idea or unclear feature | Superpowers brainstorming, in "grill me" style | same | "Brainstorm W03 and grill me: one question at a time until nothing is unclear." |
| Turn it into steps | Superpowers writing-plans | Superpowers writing-plans | "Write a plan for W03 with a check for each step." |
| Decide where code goes, a new service, a data model | rs-architect | rs-architect | "Use rs-architect: where should order state live?" |
| Build one feature | feature-dev, or rs-feature | rs-feature | "Use rs-feature for W01." |
| Build or polish a page | frontend-design (follows docs/DESIGN.md) | — | "Use frontend-design for the homepage hero." |
| Write tests first | Superpowers test-driven-development | same | "Agree the seams to test, then write the calculator test first." Test behaviour at public seams, not internals. |
| Something is broken | Superpowers systematic-debugging | same | "Debug why the cart total is wrong. Find the cause first." |
| Check it in a browser | playwright plugin | Playwright CLI skill | "Open localhost:3000 at 375 px and check the menu works." |
| Before saying done | Superpowers verification-before-completion | same | "Verify W01 against its check in FEATURES.md." |
| Review the other assistant's work | code-review | built-in `/review` | "Review this PR." |
| Prepare an ebook or template | rs-product | rs-product | "Use rs-product for B01." |
| Save, publish or close a milestone, or recover older files | rs-milestone | rs-milestone | "Use rs-milestone to close M0." or "Show me the files from M0." |
| End of a session | rs-handoff | rs-handoff | "Do the handoff." |
| Check plan usage | `npx ccusage@latest` (terminal) | `npx @ccusage/codex@latest` | — |

## Rules of thumb

- One skill per step. Don't stack several on a small task.
- Small fixes need no skill. The Karpathy principles in AGENTS.md apply to every task anyway.
- One assistant builds, the other reviews.
- If a skill feels too heavy for the task, say "skip the skill, just do X".

## Extra skills (owner's list, 17 Dec 2026)

Checked against what we already have. Install each only when its milestone starts.

| Skill | Use it for | Install | When |
|---|---|---|---|
| Anthropic document-skills (pdf, docx, xlsx, pptx) | Making and checking the B01, B02 and F01 PDFs | `/plugin marketplace add anthropics/skills` then `/plugin install document-skills@anthropic-agent-skills` | M3 |
| Anthropic example-skills (includes skill-creator, webapp-testing) | Turning a working routine into a new rs-* skill | `/plugin install example-skills@anthropic-agent-skills` | When a routine repeats |
| Vercel react-best-practices + web-design-guidelines | React/Next.js performance and UI/accessibility review | `npx skills add vercel-labs/agent-skills --skill vercel-react-best-practices --skill web-design-guidelines --agent claude-code codex` (review the source first) | M1 |
| Security review | Check a branch for security problems before merging | Built into Claude Code: `/security-review`. Codex: `/review` | Every PR with server code (M4+) |

Already covered, so not added: PRD/spec skills (Superpowers brainstorming and writing-plans), TDD (Superpowers), browser testing (Playwright), workflow packs such as jeffallan/claude-skills (Superpowers), UI/UX Pro Max (frontend-design + DESIGN.md), AccessLint (axe tests), codebase mapping (STRUCTURE.md and ARCHITECTURE.md).

## Marketing skills (later)

From [coreyhaines31/marketingskills](https://github.com/coreyhaines31/marketingskills), one of the most used marketing packs. Install only the ones a milestone needs, never the whole pack:

| Milestone | Skills | Use |
|---|---|---|
| M1 | copywriting, cro, free-tools, lead-magnets | Homepage and service copy, conversion of the two main actions, the savings calculator, the F01 offer |
| M3 | pricing, offers | Product prices and bundles |
| M4 | emails | Follow-up and freebie email sequences |
| M6 | seo-audit, schema, ai-seo, launch | Launch SEO, JSON-LD, AI search visibility, launch plan |
| M11 | content-strategy | Blog topics |

Install example: `npx skills add coreyhaines31/marketingskills --skill copywriting cro`. Review each SKILL.md first. Truthful copy only: no fake testimonials or invented results.

Reviewed, not installed: mattpocock/skills. Its useful ideas are folded in instead of installing a second method next to Superpowers: "grill me" questioning (brainstorming row), testing at agreed seams (TDD row and rs-feature), and a shared glossary (docs/GLOSSARY.md). The full pack is in the S1 backlog.

Reviewed, not installed: the third-party senior-architect skill (alirezarezvani/claude-skills, MIT). It is generic and recommends tools we ruled out, so rs-architect replaces it.

Reviewed, not installed yet: Graphify (graphifyy on PyPI). It turns the code into a knowledge graph so assistants search with fewer tokens. The codebase is too small for it to help yet, so it waits in the S1 backlog, likely after M3. It needs Python and an owner-approved install.
