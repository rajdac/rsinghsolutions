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

Project skills (rs-feature, rs-product, rs-handoff, rs-architect, rs-milestone, rs-brainstorm) are kept in both .agents/skills and .claude/skills.

## Daily flow

| Moment | Claude Code | Codex | Say this |
|---|---|---|---|
| Start of a session | rs-handoff (read side) | rs-handoff | "Read Current in docs/MVP.md and tell me the next step." |
| New idea or unclear feature | rs-brainstorm | rs-brainstorm | "Use rs-brainstorm for W03." Add "one question at a time" if you prefer. |
| Turn it into steps | Superpowers writing-plans | Superpowers writing-plans | "Write a plan for W03 with a check for each step." |
| Decide where code goes, a new service, a data model | rs-architect | rs-architect | "Use rs-architect: where should order state live?" |
| Build one feature | feature-dev, or rs-feature | rs-feature | "Use rs-feature for W01." |
| Build or polish a page | frontend-design (follows docs/DESIGN.md) | — | "Use frontend-design for the homepage hero." |
| Write tests first | Superpowers test-driven-development | same | "Agree the seams to test, then write the calculator test first." Test behaviour at public seams, not internals. |
| Something is broken | Superpowers systematic-debugging | same | "Debug why the cart total is wrong. Find the cause first." |
| Check it in a browser | playwright plugin | Playwright CLI skill | "Open localhost:3000 at 375 px and check the menu works." |
| Before saying done | Superpowers verification-before-completion | same | "Verify W01 against its check in FEATURES.md." |
| Review the other assistant's work | code-review, or rs-feature in review mode | built-in `/review`, or rs-feature | "Review this PR." or "Use rs-feature to review W01, findings only." |
| Prepare an ebook or template | rs-product | rs-product | "Use rs-product for B01." |
| Save, publish or close a milestone, or recover older files | rs-milestone | rs-milestone | "Use rs-milestone to close M0." or "Show me the files from M0." |
| End of a session | rs-handoff | rs-handoff | "Do the handoff." |
| Check plan usage | `npx ccusage@latest` (terminal) | `npx @ccusage/codex@latest` | — |

## First time using rs-milestone

This skill saves and publishes work, closes a milestone and recovers older files. It comes with the repository, so there is nothing to install.

**Set up once**

1. Get the project: `git clone https://github.com/rajdac/rsinghsolutions.git`, then `cd rsinghsolutions`. On the owner's Mac the folder is `beginer`.
2. Follow "First run" and "Sign in to GitHub" in [README.md](../README.md), and set the name and private email under "Everyday Git".
3. To push, the owner must add you as a collaborator on GitHub. Without that you can still read, and recover older files on your own computer.
4. Open the project folder itself in Claude Code or Codex. The skill is not found from another folder. If it was already open, start a new session.

**Use it**

Say what you want in plain words, or name the skill: type `/rs-milestone` in Claude Code, or `$rs-milestone` in Codex.

| You want to | Say | What happens |
|---|---|---|
| Save and publish | "Use rs-milestone to push my changes." | It runs the checks, shows what will be saved, commits, and asks before pushing |
| Practise Git yourself | "Use rs-milestone, but let me run the commands." | It gives one command at a time and says what you should see |
| Finish a milestone | "Use rs-milestone to close M1." | It lists each requirement with its result, gets a review, then asks the owner to accept |
| Look at older files | "Show me the files from M0." | It lists or opens them without changing anything |
| Bring an older file back | "Restore docs/TECH-STACK.md from M0." | It warns that the current copy will be replaced and waits for a yes |

**Good to know**

- Only the owner, Rajeev, accepts a milestone or approves a push. Reply with a clear "I accept M1", because "ok" or "done" is not enough.
- Looking up a milestone by name works once it has a tag. `git tag` lists them.
- Everything pushed is public. Read the changes before you approve.
- It cannot recover ignored files such as `planning/archive/` or `.env`.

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

Reviewed, not installed: mattpocock/skills. Its useful ideas are folded in instead of installing a second method next to Superpowers: "grill me" questioning, glossary checks and throwaway prototypes (rs-brainstorm, which combines them with Superpowers brainstorming), testing at agreed seams (TDD row and rs-feature), and a shared glossary (docs/GLOSSARY.md). The full pack is in the S1 backlog.

Reviewed, not installed: the third-party senior-architect skill (alirezarezvani/claude-skills, MIT). It is generic and recommends tools we ruled out, so rs-architect replaces it.

Reviewed, not installed yet: Graphify (graphifyy on PyPI). It turns the code into a knowledge graph so assistants search with fewer tokens. The codebase is too small for it to help yet, so it waits in the S1 backlog, likely after M3. It needs Python and an owner-approved install.
