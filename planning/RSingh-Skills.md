> Markdown copy of [RSingh-Skills.html](RSingh-Skills.html), made 17 Dec 2026. The HTML file is the original; update it first, then this copy. ☐ marks a checklist item.

# RSingh Solutions

**Owner update · 17 December 2026.** These decisions replace anything older in this guide. (1) Razorpay is deferred until after the development MVP, to a separate stage P1. M5 builds orders and protected delivery with a test payment step that cannot run in production, and M6 is a services-only release. (2) The GitHub repository rajdac/rsinghsolutions is **public** (free plan). Never commit secrets, customer data, paid ebooks, paid n8n templates or workflow exports; keep them in the ignored products/private/ and automations/private/ folders. GHCR images stay private. (3) The local n8n on the Mac is used for development and the VPS n8n for staging and live, in a separate test project. (4) Keep the beginer folder. Claude Code and Codex both work in it. Docker 29.10.2 is installed. The VPS is reachable. rsinghsolutions.com is active but serves no site yet. The live Markdown files (PROJECT\_CONTEXT.md and docs/) are the current source of truth.

[**Read the original answer on shared skills →**](#original-answer-on-skills-for-claude-code-and-codex)

Skills handbook for Codex and Claude Code

RSINGH SOLUTIONS   /   08

## Superpowers and shared skills

[Original prompt and full response](#original-answer-on-skills-for-claude-code-and-codex) · [13-skill starter pack](#10-my-recommended-minimum-starter-pack)

**What to use first**

Start with Superpowers for planning and verification. Add frontend design and browser testing for the first website week. Pull in book and n8n skills when you reach the second week. These are recommendations. No skill has been installed by this guide.

[Install and verify](#install-superpowers-in-each-assistant) · [14 Superpowers skills](#superpowers-skill-catalog) · [Design](#frontend-and-uiux-design) · [Testing](#testing-and-quality-assurance) · [Database](#backend-and-database) · [Ebooks](#digital-product-creation) · [n8n](#automation-development) · [RSingh skills](#rsingh-project-skills)

Candidate skills from planning. Check compatibility and review each source before installation. Database examples involving Supabase belong to the earlier design only.

### Install Superpowers in each assistant

The complete plugin and a handpicked set of individual skills are two alternative setups. The plugin supplies its own workflow behavior. Individual folders are useful when you want explicit, limited project instructions. Avoid installing duplicate copies of the same skills.

| Assistant | Full plugin setup | Verify |
|---|---|---|
| Codex desktop on your Mac | Open Plugins in the sidebar. Find Superpowers under Coding and follow the install prompts. | Open a fresh session in beginer. Inspect the available skills and ask for a planning-only exercise. |
| Codex CLI | Enter `/plugins`, search for Superpowers and select the official marketplace entry. | Check the plugin list and available skill names in a fresh session. |
| Claude Code | Run the command below inside Claude Code. Check the selected installation scope before accepting. | Open a new session in the same folder. Inspect the plugin list and invoke the planning workflow by its displayed name. |

    /plugin install superpowers@claude-plugins-official

[Superpowers setup instructions](https://github.com/obra/superpowers#installation) · [Codex skills](https://developers.openai.com/codex/skills/) · [Claude Code skills](https://code.claude.com/docs/en/skills)

### Project-only alternative

If you want to keep the installation limited to beginer, inspect the repositories and choose only the required skill folders. Review the installer and dependencies first. Run terminal examples only after Node and npx work. Choose project scope when prompted.

``` bash
cd ~/projects/rsinghsolutions/beginer
npx skills add obra/superpowers --list
npx skills add obra/superpowers --skill writing-plans --agent claude-code codex
npx skills add obra/superpowers --skill verification-before-completion --agent claude-code codex
```

A portable SKILL.md does not automatically transfer plugin hooks, credentials, MCP servers or helper programs. Check both discovery paths, keep a single maintained source where possible and document any client-specific setup. Do not grant a planning skill deployment privileges.

### Ten skills for the first release

| When | Select these skills | Expected result |
|---|---|---|
| Day 1 | brainstorming, writing-plans, executing-plans | One approved feature, a small implementation plan and clear acceptance tests. |
| Days 2–7 | frontend-design, web-design-guidelines, vercel-react-best-practices | A responsive homepage aligned with Deep Ocean Teal and reviewed for usability. |
| Throughout development | test-driven-development, systematic-debugging, verification-before-completion, playwright-cli | Reproducible tests, browser evidence and an honest handoff. |

### First exercise for both assistants

**Codex prompt.** Use the planning workflow to outline W04. Read only its feature criteria and the design rules. Include the 35-hour and ₹17,500 test case. Do not change code.

**Claude Code prompt.** Review that plan for invalid input, rounding, keyboard accessibility and mobile overflow. Report gaps without editing files.

Record the skill source, release or commit, installation scope, discovered name, prerequisites, test result and date. If a tool cannot discover a skill, mark it unverified until the mismatch is resolved.

### Superpowers skill catalog

[Superpowers by obra](https://github.com/obra/superpowers) · [Browse skill files](https://github.com/obra/superpowers/tree/main/skills). Select any skill below to inspect its source. The first row explains how the collection works.

Superpowers explicitly supports both Claude Code and Codex.

| Skill | Purpose | Priority | RSingh example |
|---|---|---|---|
| [using-superpowers](https://github.com/obra/superpowers/tree/main/skills/using-superpowers) | Discover applicable skills and understand the plugin workflow. | Orientation | Find the right workflow before starting a new W04 session. |
| [brainstorming](https://github.com/obra/superpowers/tree/main/skills/brainstorming) | Convert ideas into clear requirements | Essential | Agree on the calculator inputs and exclusions. |
| [writing-plans](https://github.com/obra/superpowers/tree/main/skills/writing-plans) | Break requirements into implementation tasks | Essential | List the files, edge cases and checks for W04. |
| [executing-plans](https://github.com/obra/superpowers/tree/main/skills/executing-plans) | Execute approved development plans | Essential | Carry out the W04 plan with a review after each stage. |
| [test-driven-development](https://github.com/obra/superpowers/tree/main/skills/test-driven-development) | Write tests before implementation | High | Test the ₹17,500 example and invalid percentages before implementing. |
| [systematic-debugging](https://github.com/obra/superpowers/tree/main/skills/systematic-debugging) | Identify root causes of bugs | Essential | Trace a repeated notification back to its trigger and stored event ID. |
| [verification-before-completion](https://github.com/obra/superpowers/tree/main/skills/verification-before-completion) | Verify work before marking complete | Essential | Report which checks ran and which remain blocked. |
| [requesting-code-review](https://github.com/obra/superpowers/tree/main/skills/requesting-code-review) | Review implementation quality | High | Review the payment change before merging. |
| [receiving-code-review](https://github.com/obra/superpowers/tree/main/skills/receiving-code-review) | Evaluate and address review feedback | High | Reproduce a reported defect before accepting a fix. |
| [using-git-worktrees](https://github.com/obra/superpowers/tree/main/skills/using-git-worktrees) | Isolate parallel development work | Later | Separate an independent branch when a shared checkout would conflict. |
| [finishing-a-development-branch](https://github.com/obra/superpowers/tree/main/skills/finishing-a-development-branch) | Complete and integrate development branches | Later | Review the diff, tests and merge options with the owner. |
| [writing-skills](https://github.com/obra/superpowers/tree/main/skills/writing-skills) | Create new reusable skills | High | Turn the repeatable handoff checklist into a skill. |
| [subagent-driven-development](https://github.com/obra/superpowers/tree/main/skills/subagent-driven-development) | Delegate independent development tasks | Later | Optional for larger tasks with isolated files and explicit delegation. |
| [dispatching-parallel-agents](https://github.com/obra/superpowers/tree/main/skills/dispatching-parallel-agents) | Coordinate independent tasks | Later | Optional for independent investigations with no shared edits. |

Recommendation: Start with the planning, debugging and verification skills.

### Frontend and UI/UX design

| Skill | Purpose | Download |
|---|---|---|
| [frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | Premium and distinctive website design | Anthropic |
| [web-design-guidelines](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) | UI quality and accessibility review | Vercel |
| [vercel-react-best-practices](https://github.com/vercel-labs/agent-skills/tree/main/skills/react-best-practices) | React and Next.js performance | Vercel |
| [vercel-composition-patterns](https://github.com/vercel-labs/agent-skills/tree/main/skills/composition-patterns) | Reusable React component architecture | Vercel |

These are particularly useful for our website's design consistency, responsiveness and performance.

### Testing and quality assurance

| Skill | Purpose | Download |
|---|---|---|
| [playwright-cli](https://github.com/microsoft/playwright-cli) | Browser automation and UI testing | Microsoft |
| [webapp-testing](https://github.com/anthropics/skills/tree/main/skills/webapp-testing) | Functional web application testing | Anthropic |
| [systematic-debugging](https://github.com/obra/superpowers/tree/main/skills/systematic-debugging) | Root cause analysis | Superpowers |
| [verification-before-completion](https://github.com/obra/superpowers/tree/main/skills/verification-before-completion) | Evidence-based completion checks | Superpowers |
| [test-driven-development](https://github.com/obra/superpowers/tree/main/skills/test-driven-development) | Automated test development | Superpowers |

Playwright CLI is especially useful because it provides installation options for both .claude/skills and .agents/skills. Microsoft documentation

### Backend and database

| Skill | Purpose | Download |
|---|---|---|
| [supabase-postgres-best-practices](https://github.com/supabase/agent-skills/tree/main/skills/supabase-postgres-best-practices) | Database schema, queries and performance | Supabase |
| [security-best-practices](https://github.com/openai/skills/tree/main/skills/.curated/security-best-practices) | Secure development practices | OpenAI |
| [security-threat-model](https://github.com/openai/skills/tree/main/skills/.curated/security-threat-model) | Identify application security risks | OpenAI |

The OpenAI security skills are candidates for reuse through the common skill format. Their tool-specific instructions should be reviewed before using them in Claude Code.

I would add these during backend development.

### Digital product creation

These will also be useful for the products we plan to sell.

Source: Anthropic Skills Repository

| Skill | What we can create |
|---|---|
| [xlsx](https://github.com/anthropics/skills/tree/main/skills/xlsx) | Expense trackers, CRM templates, calculators and spreadsheets |
| [docx](https://github.com/anthropics/skills/tree/main/skills/docx) | Business templates, manuals and documentation |
| [pdf](https://github.com/anthropics/skills/tree/main/skills/pdf) | Downloadable guides, reports and ebooks |
| [pptx](https://github.com/anthropics/skills/tree/main/skills/pptx) | Presentation templates and business decks |
| [canvas-design](https://github.com/anthropics/skills/tree/main/skills/canvas-design) | Product covers and downloadable visual assets |
| [brand-guidelines](https://github.com/anthropics/skills/tree/main/skills/brand-guidelines) | Reference for building our own brand skill |
| [skill-creator](https://github.com/anthropics/skills/tree/main/skills/skill-creator) | Create and improve custom skills |

These use the common skill structure, although some require additional software and dependencies. Review their individual licenses before incorporating skill code into commercial products.

### Automation development

| Skill collection | Purpose | Compatibility |
|---|---|---|
| [n8n Skills](https://github.com/czlonkowski/n8n-skills) | n8n workflow development | Requires adaptation and MCP setup for Codex |
| [MCP Builder](https://github.com/anthropics/skills/tree/main/skills/mcp-builder) | Build custom MCP integrations | Portable instructions with dependencies |
| Custom Python automation skill | Python scripts and utilities | Can be designed for both |
| Custom Apps Script skill | Google Workspace automation | Can be designed for both |
| Custom WhatsApp skill | Business messaging workflows | Can be designed for both |
| Custom voice automation skill | AI calling workflows | Can be designed for both |

### n8n specialists for the MVP

[Community n8n collection](https://github.com/czlonkowski/n8n-skills) · [n8n MCP project](https://github.com/czlonkowski/n8n-mcp)

| Specialist | Practice task |
|---|---|
| Expression Syntax | Map form fields to the test Sheet. |
| Workflow Patterns | Split lead intake, follow-up and reporting into reusable workflows. |
| Node Configuration | Review trigger settings, required fields and failure paths. |
| Validation Expert | Identify missing mappings before a clean import. |
| MCP Tools Expert | Inspect supported tools in an isolated test environment. |
| Code JavaScript | Normalize a lead and validate required inputs. |
| Code Python | Evaluate whether a data transformation warrants Python and check local runner availability. |

Start with synthetic data. Review tool permissions before connecting any server. Treat Claude-specific hooks and MCP integrations as separate setup for each client. Use sanitized JSON exports for client templates.

### Additional specialists to evaluate later

-   **Deployment.** [OpenAI Playwright](https://github.com/openai/skills/tree/main/skills/.curated/playwright) is an alternative to the Microsoft CLI workflow. [Vercel Deploy](https://github.com/openai/skills/tree/main/skills/.curated/vercel-deploy) is optional for experiments. Coolify remains the deployment target.
-   **Operations.** Evaluate Docker, Coolify, Cloudflare, GitHub, PostgreSQL and Drizzle skills at the relevant milestone. These are capability requests, not verified installed packages.
-   **Products.** Use PDF or DOCX tooling for B01 and B02, a spreadsheet skill for later trackers and an n8n reviewer for T01 and T02. Use RSingh branding when consulting brand examples.

I would avoid assuming that Claude-specific plugins, hooks or MCP configurations automatically transfer to Codex. The underlying skill instructions are often reusable, but the integration setup can differ.

### Optional shared installer

I recommend using Vercel Skills CLI.

#### GitHub — vercel-labs/skills

It supports both Claude Code and Codex and allows project-level skill installation.

You can also discover skills at skills.sh.

#### List available skills before installing

    npx skills add obra/superpowers --list

    npx skills add anthropics/skills --list

    npx skills add vercel-labs/agent-skills --list

#### Install a skill for both coding assistants

    npx skills add anthropics/skills \
      --skill frontend-design \
      --agent claude-code codex

#### Install Vercel design guidelines

    npx skills add vercel-labs/agent-skills \
      --skill web-design-guidelines \
      --agent claude-code codex

#### Install React best practices

    npx skills add vercel-labs/agent-skills \
      --skill vercel-react-best-practices \
      --agent claude-code codex

#### Install Supabase database skills

    npx skills add supabase/agent-skills \
      --skill supabase-postgres-best-practices \
      --agent claude-code codex

These examples use the shared installer. For Superpowers' full plugin behavior, use its official platform-specific installation instructions.

### Recommended shared skill architecture

Ideally, we maintain one canonical copy of each portable skill.

    rsinghsolutions/
    │
    ├── AGENTS.md
    ├── CLAUDE.md
    │
    ├── docs/
    │   ├── FEATURES.md
    │   ├── DESIGN.md
    │   ├── ARCHITECTURE.md
    │   └── MVP.md
    │
    ├── .agents/
    │   └── skills/
    │       ├── brainstorming/
    │       ├── writing-plans/
    │       ├── executing-plans/
    │       ├── frontend-design/
    │       ├── web-design-guidelines/
    │       ├── vercel-react-best-practices/
    │       ├── systematic-debugging/
    │       ├── verification-before-completion/
    │       └── playwright-cli/
    │
    └── .claude/
        └── skills/
            └── Shared skill links

The installer can manage supported skill links, avoiding unnecessary duplication.

Each skill can have its own internal structure.

    frontend-design/
    │
    ├── SKILL.md
    ├── references/
    ├── scripts/
    └── assets/

This supports progressive disclosure, where the assistant discovers the skill through its name and description and loads detailed instructions when relevant.

Codex Skills Documentation · Claude Code Skills Documentation

### RSingh project skills

These names describe proposed custom instructions. They will become commands only when implemented, installed and verified. In Codex use the displayed dollar-prefixed name and in Claude Code use the displayed slash command. A plugin may add a namespace.

| Proposed skill | Input and result | Timing |
|---|---|---|
| rs-feature | Feature ID → scoped implementation, tests and updated status | First three |
| rs-product | Product ID → specification, clean package, guide and buyer test | First three |
| rs-handoff | Verified results → concise current state and next action | First three |
| rs-start | Latest handoff → identify files and next task | Later |
| rs-spec | Idea → acceptance criteria and exclusions | Later |
| rs-plan | Approved specification → tasks, ownership and test plan | Later |
| rs-design | Page → visual review against DESIGN.md | Later |
| rs-product-review | Release archive → compatibility, license and credential checks | Later |
| rs-review | Diff → defects, evidence and missing tests | Later |
| rs-docs | Confirmed decision → minimal updates to relevant files | Later |
| rs-release | Release candidate → launch checklist and blockers | Later |
| rs-deploy | Approved release → staged procedure and rollback record | Later |

### Example SKILL.md for rs-feature

``` markdown
---
name: rs-feature
description: Implement an approved RSingh feature by ID and verify its acceptance criteria.
---

1. Find the feature ID in docs/FEATURES.md and check docs/MVP.md.
2. Load only relevant design or architecture sections.
3. Inspect current changes and confirm file ownership.
4. Implement the agreed scope and test acceptance criteria.
5. Record evidence, unverified checks and the next action.
6. Leave production promotion to the owner.
```

Use this example only after the corresponding project documents exist. Keep long examples and release checklists in the skill’s references directory.

### Phase 0.7 — Create custom RSingh Solutions skills

We will initially develop three custom skills.

#### Skill 1 — rs-feature

Responsible for systematic feature development.

    Receive feature ID
            ↓
    Read relevant specification
            ↓
    Check MVP scope
            ↓
    Read relevant design and architecture
            ↓
    Inspect existing implementation
            ↓
    Plan changes
            ↓
    Implement
            ↓
    Test acceptance criteria
            ↓
    Update progress

Usage:

    $rs-feature W01

#### Skill 2 — rs-product

Responsible for developing digital products.

    Receive product idea
            ↓
    Define target customer
            ↓
    Create PRODUCT.md
            ↓
    Define acceptance criteria
            ↓
    Build product
            ↓
    Test with sample data
            ↓
    Create customer instructions
            ↓
    Prepare downloadable package
            ↓
    Verify release

Usage:

    $rs-product B01

#### Skill 3 — rs-handoff

Responsible for maintaining continuity between sessions.

It will:

-   Identify completed and incomplete work.
-   Record verification results.
-   Update the current MVP status.
-   Record unresolved blockers.
-   Update documentation when decisions change.
-   Identify the next task.
-   Summarize outstanding Git changes.
-   Prepare the next session's starting point.

Usage:

    $rs-handoff

#### Custom skill structure

    .agents/skills/
    │
    ├── rs-feature/
    │   └── SKILL.md
    │
    ├── rs-product/
    │   ├── SKILL.md
    │   └── references/
    │       └── product-template.md
    │
    └── rs-handoff/
        └── SKILL.md

Deliverable: Three project-specific skills usable by both assistants after their installation and discovery are verified.

Review portable SKILL.md instructions before enabling them in .agents/skills and .claude/skills. Evaluate brainstorming, writing-plans, executing-plans, systematic-debugging, test-driven-development, verification-before-completion, frontend-design, web-design-guidelines, vercel-react-best-practices and playwright-cli as needed. Check discovery in both assistants. No installation is implied.

### Shared skill sources and invocation

| Resource | Intended use |
|---|---|
| [Superpowers](https://github.com/obra/superpowers) | Brainstorming, implementation plans, tests, review and debugging |
| [Anthropic skills](https://github.com/anthropics/skills) | Frontend design, documents, spreadsheets, PDFs and presentations |
| [Vercel agent skills](https://github.com/vercel-labs/agent-skills) | React performance, composition and UI review |
| [Microsoft Playwright CLI](https://github.com/microsoft/playwright-cli) | Browser testing in a clean session |
| [OpenAI curated skills](https://github.com/openai/skills/tree/main/skills/.curated) | Codex-specific security, review and browser tools |
| [n8n skills](https://github.com/czlonkowski/n8n-skills) | Evaluate MCP dependencies and tool-specific hooks before use |
| [Skills CLI](https://github.com/vercel-labs/skills) | Inspect available skills and select compatible project-level installs |

The PostgreSQL guidance from Supabase is optional reading. The architecture uses self-hosted PostgreSQL without a Supabase service dependency. Treat the installation examples above as proposals. Verify the installed skill names and permissions before use.

| Proposed action | Codex | Claude Code |
|---|---|---|
| Resume | `$rs-start` | `/rs-start` |
| Implement | `$rs-feature W04` | `/rs-feature W04` |
| Package | `$rs-product B01` | `/rs-product B01` |
| Review | `$rs-review W04` | `/rs-review W04` |
| Handoff | `$rs-handoff` | `/rs-handoff` |

Start with feature, product and handoff. Add rs-spec, rs-plan, rs-design, rs-product-review, rs-docs, rs-release and rs-deploy only for repeated tasks. Keep production approval outside automatic skill execution.

ARCHIVED RESPONSE

### Original answer on skills for Claude Code and Codex

> list down the skills wich will work in both clause and codex

This reproduces the earlier answer. Its P01 example, setup notes and skill counts reflect that point in the discussion. See the [updated skills chapter](#superpowers-and-shared-skills) for the later recommendations.

[1. Planning and development methodology](#1-planning-and-development-methodology)[2. Frontend and UI/UX design](#2-frontend-and-uiux-design)[3. Testing and quality assurance](#3-testing-and-quality-assurance)[4. Backend and database](#4-backend-and-database)[5. Digital product creation](#5-digital-product-creation)[6. Automation development](#6-automation-development)[7. The best common skill installer](#7-the-best-common-skill-installer)[8. Recommended shared skill architecture](#8-recommended-shared-skill-architecture)[9. Custom skills we should develop ourselves](#9-custom-skills-we-should-develop-ourselves)[10. My recommended minimum starter pack](#10-my-recommended-minimum-starter-pack)

Both **Claude Code and OpenAI Codex support the Agent Skills format (`SKILL.md`)**, which means we can use a common collection of skills across both development environments.

For RSingh Solutions, I would organize the skills by development responsibility.

#### 1. Planning and development methodology

**Source:** [Superpowers — GitHub](https://github.com/obra/superpowers)

Superpowers explicitly supports both Claude Code and Codex.

| Skill | Purpose | Priority |
|---|---|---|
| `brainstorming` | Convert ideas into clear requirements | Essential |
| `writing-plans` | Break requirements into implementation tasks | Essential |
| `executing-plans` | Execute approved development plans | Essential |
| `test-driven-development` | Write tests before implementation | High |
| `systematic-debugging` | Identify root causes of bugs | Essential |
| `verification-before-completion` | Verify work before marking complete | Essential |
| `requesting-code-review` | Review implementation quality | High |
| `receiving-code-review` | Evaluate and address review feedback | High |
| `using-git-worktrees` | Isolate parallel development work | Later |
| `finishing-a-development-branch` | Complete and integrate development branches | Later |
| `writing-skills` | Create new reusable skills | High |
| `subagent-driven-development` | Delegate independent development tasks | Later |
| `dispatching-parallel-agents` | Coordinate independent tasks | Later |

**Recommendation:** Start with the planning, debugging and verification skills.

#### 2. Frontend and UI/UX design

| Skill | Purpose | Download |
|---|---|---|
| `frontend-design` | Premium and distinctive website design | [Anthropic](https://github.com/anthropics/skills/tree/main/skills/frontend-design) |
| `web-design-guidelines` | UI quality and accessibility review | [Vercel](https://github.com/vercel-labs/agent-skills/tree/main/skills/web-design-guidelines) |
| `vercel-react-best-practices` | React and Next.js performance | [Vercel](https://github.com/vercel-labs/agent-skills/tree/main/skills/react-best-practices) |
| `vercel-composition-patterns` | Reusable React component architecture | [Vercel](https://github.com/vercel-labs/agent-skills/tree/main/skills/composition-patterns) |

These are particularly useful for our website's design consistency, responsiveness and performance.

#### 3. Testing and quality assurance

| Skill | Purpose | Download |
|---|---|---|
| `playwright-cli` | Browser automation and UI testing | [Microsoft](https://github.com/microsoft/playwright-cli) |
| `webapp-testing` | Functional web application testing | [Anthropic](https://github.com/anthropics/skills/tree/main/skills/webapp-testing) |
| `systematic-debugging` | Root cause analysis | [Superpowers](https://github.com/obra/superpowers) |
| `verification-before-completion` | Evidence-based completion checks | [Superpowers](https://github.com/obra/superpowers) |
| `test-driven-development` | Automated test development | [Superpowers](https://github.com/obra/superpowers) |

Playwright CLI is especially useful because it provides installation options for both `.claude/skills` and `.agents/skills`. [Microsoft documentation](https://github.com/microsoft/playwright-cli)

#### 4. Backend and database

| Skill | Purpose | Download |
|---|---|---|
| `supabase-postgres-best-practices` | Database schema, queries and performance | [Supabase](https://github.com/supabase/agent-skills) |
| `security-best-practices` | Secure development practices | [OpenAI](https://github.com/openai/skills/tree/main/skills/.curated/security-best-practices) |
| `security-threat-model` | Identify application security risks | [OpenAI](https://github.com/openai/skills/tree/main/skills/.curated/security-threat-model) |

The OpenAI security skills are candidates for reuse through the common skill format. Their tool-specific instructions should be reviewed before using them in Claude Code.

I would add these during backend development.

------------------------------------------------------------------------

#### 5. Digital product creation

These will also be useful for the products we plan to sell.

**Source:** [Anthropic Skills Repository](https://github.com/anthropics/skills)

| Skill | What we can create |
|---|---|
| [xlsx](https://github.com/anthropics/skills/tree/main/skills/xlsx) | Expense trackers, CRM templates, calculators and spreadsheets |
| [docx](https://github.com/anthropics/skills/tree/main/skills/docx) | Business templates, manuals and documentation |
| [pdf](https://github.com/anthropics/skills/tree/main/skills/pdf) | Downloadable guides, reports and ebooks |
| [pptx](https://github.com/anthropics/skills/tree/main/skills/pptx) | Presentation templates and business decks |
| [canvas-design](https://github.com/anthropics/skills/tree/main/skills/canvas-design) | Product covers and downloadable visual assets |
| [brand-guidelines](https://github.com/anthropics/skills/tree/main/skills/brand-guidelines) | Reference for building our own brand skill |
| [skill-creator](https://github.com/anthropics/skills/tree/main/skills/skill-creator) | Create and improve custom skills |

These use the common skill structure, although some require additional software and dependencies. Review their individual licenses before incorporating skill code into commercial products.

#### 6. Automation development

| Skill collection | Purpose | Compatibility |
|---|---|---|
| [n8n Skills](https://github.com/czlonkowski/n8n-skills) | n8n workflow development | Requires adaptation and MCP setup for Codex |
| [MCP Builder](https://github.com/anthropics/skills/tree/main/skills/mcp-builder) | Build custom MCP integrations | Portable instructions with dependencies |
| Custom Python automation skill | Python scripts and utilities | Can be designed for both |
| Custom Apps Script skill | Google Workspace automation | Can be designed for both |
| Custom WhatsApp skill | Business messaging workflows | Can be designed for both |
| Custom voice automation skill | Call automation | Can be designed for both |

I would avoid assuming that Claude-specific plugins, hooks or MCP configurations automatically transfer to Codex. The underlying skill instructions are often reusable, but the integration setup can differ.

------------------------------------------------------------------------

#### 7. The best common skill installer

I recommend using **Vercel Skills CLI**.

##### GitHub — vercel-labs/skills

It supports both Claude Code and Codex and allows project-level skill installation.

You can also discover skills at [skills.sh](https://skills.sh/).

##### List available skills before installing

``` bash
npx skills add obra/superpowers --list
```

``` bash
npx skills add anthropics/skills --list
```

``` bash
npx skills add vercel-labs/agent-skills --list
```

##### Install a skill for both coding assistants

``` bash
npx skills add anthropics/skills \
  --skill frontend-design \
  --agent claude-code codex
```

##### Install Vercel design guidelines

``` bash
npx skills add vercel-labs/agent-skills \
  --skill web-design-guidelines \
  --agent claude-code codex
```

##### Install React best practices

``` bash
npx skills add vercel-labs/agent-skills \
  --skill vercel-react-best-practices \
  --agent claude-code codex
```

##### Install Supabase database skills

``` bash
npx skills add supabase/agent-skills \
  --skill supabase-postgres-best-practices \
  --agent claude-code codex
```

These examples use the shared installer. For Superpowers' full plugin behavior, use its official platform-specific installation instructions.

One local prerequisite is that your system Node.js installation currently has a missing `simdjson` dependency, which I encountered earlier. That will need to be resolved before running the system `npx` commands.

------------------------------------------------------------------------

#### 8. Recommended shared skill architecture

Ideally, we maintain one canonical copy of each portable skill.

``` text
rsinghsolutions/
│
├── AGENTS.md
├── CLAUDE.md
├── docs/
│   ├── FEATURES.md
│   ├── DESIGN.md
│   ├── ARCHITECTURE.md
│   └── MVP.md
│
├── .agents/
│   └── skills/
│       ├── brainstorming/
│       ├── writing-plans/
│       ├── executing-plans/
│       ├── frontend-design/
│       ├── web-design-guidelines/
│       ├── vercel-react-best-practices/
│       ├── systematic-debugging/
│       ├── verification-before-completion/
│       └── playwright-cli/
│
└── .claude/
    └── skills/
        └── Shared skill links
```

The installer can manage supported skill links, avoiding unnecessary duplication.

Each skill can have its own internal structure.

``` text
frontend-design/
│
├── SKILL.md
├── references/
├── scripts/
└── assets/
```

This supports progressive disclosure, where the assistant discovers the skill through its name and description and loads detailed instructions when relevant.

[Codex Skills Documentation](https://developers.openai.com/codex/skills/) · [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills)

------------------------------------------------------------------------

#### 9. Custom skills we should develop ourselves

These would be specifically designed around RSingh Solutions and work with both tools.

| Skill | Responsibility |
|---|---|
| `rs-start` | Resume development from the current project state |
| `rs-spec` | Convert an idea into a feature specification |
| `rs-plan` | Create an implementation plan |
| `rs-feature` | Implement a feature by ID |
| `rs-design` | Apply RSingh Solutions branding |
| `rs-product` | Develop a digital product |
| `rs-product-review` | Validate a product before selling |
| `rs-review` | Review completed development |
| `rs-docs` | Maintain project documentation |
| `rs-handoff` | Save progress for the next coding session |
| `rs-release` | Verify launch readiness |

For example, you could use the following commands.

| Task | Codex | Claude Code |
|---|---|---|
| Resume project | `$rs-start` | `/rs-start` |
| Build homepage | `$rs-feature W01` | `/rs-feature W01` |
| Build expense tracker | `$rs-product P01` | `/rs-product P01` |
| Review implementation | `$rs-review` | `/rs-review` |
| End session | `$rs-handoff` | `/rs-handoff` |

These are proposed custom commands that would become available after creating and installing the corresponding skills.

------------------------------------------------------------------------

#### 10. My recommended minimum starter pack

I would begin with **10 downloadable skills and three custom skills**.

| \# | Skill | Source |
|---|---|---|
| 1 | `brainstorming` | Superpowers |
| 2 | `writing-plans` | Superpowers |
| 3 | `executing-plans` | Superpowers |
| 4 | `frontend-design` | Anthropic |
| 5 | `web-design-guidelines` | Vercel |
| 6 | `vercel-react-best-practices` | Vercel |
| 7 | `playwright-cli` | Microsoft |
| 8 | `systematic-debugging` | Superpowers |
| 9 | `verification-before-completion` | Superpowers |
| 10 | `test-driven-development` | Superpowers |
| 11 | `rs-feature` | Custom |
| 12 | `rs-product` | Custom |
| 13 | `rs-handoff` | Custom |

Add database, security, deployment, document and automation specialists as those development phases begin.

**My recommendation is to keep the initial installation small.** Even though skills load their detailed instructions on demand, their discovery metadata can still contribute to context usage.

Our ideal starting setup would therefore be:

-   **2** lightweight AI instruction files.
-   **4** shared project documentation files.
-   **10** downloadable development skills.
-   **3** custom business-specific skills.
-   **1** shared Git repository.

No skills have been installed yet.

### Owner-requested tools · 17 December 2026

Added at the owner's request. Nothing is installed yet. Review each source and install one at a time, then record the version in docs/MVP.md. Commands were checked against the official pages on 17 December 2026.

| Tool | What it does | Install or run | Notes for this project |
|---|---|---|---|
| [Headroom](https://github.com/headroomlabs-ai/headroom) | Local context-compression proxy. Shrinks tool output, logs and files before they reach the model, so a $20 plan lasts longer. | `uv tool install --python 3.13 "headroom-ai[all]"` then `headroom wrap claude` or `headroom wrap codex`. Undo with `headroom unwrap claude`. | Needs Python 3.11+ (uv is already on the Mac). It routes traffic through a local proxy on port 8787. Telemetry is on by default: set `HEADROOM_TELEMETRY=off`. Intel Macs have no prebuilt ONNX Runtime, so check its Intel guide. Confirm it works with subscription sign-in before relying on it. Try it last, after the basic setup works. |
| [Playwright CLI and skill](https://playwright.dev/agent-cli/skills) | Lets the assistant drive a real browser to check pages, forms and layouts. Already planned for M1 testing. | `npm install -g @playwright/cli@latest`, then in beginer `playwright-cli install --skills` (Claude Code, .claude/skills) and `playwright-cli install --skills=agents` (.agents/skills for Codex). | Needs Node 20+. For automated tests, add `@playwright/test` to apps/web in M1. If Playwright 1.59+ is a project dependency, `npx playwright cli` works without the global install. |
| [ccusage](https://github.com/ryoppippi/ccusage) | Reads the local session logs and reports token use and estimated cost by day, month and session. | Claude Code: `npx ccusage@latest`. Codex: `npx @ccusage/codex@latest`. | Runs on demand, no install needed. Use it at the end of a session to see how much of each plan the work used. It only reads local files. |
| “antai” skill | Not yet identified. | Pending owner confirmation. | Possible meanings: Anthropic's official skills (github.com/anthropics/skills), Antigravity Awesome Skills, or the Ant Design skill. Add it here once the owner confirms. |

### AI development team plugins · 17 December 2026

The owner's chosen plugins for the Claude Code and Codex team. All five are listed in Anthropic's official Claude Code marketplace, `claude-plugins-official`, which Claude Code adds automatically. Nothing is installed yet. Each plugin adds some tokens to every turn, which matters on a $20 plan. After installing, check with `claude plugin details <name>` and turn off anything you don't use. Install at project scope (`--scope project`) so the setting lives in this folder's `.claude/settings.json`. That file holds no secrets, so it is safe in the public repo.

| Plugin | Role in the team | Claude Code | Codex | When |
|---|---|---|---|---|
| [Superpowers](https://github.com/obra/superpowers) | Working method: brainstorm, write a plan, test first, debug systematically, verify before calling work done. | `/plugin install superpowers@claude-plugins-official` (or the author's marketplace: `/plugin marketplace add obra/superpowers-marketplace`, then `/plugin install superpowers@superpowers-marketplace`) | `git clone https://github.com/obra/superpowers.git ~/.codex/superpowers`, then `mkdir -p ~/.agents/skills && ln -s ~/.codex/superpowers/skills ~/.agents/skills/superpowers`. Restart Codex. | M0 |
| feature-dev | Guided feature workflow with agents that explore the code, design the architecture and review quality. | `/plugin install feature-dev@claude-plugins-official` | Claude Code only. In Codex, use the Superpowers planning skills instead. | M1 |
| frontend-design | Builds polished, non-generic interfaces. Pair it with docs/DESIGN.md so it keeps the RS brand. | `/plugin install frontend-design@claude-plugins-official` | Claude Code only as a plugin. The same skill is published in github.com/anthropics/skills and can be copied into .agents/skills after review. | M1 |
| Playwright | Microsoft's browser MCP server: open pages, click, fill forms, take screenshots, run end-to-end checks. | `/plugin install playwright@claude-plugins-official` | Use the Playwright CLI skill (`playwright-cli install --skills=agents`, see above), or add the Playwright MCP server in Codex's MCP settings. | M1 |
| code-review | Reviews a pull request with several specialised agents and filters out low-confidence findings. | `/plugin install code-review@claude-plugins-official` | Claude Code only. Codex has its own built-in `/review`. Use one assistant to build and the other to review. | M1, every PR |

From a normal shell the same installs are `claude plugin install <name>@claude-plugins-official --scope project`. Read each plugin's details pane before installing, because plugins can run hooks and MCP servers. Sources: [Claude Code plugin docs](https://code.claude.com/docs/en/discover-plugins), [claude-plugins-official](https://github.com/anthropics/claude-plugins-official), [obra/superpowers](https://github.com/obra/superpowers).

### Extra skills from the owner's list · 17 December 2026

Added where they fill a gap. Anthropic `document-skills` (pdf, docx, xlsx, pptx) for the M3 ebook PDFs, and `example-skills` for skill-creator: `/plugin marketplace add anthropics/skills`, then `/plugin install document-skills@anthropic-agent-skills`. Vercel `vercel-react-best-practices` and `web-design-guidelines` for M1. Claude Code's built-in `/security-review` before merging server code. Not added because already covered: PRD skills, TDD, workflow packs, UI/UX Pro Max, AccessLint and codebase mapping. Details in docs/SKILLS-GUIDE.md.
