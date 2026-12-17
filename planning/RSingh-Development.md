> Markdown copy of [RSingh-Development.html](RSingh-Development.html), made 17 Dec 2026. The HTML file is the original; update it first, then this copy. ☐ marks a checklist item.

17 DEC 2026 · DEVELOPMENT HANDBOOK

# From Mac to production

**Owner update · 17 December 2026.** These decisions replace anything older in this guide. (1) Razorpay is deferred until after the development MVP, to a separate stage P1. M5 builds orders and protected delivery with a test payment step that cannot run in production, and M6 is a services-only release. (2) The GitHub repository rajdac/rsinghsolutions is **public** (free plan). Never commit secrets, customer data, paid ebooks, paid n8n templates or workflow exports; keep them in the ignored products/private/ and automations/private/ folders. GHCR images stay private. (3) The local n8n on the Mac is used for development and the VPS n8n for staging and live, in a separate test project. (4) Keep the beginer folder. Claude Code and Codex both work in it. Docker 29.10.2 is installed. The VPS is reachable. rsinghsolutions.com is active but serves no site yet. The live Markdown files (PROJECT\_CONTEXT.md and docs/) are the current source of truth.

RSingh Solutions · Local setup, shared assistant context, GitHub and Coolify. [Start the checklist](#development-environment-and-delivery).

DEVELOPMENT / D01

## Contents

- [Development environment and delivery](#development-environment-and-delivery)
- [Mac software and VS Code](#mac-software-and-vs-code)
- [First local website and libraries](#first-local-website-and-libraries)
- [Local configuration reference](#local-configuration-reference)
- [Mac storage & commands](#mac-storage--commands)
- [Two subscriptions and one project memory](#two-subscriptions-and-one-project-memory)
- [Shared tasks and handoffs](#shared-tasks-and-handoffs)
- [Superpowers and shared skills](#superpowers-and-shared-skills)
- [Local Git and public GitHub](#local-git-and-public-github)
- [Branch ownership and release types](#branch-ownership-and-release-types)
- [VPS architecture and capacity](#vps-architecture-and-capacity)
- [Jobs & automation](#jobs--automation)
- [GitHub to staging to production](#github-to-staging-to-production)
- [Deployment checks and recovery](#deployment-checks-and-recovery)
- [Release checks](#release-checks)
- [VPS migration and restore](#vps-migration-and-restore)

## Development environment and delivery

**Start here on your Mac.** Keep one project folder and let both assistants read the same files. Get a local page running first. Push a reviewed commit to GitHub, test a private staging deployment, then promote the identical image to the public domain.

    Mac · beginer/  →  local Git commit  →  GitHub public repository
                                                  ↓
                                  GitHub Actions tests and builds
                                                  ↓
                                   GHCR private Docker image
                                                  ↓
                           Coolify · staging.rsinghsolutions.com
                                                  ↓
                             owner approval · same image digest
                                                  ↓
                                Coolify · rsinghsolutions.com

**What is ready.** The downloadable kit contains templates, two matching sets of three project skills, VS Code recommendations, a local Compose file and inactive preview build examples. Nothing was installed, published or connected by preparing these files.

**What still needs work.** Docker Desktop must be started and checked. Confirm a normal terminal can find pnpm, initialize Git, set up the GitHub repository and verify access to Coolify and Cloudflare. All commands below are instructions for you to review. A checked box records your assessment only.

### Initial checklist

Local checklist · keep shared evidence in docs/MVP.md

1.  [ ] [01 · Mac and editor](#mac-software-and-vs-code)

    Verify the development folder, Node, npm, pnpm, Git and the Docker engine in a normal terminal.

2.  [ ] [02 · Shared context](#shared-tasks-and-handoffs)

    Open the same folder in both assistants. Confirm both independently report DEV-001 and W01.

3.  [ ] [03 · Skills](#superpowers-and-shared-skills)

    Verify the project skills in fresh sessions and run one read-only review.

4.  [ ] [04 · Local preview](#first-local-website-and-libraries)

    Run Next.js and inspect the homepage on desktop and mobile.

5.  [ ] [05 · Local services](#step-5--local-services)

    Test PostgreSQL, Redis and Mailpit with fictional data.

6.  [ ] [06 · Git baseline](#local-git-and-public-github)

    Inspect staged files for secrets and confirm the initial commit.

7.  [ ] [07 · GitHub](#step-7--connect-the-correct-remote)

    Check the private origin, permissions and the first pushed commit.

8.  [ ] [08 · Private build](#github-to-staging-to-production)

    Review the successful CI run and record the GHCR digest.

9.  [ ] [09 · VPS readiness](#vps-architecture-and-capacity)

    Record server capacity, private access, backups and recovery owner.

10. [ ] [10 · Staging](#step-10--verify-stagingrsinghsolutionscom)

    Confirm protected HTTPS staging, synthetic journeys and the exact digest.

11. [ ] [11 · Rollback](#deployment-checks-and-recovery)

    Rehearse restoring a previous build and verify its data compatibility.

12. [ ] [12 · Launch decision](#release-checks)

    Complete the applicable release checks and record owner approval.

13. [ ] [13 · Production](#step-11--promote-to-rsinghsolutionscom)

    Verify the live hostname, release version, health, callbacks and worker queues.

DEVELOPMENT / D02

## Mac software and VS Code

### Updated audit · 17 December 2026

| Item | Observed state | What to do |
|---|---|---|
| Mac | macOS 15.7.2, Intel, 16 GB RAM, 16 logical CPUs, Zsh. Latest free space 42 GiB. | Start with the current space. See [storage snapshot](#mac-storage--commands) for the earlier partial scan. |
| Node and npm | /usr/local/bin/node now reports 26.15.0. npm reports 11.21.3. | The previous simdjson error no longer reproduces. Keep the working Node 26 line for the preview. No repair or downgrade is planned. |
| pnpm | The visible binary comes from the Codex runtime. | Check an independent Terminal. Use the same pinned pnpm version for both assistants, CI and Docker. |
| Git | 2.56.1. No local repository detected. GitHub CLI missing. | Review identity, initialize once and use the GitHub CLI or a verified existing remote. |
| Docker Desktop | Docker 29.10.2 and Compose 5.5.0 installed (owner, 17 Dec). The desktop-linux socket was unavailable at the earlier audit. | Start the app, wait for readiness, then verify client and server. |
| Python | Python 3.10.18 and uv 0.11.24 available. | Keep the existing interpreter for suitable tasks. Use uv-managed virtual environments for future Python work. |
| Editors and network | VS Code, Chrome, Codex, Claude Code, Cursor, Homebrew and private network found. | Use VS Code as the shared viewer. Verify private connectivity separately. Cursor is optional. |

### Step 1 · Verify in macOS Terminal

``` bash
cd ~/projects/rsinghsolutions/beginer
pwd
command -v node npm pnpm git docker code claude codex
node -v
npm -v
git --version
python3 --version
uv --version
docker compose version
open -a Docker
```

Once Docker Desktop reports it is ready, run `docker version` and `docker info`. Both client and server must respond. If a binary is missing only in VS Code, restart the terminal and compare `command -v` in each shell. Install [Docker Desktop](https://docs.docker.com/desktop/setup/install/mac-install/) only if absent.

### Step 2 · Fill only the gaps

If pnpm is missing from a regular shell, use a user-owned npm prefix for the example below. Skip it if pnpm 10 already works. Keep the PATH line once in your Zsh startup configuration if you use this prefix. Use [nvm](https://github.com/nvm-sh/nvm) only if you need to isolate Node versions. The example assumes Node 26. See [pnpm installation](https://pnpm.io/installation).

``` bash
npm install --global --prefix "$HOME/.local" pnpm@10
export PATH="$HOME/.local/bin:$PATH"
pnpm --version
# Optional helper used by the GitHub steps
brew install gh
gh --version
```

### Step 3 · Configure the editor

Open the project root with `code .`. Use the Extensions view, search by the exact ID and confirm the publisher. The kit contains a recommendations file. It does not install extensions.

| Extension or tool | Exact identifier | Use |
|---|---|---|
| [Claude Code by Anthropic](https://marketplace.visualstudio.com/items?itemName=anthropic.claude-code) | anthropic.claude-code | Official extension files found. Verify that it is enabled and signed into your Claude account. Two other Claude-branded extensions were also present. Review or disable unused ones to avoid confusion. |
| [Codex by OpenAI](https://marketplace.visualstudio.com/items?itemName=openai.chatgpt) | openai.chatgpt | Optional if you prefer Codex desktop. No matching extension folder was found in the default VS Code profile. |
| ESLint and Prettier | dbaeumer.vscode-eslint · esbenp.prettier-vscode | Lint and format. Choose one default formatter. |
| Tailwind CSS IntelliSense | bradlc.vscode-tailwindcss | Class completion and theme hints. |
| Playwright Test | ms-playwright.playwright | Inspect failed browser tests and traces. |
| Python and Pylance | ms-python.python · ms-python.vscode-pylance | Files found. Select the project virtual environment when using Python. |
| YAML and GitHub Actions | redhat.vscode-yaml · github.vscode-github-actions | Check Compose and workflow syntax. |

The VS Code terminal and Codex desktop may have different PATH settings. Compare `node -v`, `pnpm -v` and `git status` in both after setup. Never paste production keys into an assistant.

DEVELOPMENT / D03

## First local website and libraries

### Step 4 · Prepare a clean workspace

Unzip the starter kit outside beginer. Inspect hidden files. Copy the **contents** of the starter folder to beginer, including .agents, .claude, .vscode and the ignore files. Keep just one set of active docs. Compare existing files before replacing them. Keep the HTML guides and ZIP downloads outside the Git project. Never copy the entire planning archive into an assistant prompt.

The following is a one-time example for an empty application workspace. Stop if package.json, pnpm-workspace.yaml, .nvmrc or apps/web already exists. It generates a workspace with examples for the current machine. Review package sources and versions before running.

``` bash
cd ~/projects/rsinghsolutions/beginer
printf '26\n' > .nvmrc
printf 'packages:\n  - "apps/*"\n  - "packages/*"\n' > pnpm-workspace.yaml
node -e 'const p={name:"rsingh",private:true,packageManager:"pnpm@"+process.argv[1],scripts:{dev:"pnpm -C apps/web dev",build:"pnpm -C apps/web build"}}; require("fs").writeFileSync("package.json",JSON.stringify(p,null,2)+"\n",{flag:"wx"})' "$(pnpm -v)"
mkdir -p apps
pnpm dlx create-next-app@latest apps/web --ts --eslint --tailwind --app --src-dir --use-pnpm --disable-git --skip-install --yes
pnpm install
pnpm dev
```

Open [localhost:3000](http://localhost:3000). Edit a heading in apps/web/src/app/page.tsx and verify hot reload. Stop the server with Control-C. Run `pnpm -C apps/web exec eslint .`, `pnpm -C apps/web exec tsc --noEmit` and `pnpm build`. Verify a single root lockfile. The other root scripts in the reference chapter must be implemented before use. [Next.js installation guide](https://nextjs.org/docs/app/getting-started/installation)

### Library inventory by milestone

| Stage | Software or packages | Responsibility |
|---|---|---|
| Preview | next, react, react-dom, typescript, @types/node, @types/react, @types/react-dom, tailwindcss, @tailwindcss/postcss, eslint, eslint-config-next | Scaffolded framework, types, styling and source checks. Confirm versions in package.json. |
| UI | shadcn CLI and chosen components, lucide-react, motion, clsx, tailwind-merge, class-variance-authority | Add only components used. Let the component installer identify its dependencies. |
| Input and testing | zod, optional react-hook-form and @hookform/resolvers, prettier, vitest, jsdom, @testing-library/react, @testing-library/jest-dom, @playwright/test, @axe-core/playwright | Validate server inputs and test UI, browser journeys and accessibility. |
| Data and background jobs | PostgreSQL, pg, @types/pg, drizzle-orm, drizzle-kit, redis, pg-boss | Separate data, cache and retryable work. The redis npm client still needs a running Redis server. |
| Commerce and email | razorpay (stage P1 only), nodemailer with Mailpit, resend if selected, @aws-sdk/client-s3 and @aws-sdk/s3-request-presigner for R2 | Server-only payment, email and private storage adapters. Use test settings first. |
| Automation | n8n, Google Sheets credentials, HTTP webhooks, optional Cal.com link | Use isolated workflows with test destinations. No AI service required for the launch path. |
| Later | better-auth, optional Payload CMS, pgvector, Ollama, Jev API, Python with uv and optional FastAPI, FFmpeg, speech and OCR tools | Reassess before installing each module. No Supabase dependency. |

For the first automated check, install only after scaffolding. Keep UI dependencies inside apps/web. Run the browser install once and commit the lockfile.

``` bash
pnpm -C apps/web add zod lucide-react
pnpm -C apps/web add -D vitest @playwright/test @axe-core/playwright
pnpm -C apps/web exec playwright install chromium
```

### Step 5 · Local services

Use the supplied compose.local.yaml. Start from the root with Docker running and no existing .env. The password below is generated locally. If .env exists, inspect variable names privately and set POSTGRES\_PASSWORD without overwriting other settings.

``` bash
test -e .env || (umask 077; printf 'POSTGRES_PASSWORD=%s\n' "$(openssl rand -hex 24)" > .env)
docker compose -f compose.local.yaml config -q
docker compose -f compose.local.yaml up -d
docker compose -f compose.local.yaml ps
docker compose -f compose.local.yaml exec postgres pg_isready -U rsdev -d rsingh_dev
docker compose -f compose.local.yaml exec redis redis-cli ping
```

Expect PostgreSQL to accept connections, Redis to return PONG and [Mailpit](http://localhost:8025) to show only test mail. In apps/web/.env.local set DATABASE\_URL to the loopback PostgreSQL URI for rsdev and rsingh\_dev with the same generated password. Use redis://127.0.0.1:6379 and SMTP 127.0.0.1 port 1025. Never expose credentials as NEXT\_PUBLIC variables. Confirm both files are ignored before staging anything.

Stop with `docker compose -f compose.local.yaml stop`. The supplied file omits n8n and Ollama. Add an optional isolated n8n profile when needed, or use a separately credentialed test workflow. Never connect the local store to live payments or the production database.

### Optional Python exercise

``` bash
mkdir -p automations/python/invoice-processor
cd automations/python/invoice-processor
uv init --bare
uv venv
uv run python --version
```

Use this only in a new project. Add packages with uv add as needed, commit pyproject.toml and uv.lock, and exclude .venv. Python is optional for the first Next.js page.

DEVELOPMENT / D04

## Local configuration reference

### Local architecture

    Mac · Codex and Claude Code edit the same working tree in VS Code
      ├─ Next.js in a local Node process → Chrome preview
      ├─ Docker Compose → PostgreSQL, Redis, Mailpit and optional n8n
      └─ Local checks → GitHub pull request → Actions → GHCR
                                                 ↓
                                 Coolify staging → approved release

| Approach | Runs on the Mac | Runs in Docker | Tradeoff |
|---|---|---|---|
| Native | App, database, cache, tools and workflow service | Nothing required | Direct debugging, more local service configuration to maintain. |
| Fully containerized | Editor and browser | Application, worker and infrastructure | Consistent isolation, more container overhead and file synchronization. |
| Hybrid • proposed | Next.js, test runner and Python virtual environments | Databases, cache, mail testing and optional n8n | Fast frontend edits with isolated supporting services. |

### Toolchain and daily workspace

Start with pnpm workspaces. Pin the package manager in the root package.json and keep the Node major consistent across local terminals, CI and Docker. Add Turborepo only if multiple applications make build coordination worthwhile.

Keep each Python automation independent. For example, an invoice processor can use the following layout for scripts, transformation logic and tests. The store does not need a separate Python API at launch.

    automations/python/invoice-processor/
    ├── pyproject.toml
    ├── uv.lock
    ├── .venv/              local only, excluded from Git
    ├── src/
    └── tests/

### Local services and testing boundaries

| Tool or service | Proposed local endpoint | When used |
|---|---|---|
| Next.js | localhost:3000 | Frontend development |
| PostgreSQL and Redis | localhost:5432 and localhost:6379 | Data, jobs and cache |
| Mailpit | localhost:8025 for inbox | Email tests |
| n8n | localhost:5678 | Optional workflow tests, separate profile to be added later. |
| CRM, LMS and Python | localhost:3001, 3002 and 8000 | Later modules only |

Inspect migrations and seed data with Drizzle Studio. Use Mailpit to open order confirmations, invoices, download messages and future password resets without delivering to customers.

Use an isolated local n8n instance for offline experiments or changes to triggers. When an integration depends on the existing VPS, use a separate test workflow and test credentials. Keep real recipients and triggers disabled. If local model testing is needed, use an approved private route to the existing VPS Ollama instance.

[Node.js releases](https://nodejs.org/en/about/previous-releases) · [Next.js installation](https://nextjs.org/docs/app/getting-started/installation) · [Docker Compose profiles](https://docs.docker.com/compose/how-tos/profiles/)

Bind local development ports to loopback and check for conflicts. Use separate test and live credentials. Only variable names and placeholders belong in .env.example. Verify local ports and version choices before treating them as configured.

### Proposed local resource allocation

These are planning estimates.

| Application | Estimated RAM |
|---|---|
| macOS and background applications | 4–5 GB |
| VS Code | 0.5–1 GB |
| Chrome | 1–2 GB |
| Codex | 0.5–1.5 GB |
| Claude Code | 0.3–0.8 GB |
| Next.js | 0.5–1.5 GB |
| Docker and local services | 2–4 GB |

We should start with a Docker Desktop memory budget of approximately 4 GB, measure utilization and adjust accordingly.

I would avoid installing additional large language models locally at this stage.

### Complete development project structure

This is the project structure I recommend establishing gradually.

    beginer/
    │
    ├── AGENTS.md
    ├── CLAUDE.md
    ├── README.md
    │
    ├── .gitignore
    ├── .dockerignore
    ├── .editorconfig
    ├── .nvmrc
    ├── .env.example
    ├── compose.local.yaml
    ├── sync-skills.sh
    │
    ├── package.json
    ├── pnpm-workspace.yaml
    ├── pnpm-lock.yaml
    │
    ├── apps/
    │   ├── web/
    │   │   ├── src/
    │   │   │   ├── app/
    │   │   │   ├── components/
    │   │   │   ├── features/
    │   │   │   ├── content/
    │   │   │   ├── lib/
    │   │   │   └── types/
    │   │   ├── public/
    │   │   ├── tests/
    │   │   ├── Dockerfile
    │   │   └── package.json
    │   │
    │   └── worker/
    │
    ├── packages/
    │   ├── ui/
    │   ├── config/
    │   ├── database/
    │   └── contracts/
    │
    ├── products/
    │   ├── ebooks/
    │   └── templates/
    │
    ├── automations/
    │   ├── n8n/
    │   ├── personal/
    │   └── python/
    │
    ├── assets/
    │   ├── branding/
    │   └── mockups/
    │
    ├── infra/
    │   ├── docker/
    │   ├── compose/
    │   ├── scripts/
    │   └── backups/
    │
    ├── docs/
    │   ├── MVP.md
    │   ├── FEATURES.md
    │   ├── DESIGN.md
    │   ├── ARCHITECTURE.md
    │   ├── INFRASTRUCTURE.md
    │   └── DEPLOYMENT.md
    │
    ├── .agents/
    │   └── skills/
    │
    ├── .claude/
    │   └── skills/
    │
    └── .github/
        └── workflows/

Future CRM and LMS applications will be added when needed.

### Standard development commands

The preview setup defines dev and build. The rest of this table is a proposed script contract for later work.

These are proposed commands that we will define during setup.

| Command | Purpose |
|---|---|
| pnpm setup:local | Prepare local project dependencies |
| pnpm dev | Start website |
| pnpm dev:infra | Start PostgreSQL, Redis and Mailpit |
| pnpm dev:automation | Start optional n8n |
| pnpm dev:worker | Start background worker |
| pnpm dev:all | Start core development services |
| pnpm dev:stop | Stop local containers |
| pnpm db:migrate | Apply development migrations |
| pnpm db:seed | Load sample data |
| pnpm db:studio | Open database viewer |
| pnpm lint | Check code quality |
| pnpm typecheck | Verify TypeScript |
| pnpm test | Run unit tests |
| pnpm test:e2e | Run browser tests |
| pnpm build | Create production build |
| pnpm check | Run combined quality checks |

Once configured, your typical development session could start with:

    pnpm dev:infra
    pnpm dev

Then open:

    http://localhost:3000

### Environment and secrets management

We will keep separate credentials for each environment.

| Configuration | Development | Staging | Production |
|---|---|---|---|
| Database | Local | Test DB | Live DB |
| Redis | Local | Test instance | Production instance |
| Payments | Test payment step | Test step; Razorpay test keys in P1 | Disabled until P1, then Razorpay live |
| Email | Mailpit | Test destination | Customer delivery |
| Storage | Local sample files | Test storage | Private storage |
| n8n | Installed local n8n | Test workflows | Live workflows |
| AI | Mock or local model | Test integration | Approved providers |

#### Environment file example

    APP_ENV=development
    APP_URL=http://localhost:3000

    DATABASE_URL=
    REDIS_URL=

    # Stage P1 only. Leave unset during the MVP.
    RAZORPAY_KEY_ID=
    RAZORPAY_KEY_SECRET=

    <SECRET>
    N8N_WEBHOOK_SECRET=

    <SECRET>

    SMTP_HOST=
    SMTP_PORT=

    STORAGE_ENDPOINT=
    STORAGE_BUCKET=

Only placeholder files will be committed to Git. Live credentials will remain outside the repository.

### Automated testing environment

Since we're using AI-assisted development, testing should be part of the development foundation.

| Testing category | Tool |
|---|---|
| Code quality | ESLint |
| Formatting | Prettier |
| Type safety | TypeScript |
| Unit testing | Vitest |
| Component testing | React Testing Library |
| Browser testing | Playwright |
| Email testing | Mailpit |
| Database testing | Isolated PostgreSQL |
| Payment testing | Test payment step (M5), Razorpay test mode (P1) |
| Workflow testing | n8n test workflows |
| Accessibility | axe-core |

#### Example feature development cycle

    Read feature requirements
              ↓
    Define acceptance criteria
              ↓
    Implement feature
              ↓
    Run automated checks
              ↓
    Test in browser
              ↓
    Review with second AI assistant
              ↓
    Fix issues
              ↓
    Update documentation
              ↓
    Commit changes

### Phase 0 checklist

The original estimate was roughly 6–10 focused hours. The individual ranges below total 6 h to 10 h 45 min. These hours are included in the 105-hour launch plan. Start with a working shell, workspace and local preview. Spread optional setup across later milestones.

| Step | Minutes | Work | Evidence |
|---|---|---|---|
| 0.1 | 15–30 | Audit local development tools | Intel Mac, 16 GB RAM, 16 logical CPUs. Earlier checks found Git 2.54.0 and Python 3.10.18. Recheck the current versions. |
| 0.2 | 30–60 | Pin Node and pnpm | A fresh Mac terminal and both assistants report matching versions. Avoid relying on a private Codex runtime. |
| 0.3 | 30–45 | Restore the active project structure | Both assistants see the same beginer root, docs and apps/web. Keep brainstorming archives in the sibling directory. |
| 0.4 | 30–45 | Establish version control | Review ignores, author identity and the proposed private remote. Confirm no secrets or paid releases are staged. |
| 0.5 | 30–45 | Verify shared context | A fresh session identifies W01, its design constraints and current owner. |
| 0.6 | 45–90 | Review selected skills | Check source, version, license and dependencies. Verify discovery in each tool. |
| 0.7 | 30–45 | Pilot custom skills | Exercise rs-feature, rs-product and rs-handoff using fixture data when created. |
| 0.8 | 45–90 | Confirm local infrastructure | Verify Docker Desktop, Compose and isolated test data. Add PostgreSQL, Redis and Mailpit when needed. |
| 0.9 | 45–90 | Verify quality scripts | Run lint, type checking, unit tests, production build and browser checks on implemented paths. |
| 0.10 | 15–30 | Inspect VPS and staging | Record resource use and demonstrate a rollback while preserving existing n8n and Ollama. |
| 0.11 | 30–45 | Verify handoff | One assistant records a completed check and another resumes using the same files. |
| 0.12 | 15–30 | Mark the baseline | Keep a reviewed local commit, setup commands, open issues and next task. |

### Decisions before configuration

| Decision | Working recommendation | Confirm before changing |
|---|---|---|
| Project name | Decided 17 Dec 2026: keep beginer as the shared folder. | Settled. Use the same path in both assistants. |
| Repository | Check whether rajdac/rsinghsolutions exists. | Decided 17 Dec 2026: public repository (free plan). Keep paid files and secrets out of Git. |
| Learning style | The assistant explains each command, executes approved setup and verifies results. | Use hands-on mode instead if the owner wants to run commands personally. |
| Workspace | Hybrid setup, existing Node 26, pnpm, VS Code, the installed local n8n for development and the VPS n8n for staging. | Record accepted choices in docs/ARCHITECTURE.md and actual commands in README.md. |

### Example assignment board

Keep this in the Current section of docs/MVP.md. These are examples, not active assignments.

| Task | Owner | Status |
|---|---|---|
| DEV-001 · Environment setup | Codex | Proposed |
| WEB-001 · Design system | Codex | Pending setup |
| CONTENT-001 · Ebook planning | Claude Code | Pending topic approval |
| AUTO-001 · Lead automation | Unassigned | Pending |
| QA-001 · Homepage review | Claude Code | Pending preview |

DEVELOPMENT / D05

## Mac storage & commands

**Earlier scan.** This snapshot predates the 42 GiB reading in the Mac setup chapter. Check df -h . before large downloads.

**45 GiB available on 17 December 2026.** The Mac reports 466 GiB capacity and 397 GiB used on the Data volume at 90% utilization. APFS volumes share free space. Count the 45 GiB once. The VPS has its own disk.

### Largest folders in the home directory

| Folder | Measured GiB |
|---|---|
| `~/Desktop` | 130.84 |
| `~/Downloads` | 85.15 |
| `~/Library` | 48.14 |
| `~/projects` | 33.34 |
| `~/.ollama` | 18.54 |
| `~/anaconda3` | 12.28 |
| `~/.cache` | 3.50 |
| `~/Movies` | 3.27 |
| `~/.npm` | 3.08 |
| `~/.vscode` | 0.95 |
| `~/Music` | 0.95 |
| `~/.cursor` | 0.63 |
| `~/.pyenv` | 0.49 |
| `~/.codex` | 0.49 |

### Largest folders on the Mac Data volume

| Folder | Measured GiB |
|---|---|
| `/Users` | 343.28 |
| `/Applications` | 28.85 |
| `/usr` | 10.32 |
| `/private` | 5.05 |
| `/System` | 3.44 |
| `/Library` | 3.22 |
| `/Previous Content` | 0.25 |

The home folders are already included under /Users. Do not add the two tables together. The 17 December scan skipped inaccessible files. These are estimates of allocated space, not guaranteed savings. APFS snapshots, shared data and protected paths can affect totals.

**Space planning.** Earlier working estimate for development was roughly 9–21 GB of additional dependencies, browser binaries, local services, caches and product files. Start with the current space. Monitor Docker growth and review Desktop and Downloads first if more headroom is needed. Local .ollama and the VPS model are separate. No cleanup was performed.

### Read-only Terminal reference for macOS Zsh

``` bash
# Available disk space on the volume containing the current folder
df -h .

# Files and directories like ls, including hidden entries, largest first
du -sh ./*(DN) | sort -hr

# Human-readable file sizes, no recursive directory totals
ls -lhS

# Home folders by size. The first line may be the home total.
du -hd 1 ~ | sort -hr | head -21

# Inspect the largest user folders
du -hd 1 ~/Desktop | sort -hr | head -21
du -hd 1 ~/Downloads | sort -hr | head -21
du -hd 1 ~/Library | sort -hr | head -21
du -hd 1 ~/projects | sort -hr | head -21

# Inspect one filesystem, including only accessible paths
du -xhd 1 /System/Volumes/Data | sort -hr

# Docker engine must be running
docker system df -v
```

### Development storage allowance

The initial estimates were 0.5–1 GB for Node and pnpm, 1–3 GB for app dependencies, 1–2 GB for PostgreSQL and Redis images, 1–2 GB each for optional n8n and browser binaries, 3–8 GB for build caches and 1–3 GB for project files. That is about 8.5–21 GB of potential growth.

Use `df -h .` for current space. For a list comparable to `ls -l` with recursive folder totals, run `du -sh ./*(DN) | sort -hr` in Zsh. For individual file sizes use `ls -lhS`. APFS availability is shared across volumes. There is no 50 GB minimum for starting development.

DEVELOPMENT / D06

## Two subscriptions and one project memory

**Budget assumption.** You reported US$20 for each plan, so the base planning figure is US$40 per billing month before any taxes or extras. Account tiers, allowances and balances have not been inspected. Do not budget a fixed prompt count. Check usage in each account before long jobs.

| Decision | Practical rule |
|---|---|
| Sign in | Select your ChatGPT account for Codex and your Claude subscription for Claude Code. Check the displayed account and billing mode. API billing is separate. Do not add an API key just to run a coding extension. |
| Usage | Review the [Codex plan and usage information](https://help.openai.com/en/articles/11369540-using-codex-with-your-chatgpt-plan) and Claude Code’s [usage guide](https://code.claude.com/docs/en/costs). In Claude Code use /usage. Treat token-cost estimates separately from actual subscription charges. |
| One lead per task | Pick whichever assistant has the relevant context and available allowance. Use the other for independent content or a short review of risky changes. Avoid asking both to implement the same plan. |
| Save room for release work | Run checks locally first. Send one failing test and the relevant error lines. Use the second assistant for payment verification, migrations and rollback review. Skip second reviews for trivial copy changes. |
| Avoid surprise costs | Review extra usage settings before enabling them. GitHub Actions minutes, registry storage, hosting, external AI APIs and payment services have separate budgets. The coding subscriptions do not fund API calls from n8n or a public chatbot. |

### Shared context contract

Use the provided AGENTS.md as the common entry point and CLAUDE.md as its one-line import. Both assistants read the same checked-out files. Chat histories, usage limits, permissions and unsaved changes are separate. Keep the current handoff in docs/MVP.md. Use Git to share committed context across machines. In a single working folder, a saved file is visible immediately.

**Start a fresh session in each tool with this test**

    Read the shared instructions and only the Current block of docs/MVP.md.
    Report the active task, owner, next action and the W01 acceptance check.
    Do not edit or install anything.

Both should identify DEV-001 and the same paths. Compare their answers with the files. If they differ, check the working directory, saved changes, local overrides and the active branch. See [Codex instructions](https://developers.openai.com/codex/guides/agents-md/), [Claude memory](https://code.claude.com/docs/en/memory) and [Claude VS Code](https://code.claude.com/docs/en/vs-code).

### Skills in the order you will need them

| Step | Shared skill or method | What to verify |
|---|---|---|
| Setup | Three supplied SKILL.md templates, rs-feature, rs-product and rs-handoff | Identical sources are in .agents/skills and .claude/skills. Run sh sync-skills.sh to compare them. It stops on different files. Verify discovery in each client. |
| Planning | Superpowers brainstorming and writing-plans | Use the supported plugin for each client or selected compatible instructions. Use a short plan for W01. |
| UI | frontend-design and web-design-guidelines | Check actual output against the brand palette. React best practices are useful during implementation. |
| QA | Playwright CLI, systematic-debugging and verification-before-completion | Reuse the same browser tests and report the results once. |
| Products | rs-product plus PDF and n8n specialists | Check dependencies per client. Never grant a workflow reviewer production credentials. |
| Deployment | rs-handoff, human review and the release checklist | Share the digest and verification status. Do not give a skill permanent publishing credentials. |

The three local skills use portable Markdown only. Fresh-session discovery and invocation are pending. Optional third-party libraries, hooks and MCP integrations need separate verification in each assistant. The [full catalog](#superpowers-and-shared-skills) includes historical examples and tool-specific alternatives. Install only what the current task requires.

**Example handoff.** Codex implements W04 and records test results. Claude checks only the diff for invalid input and keyboard issues. The assigned writer updates Current. Swap roles freely if one subscription is nearing its limit.

DEVELOPMENT / D07

## Shared tasks and handoffs

### How to keep AI context small

This is the most important part of the setup.

                   New coding session
                           │
               ┌───────────┴───────────┐
               ▼                       ▼
             Codex                 Claude Code
               │                       │
               │                   CLAUDE.md
               │                       │
               └───────────┬───────────┘
                           ▼
                       AGENTS.md
                           │
                    Current task
                           │
                     MVP.md → Current
                           │
              ┌────────────┼────────────┐
              ▼            ▼            ▼
          FEATURES.md   DESIGN.md   ARCHITECTURE.md
              │            │            │
              └────────────┼────────────┘
                           ▼
                   Relevant skills
                           │
                           ▼
                  Implement and test
                           │
                           ▼
                    Update progress

#### AGENTS.md

Codex automatically discovers AGENTS.md instructions. Claude Code supports importing shared instructions using @AGENTS.md. This allows you to maintain one shared set of rules. Codex documentation · Claude Code documentation

My recommended AGENTS.md would look like this.

    # RSingh Solutions

    Digital products store and small business
    automation platform.

    ## Development approach

    - Frontend first using sample data.
    - Backend integrations after frontend review.
    - Build one agreed feature at a time.
    - Preserve existing working functionality.

    ## Project documentation

    Read only the sections relevant to the task.

    - docs/MVP.md — Current phase and next task
    - docs/FEATURES.md — Feature requirements
    - docs/DESIGN.md — UI and branding
    - docs/ARCHITECTURE.md — Technical decisions

    ## Session workflow

    1. Check the current task in MVP.md.
    2. Read relevant documentation sections.
    3. Inspect existing implementation.
    4. Implement the requested feature.
    5. Run relevant tests.
    6. Update progress if it changed.

    ## Rules

    - Avoid unrelated refactoring.
    - Never commit credentials.
    - Keep sample and production data separate.
    - Do not silently change approved design decisions.
    - Do not load historical planning documents
      unless needed.
    - Report unfinished or unverified work.

#### CLAUDE.md

This could literally contain one line.

    @AGENTS.md

That's it.

Claude-specific instructions can be added later if required.

Important: Avoid automatically importing all four documentation files into CLAUDE.md. Keep them as ordinary file references in AGENTS.md so they can be read on demand.

### How to document the digital products

I would treat each digital product as a small independent project within the same repository initially.

    products/
    │
    ├── expense-tracker/
    │   ├── PRODUCT.md
    │   ├── src/
    │   ├── tests/
    │   ├── samples/
    │   └── release/
    │
    ├── google-sheets-crm/
    │   ├── PRODUCT.md
    │   ├── src/
    │   ├── tests/
    │   ├── samples/
    │   └── release/
    │
    └── n8n-lead-automation/
        ├── PRODUCT.md
        ├── workflows/
        ├── tests/
        ├── samples/
        └── release/

Each product needs only one additional Markdown file when development begins.

#### PRODUCT.md template

    # Product Name

    ## Product ID

    ## Target customer

    ## Problem solved

    ## Features

    ## Requirements and dependencies

    ## Customer workflow

    ## Technical implementation

    ## Acceptance criteria

    ## Test cases

    ## Installation instructions

    ## Pricing and licensing

    ## Deliverables

    ## Release checklist

    ## Version history

This will allow you to switch between website development and product development without loading unrelated information.

Paid product source files and release packages should remain private and outside publicly served website directories.

### Recommended daily vibe coding workflow

#### Starting a new session

    Read the current MVP status and continue
    with the next incomplete task.
    Load only the relevant documentation.

#### Building a feature

    Implement W02 using our approved design system.
    Use sample data and verify mobile behavior.
    Do not connect live payments yet.

#### Creating a digital product

    Start B01.

    Create its PRODUCT.md specification,
    define customer outcomes and acceptance
    criteria, then prepare an implementation plan.

#### Switching from Claude to Codex

    Continue from MVP.md.

    Inspect the existing changes, verify the last
    completed task and proceed with the next item.

#### Reviewing code

    Review W02 against its acceptance criteria.

    Check functionality, mobile behavior,
    accessibility and regression risks.

#### Ending a session

    Update MVP.md with verified progress,
    remaining tasks, blockers and next action.

    Update other documentation only if a
    design or architecture decision changed.

If Codex and Claude are working simultaneously, assign separate tasks and use separate Git branches or worktrees to avoid conflicting edits.

### Verify Codex and Claude interoperability

We should test the setup before building the website.

| Test | Expected result |
|---|---|
| Start a new Codex session | Discovers AGENTS.md |
| Start Claude Code | Loads shared instructions |
| Ask for current project status | Identifies the correct MVP phase |
| Request W01 requirements | Finds the homepage specification |
| Request brand colors | Identifies Deep Ocean Teal |
| Discover shared skills | Recognizes installed skills |
| Execute a handoff | Updates project status appropriately |
| Switch coding assistants | Continues from the same documented state |
| Check Git | Identifies existing changes correctly |

We can perform these checks using documentation and temporary test fixtures without developing the actual website.

Deliverable: Verified cross-assistant workflow, with any unverified capabilities explicitly documented.

### Shared session rules

Open the same folder in both assistants. The chat histories are independent. Project instructions, source files, shared progress and Git history carry the handoff.

``` bash
cd ~/projects/rsinghsolutions/beginer
code .
claude
```

Use one editor per file. Never change branches in a shared working tree while the other assistant has pending work. Use a separate worktree for independent branches. Keep the current handoff short and replace stale entries.

| File | What to keep | When to read |
|---|---|---|
| AGENTS.md and CLAUDE.md | Shared rules and a one-line @AGENTS.md import for Claude | Startup |
| README.md | Human setup and verified commands | Onboarding |
| docs/MVP.md | Phase, task ID, owner, progress, blockers and next action | Resuming work |
| docs/FEATURES.md | Stable IDs and acceptance criteria | Feature work |
| docs/DESIGN.md | Approved tokens, components and responsive checks | UI changes |
| docs/ARCHITECTURE.md | Service boundaries and dated decisions | Technical changes |
| docs/INFRASTRUCTURE.md | Resource names, networks and backup inventory | Operations |
| docs/DEPLOYMENT.md | Deploy, verify and roll back | Release work |
| products/.../PRODUCT.md | Buyer outcome, release package and acceptance tests | One active product |

### Example handoff format

    Task and owner: W04 / assigned assistant
    Files touched:
    Last passing check and evidence:
    Failed or untested checks:
    Blocker or owner decision:
    Next action:
    Git branch and uncommitted changes:

Use a single owner for MVP.md updates. Track history in Git. Split off detailed module specifications only when CMS, CRM or LMS work starts.

DEVELOPMENT / D08

## Superpowers and shared skills

The kit includes three written project skills for review. All other custom skills are proposals. The archived response keeps earlier commands and the historical Node warning. Use the [latest audit](#mac-software-and-vs-code) for current setup.

[Original prompt and full response](#archive--original-answer-on-shared-skills) · [13-skill starter pack](#10-my-recommended-minimum-starter-pack)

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

The starter kit contains rs-feature, rs-product and rs-handoff. Confirm discovery before using them. The other commands are examples for later implementation.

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

### Archive · Original answer on shared skills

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

DEVELOPMENT / D09

## Local Git and public GitHub

### Step 6 · Review and commit locally

Git records changes on the Mac. GitHub stores the commits you push. Neither creates a running website. Use the following only after reviewing the starter ignore files and local app. Confirm you are in beginer, not its parent. If the folder already belongs to a repository, inspect it instead of initializing again.

``` bash
cd ~/projects/rsinghsolutions/beginer
git init -b main
git config --get user.name
git config --get user.email
git check-ignore .env apps/web/.env.local
git status --short
```

Set the repository-level author name and email if missing. Verify the two environment paths are ignored. Review hidden folders, private exports, paid products and workspace guides before adding the named paths. Adjust paths to files you have actually created.

``` bash
git add -- .gitignore .dockerignore .env.example .nvmrc package.json pnpm-workspace.yaml pnpm-lock.yaml
git add -- AGENTS.md CLAUDE.md README.md docs .agents/skills .claude/skills .vscode/extensions.json
git add -- apps/web compose.local.yaml sync-skills.sh infra
git diff --cached --stat
git diff --cached
```

If you see a credential or any unapproved file, stop and unstage it. When satisfied, run `git commit -m "Initialize RSingh web preview and shared instructions"`. The command creates a local checkpoint only.

### Step 7 · Connect the correct remote

``` bash
gh auth login --hostname github.com --git-protocol https --web
gh auth setup-git
gh auth status
gh api user --jq .login
git remote -v
gh repo view rajdac/rsinghsolutions --json nameWithOwner,visibility,defaultBranchRef
```

Confirm the intended owner is rajdac. A lookup failure could mean insufficient permission. Verify it in GitHub before choosing **one** path.

-   **New public repository (chosen).** After owner approval and confirmation that the name is available, run `gh repo create rajdac/rsinghsolutions --public --source=. --remote=origin`. Anyone can read a public repository, so first run `git status --ignored` and review the staged diff for secrets, paid files and private notes. Review `git remote -v` before the first push.
-   **Existing repository.** Confirm its visibility, access and owner. If origin is absent, run `git remote add origin https://github.com/rajdac/rsinghsolutions.git`. Then run `git fetch origin` and `git branch -a`. For existing history, work from a clone of that history and copy in reviewed files on a branch. Do not overwrite the remote or force a push.

For an approved empty remote, run `git push -u origin main`. Compare `git rev-parse HEAD` with `git ls-remote origin refs/heads/main`. For later work use the [branch routine](#daily-feature-development) and open a pull request with `gh pr create --base main --fill`. Confirm the checks before merging. [GitHub CLI repository creation](https://cli.github.com/manual/gh_repo_create)

DEVELOPMENT / D10

## Branch ownership and release types

**One working folder.** Use \~/projects/rsinghsolutions/beginer for both assistants. Keep historical plans in the sibling brainstorming folder. Restore the short instructions from the starter kit and update MVP.md with this scope before coding. Do not import this whole plan into every session.

**Daily routine.** Give one assistant the task ID, relevant acceptance check and file ownership. Let the other review or work on a separate deliverable such as a book. Inspect changes before editing. Coordinate branch changes. End with tested results, blockers and one next task in MVP.md. Use planning, frontend design, Playwright, debugging and verification skills selectively. Add rs-feature, rs-product and rs-handoff only as the workflow proves useful.

### Mac to VPS

1.  Resolve the earlier system Node issue, pin a supported runtime, verify both terminals and select one package manager. Use one private Git repository after approval. The proposed remote is rajdac/rsinghsolutions.
2.  Create a feature branch. Run local lint, type checks, unit tests, browser checks and production build. Review the diff and open a pull request.
3.  GitHub Actions checks the merged commit and builds Linux web and worker images. Publish privately to GHCR. Record commit and image digests. Use the repository root as Docker context for shared packages. Exclude secrets and paid content.
4.  In Coolify, deploy to restricted staging.rsinghsolutions.com with test data, credentials, private storage and isolated automations. Apply compatible migrations once. Confirm the release version.
5.  Owner approves promotion. Select the same tested image digests for production. Use production settings and check health, logs, callbacks, queue age and first transactions. Keep deployments manual during practice.
6.  If a release fails, pause affected actions and return to the previous image digests and matching configuration. Reconcile new data. An image rollback does not reverse a database migration.

**Product publishing differs from code deployment.** Upload each clean package privately under a versioned key. Record a checksum, test as a buyer and retain prior versions. A JSON listing change requires a website release initially. Paid bytes stay outside the public web image. For n8n, test a sanitized copy with test credentials before switching production triggers. Only one live workflow should process each event.

### Different deployment flows for different products

Since your business involves more than website development, we need several release workflows.

| Product type | Development | Deployment or delivery |
|---|---|---|
| Next.js website | Local Mac | GitHub → Docker → Coolify |
| Backend worker | Local Mac | GitHub → Docker → Coolify |
| Python application | Local Mac | GitHub → Docker → Coolify |
| Database changes | Versioned migrations | Controlled migration execution |
| Excel templates | Local creation | Private Cloudflare R2 storage |
| Google Sheets templates | Google Sheets | Controlled template distribution |
| n8n workflows | Test workflow | Versioned JSON → n8n |
| AI automation | Test workflow and sample data | n8n + Ollama |
| Downloadable workflow | Sanitized JSON | Private product storage |

This means you won't need to redeploy your entire website every time you release a new downloadable product once the catalog is database-backed.

### Branch ownership and release practice

| Example branch | Primary work | Independent check |
|---|---|---|
| feature/homepage | W01 hero and navigation | Responsive layout and keyboard flow |
| product/ebook-01 | B01 source and customer guide | Open the exported PDF on a phone |
| automation/lead-capture | A01 test workflow | Duplicate and outage tests |
| fix/checkout-error | Reproduce and resolve a failed order | Regression test and payment reconciliation |
| docs/mvp-update | Update current task and next action | Resume in a fresh assistant session |

Use short-lived branches from main. One assistant implements the feature and the other reviews it. Owner approval is required for production promotion. Avoid storing personal exports and paid packages in the public application image.

DEVELOPMENT / D11

## VPS architecture and capacity

    Buyer → Cloudflare → Coolify → Next.js web + server routes
                                    │
                  ┌─────────────────┼──────────────────┐
                  ▼                 ▼                  ▼
           PostgreSQL           Redis cache      Payment provider
           Orders, leads        Public catalog   Verified events
           and durable jobs
                  │
           TypeScript worker → Invoice, private file link and email
                  │
                  └→ n8n → Google Sheets, alerts, summaries
                             └→ Later: Jev, Ollama, external AI

    Owner → private network → private administration and monitoring

| Layer | First release | Later boundary |
|---|---|---|
| Interface | React and Next.js App Router, TypeScript, Tailwind and reusable components. shadcn/ui where useful. | Share tokens and components with CRM and LMS. |
| Content | Public JSON files for pages, product descriptions, approved FAQs and service copy. Keep sensitive product keys and pricing validation server-side. | A CMS publishes the same content structure and refreshes caches. |
| Business rules | Server-only commerce, enquiry and fulfillment modules. Verify access on every private request. | Add a versioned API when other apps need it. Introduce Python or FastAPI only for specialized work. |
| Data | Dedicated application PostgreSQL with Drizzle proposed. No Supabase. Leave n8n's separate database untouched. | Module-owned tables, migrations, identity and optional pgvector extension. |
| Redis | Cache public catalog summaries. Invalidate on publication. Read through to the source when unavailable. | Evaluate other uses after measuring performance. No duplicate job queue for launch. |
| Jobs | pg-boss in application PostgreSQL and a TypeScript worker. Coolify schedules reconciliation and cleanup. | Additional workers only if queue age or resource use requires them. |
| Automation | Existing n8n handles integrations and scheduled business communications. | Add decision models and reusable media processors independently. |
| Files and providers | Private object storage such as R2, transactional email such as Resend, Razorpay in P1 and a booking link. | Confirm provider eligibility, cost and access. Avoid embedding provider details in UI components. |

**Operating environment reported by owner.** Linux VPS, 4 vCPU, 8 GB RAM, 200 GB reported HDD, Docker, Coolify, private network, Cloudflare DNS, private n8n address, PostgreSQL for n8n and Ollama running llama3.2:3b. GitHub username rajdac. The reported 4 GB for Ollama needs measurement. No server capacity or remote repository is assumed verified.

**Resource policy.** Build images away from the VPS. Measure memory, swap, disk latency, CPU, queue lag and checkout response time before adding workloads. Stop unused staging services if necessary. Keep Ollama for now. If controlled tests show sustained pressure from local inference, reduce concurrency, compare external AI with synthetic inputs and switch only after quality, privacy and cost checks. Keep rollback available.

### Domain structure

| Domain | Purpose | Access |
|---|---|---|
| rsinghsolutions.com | Main website | Public |
| www.rsinghsolutions.com | Redirect to main website | Public |
| rsinghsolutions.com/store | Digital products | Public |
| rsinghsolutions.com/admin | Website administration | Protected |
| private n8n address | Automation platform | Restricted editor |
| staging.rsinghsolutions.com | Testing environment | Restricted |
| downloads.rsinghsolutions.com | Authorized product downloads | Signed access |

I would use private network for private administration wherever practical.

-   Server SSH access.
-   Coolify administration.
-   Database management.
-   Internal monitoring.
-   Internal development services.

Public webhook endpoints would remain accessible to the relevant external services while administrative interfaces are restricted.

### Backups — Important for self-hosting

Since several services will share one VPS, the server becomes a potential single point of failure.

I would establish the following backup strategy before accepting real payments.

| Resource | Backup strategy |
|---|---|
| Source code | Public GitHub repository (code and docs only, no secrets or paid files) |
| PostgreSQL | Automated off-site backups |
| n8n workflows | Version-controlled, sanitized exports |
| n8n database | Scheduled off-site backups |
| n8n encryption key | Separate secure backup |
| Paid digital products | Private object storage with independent backup |
| Coolify configuration | Regular configuration backups |
| Recovery | Periodic restore testing |

Coolify includes scheduled PostgreSQL backup capabilities. Coolify database backups

### What additional subscriptions do we need?

| Service | Recommendation |
|---|---|
| Vercel | Unnecessary initially |
| Supabase | Unnecessary initially |
| Managed PostgreSQL | Unnecessary initially |
| Managed Redis | Unnecessary initially |
| Trigger.dev | Unnecessary initially |
| n8n Cloud | Unnecessary |
| Additional VPS | Unnecessary initially |
| Transactional email | Required for automated email delivery |
| Off-site storage | Recommended |
| Payment gateway | Required for sales |

Your existing VPS can potentially cover most of the application infrastructure at launch.

### Server capacity before and after expansion

These are illustrative MB budgets from planning, not measured usage or recommended container limits. They show why the CMS, CRM and LMS should be added incrementally.

| Service | Expanded deployment estimate |
|---|---|
| Ubuntu, Docker and Coolify | 1,500 MB |
| Website, CMS and backend | 1,000 MB |
| CRM and LMS | 600 MB each |
| PostgreSQL services | 1,200 MB |
| Redis | 250 MB |
| Background workers | 400 MB |
| n8n | 1,000 MB |
| Monitoring | 250 MB |
| Total before local inference | 6,800 MB |
| Possible Ollama allocation | 4,000 MB |
| Combined scenario | 10,800 MB |

On the 8 GB VPS, measure idle usage, a normal order, simultaneous inference and a deployment separately. Record memory pressure, swap, CPU, disk latency, request latency, job age and restarts. Check whether 4 GB is a limit or observed use. Offload image builds, stop idle staging services and test lower inference concurrency before pricing a larger host. Never expose Redis, Ollama, the database or the worker to the public internet.

### When to introduce another service

Keep React, TypeScript and Next.js together for the site and backend. Redis caches replaceable data. pg-boss is the website queue. n8n handles integrations. Only add FastAPI or a Python worker for measured needs such as large spreadsheet processing, custom voice integrations or long-running document tasks. Valkey is a possible cache alternative, not a current dependency.

DEVELOPMENT / D12

## Jobs & automation

| Event | Process | Failure or repeat behavior |
|---|---|---|
| A01 · Enquiry | Website validates and saves a lead with a stable ID. n8n updates a Google Sheet, acknowledges receipt and alerts the owner. | Replaying the ID updates the same row. Retry pending notifications separately. |
| A02 · Lead follow-up | n8n schedules reminders for open leads and a daily owner summary, initially 9 am Asia/Kolkata. | Skip closed leads and already sent reminders. Owner reviews outbound follow-up. |
| A03 · Free download | n8n sends F01 to a validated address. Record marketing choice separately. | Handle invalid or repeat requests and provider failure without adding an unwanted subscription. |
| A04 · Purchase | Backend verifies provider signature, amount, currency and order. Save payment and a fulfillment request together. Worker issues invoice and item-specific access and sends email. | Replayed payment creates no duplicate grant. Retry delivery without a new charge. n8n receives a separate sale event for reporting. |
| A05 · Maintenance | Coolify runs pending-order reconciliation every 30 minutes and expired-link cleanup daily. | Log last success, process missed intervals after downtime and preserve purchase history. |
| A06 · Monitoring | Worker records job state, attempts, duration and errors. n8n summarizes sales and failures. | Alert on stuck jobs through a path that still works if n8n is unavailable. Provide a manual recovery procedure. |

**Boundary for the first 14 days.** A test-only n8n form flow may write directly to a test Sheet while the UI is being rehearsed. Before public use, persist enquiries in the application and replay pending work after outages. Keep AI, Sheets and reporting out of the payment authorization path.

### Python background workers

When we start developing more advanced automation products and services, we may require dedicated Python workers.

Examples include:

-   Large Excel file processing
-   PDF generation at scale
-   AI document analysis
-   Bulk image processing
-   Voice automation
-   Data extraction and transformation
-   Custom AI agents
-   Large report generation

At that stage, we could introduce:

    Python
      ├── FastAPI
      ├── Background workers
      ├── Celery or RQ
      └── Redis (if required)

We don't need to introduce this infrastructure during the initial website MVP.

### Monitoring background jobs

Eventually, our admin dashboard should include a background jobs section.

    Admin Dashboard
    │
    ├── Orders
    ├── Products
    ├── Customers
    ├── Automations
    │
    └── Background Jobs
        ├── Scheduled Jobs
        ├── Pending Jobs
        ├── Running Jobs
        ├── Completed Jobs
        ├── Failed Jobs
        ├── Retry History
        └── Execution Logs

Every important background job should support:

-   Execution status
-   Retry limits
-   Error logging
-   Duplicate prevention
-   Execution timestamps
-   Failure alerts
-   Manual retry where appropriate

### Payment failure drill

1.  Create an order using the server-side product price. Send the buyer to test checkout.
2.  Verify the provider event, payment status, amount, currency and order match. Record the event once.
3.  Save the paid order and a durable fulfillment request together. The worker creates one entitlement and invoice per order.
4.  Deliver a limited, expiring link to the matching private file. Retry delivery without a second charge. Keep enough information to reconcile an interrupted send.
5.  Notify n8n separately for reporting. An n8n or AI outage must not block purchased downloads.

### Operational drills

| Trigger | Simulate | Pass condition |
|---|---|---|
| Payment webhook | Send identical test payment events twice (Razorpay test events in P1) | One paid order and one entitlement per item. |
| Delivery | Pause the email destination, then retry | Buyer receives the correct file without a new charge. |
| Lead | Stop test n8n, submit and replay after recovery | One durable lead, one intended alert and an accurate status. |
| Scheduled job | Skip a test run during maintenance | Reconciliation catches the missed interval. |
| Reporting | Billing event arrives before an earlier notification | Use provider state and event IDs. Keep a review queue for discrepancies. |
| Model failure | Disable test inference | Lead capture, purchase and deterministic responses continue. |

A proposed booking reminder runs 24 hours before a scheduled call. Weekly and monthly summaries and later customer feedback workflows are optional extensions. Keep one scheduler per task. Record the timezone, last success, retry rules and escalation owner.

DEVELOPMENT / D13

## GitHub to staging to production

### Step 8 · Publish the first preview image

**Route.** GitHub source → GitHub Actions → GitHub Container Registry (GHCR) → manual Coolify deployment. Coolify pulls the image. GitHub does not need an inbound connection to your private Coolify dashboard.

The starter includes two inactive examples for a clean web-only workspace. Confirm the VPS is Linux amd64 with `uname -m` on the server before using this runner target. If it is ARM, adjust the build for the actual platform. Review all dependencies, action revisions, runner billing and registry permissions. Pin reviewed revisions before relying on this for production.

``` bash
git switch -c infra/web-preview
mkdir -p .github/workflows
cp -n infra/web.Dockerfile.example apps/web/Dockerfile
cp -n infra/web-ci.yml.example .github/workflows/web-ci.yml
git add -- apps/web/Dockerfile .github/workflows/web-ci.yml
git diff --cached
```

After review, commit the change, push the branch and open a PR. The example checks lint, TypeScript and the Next build. After merge to main it builds an image, checks the local container homepage and publishes a commit-tagged image using the GitHub Actions token. Open Actions → Web preview → publish → Summary. Save the full ghcr.io/rajdac/rsingh-web@sha256 digest. Verify the package is private. A successful push to GHCR does not deploy to either domain.

**Before selling.** Replace this initial template with the complete [release checks](#deployment-checks-and-recovery) including unit and browser tests, worker image, database migration plan and integration tests. Update the Docker build inputs when adding workspace packages. [GitHub publishing guide](https://docs.github.com/en/actions/tutorials/publish-packages/publish-docker-images)

### Step 9 · Connect Coolify to GHCR and DNS

1.  Use private network for administration. Check the existing proxy and n8n resources. Keep them untouched. Identify the actual VPS public IP, obtain an off-site backup and verify restore access.
2.  For a private GHCR image, set up read-only pull credentials for the deployment user on the target host. Use a dedicated classic token with read:packages and package access. Sign in with `docker login ghcr.io -u YOUR_GITHUB_USER` and enter the token at the password prompt. Never put it into Git, a Dockerfile or chat. Confirm a private pull by digest under the user Coolify uses.
3.  In Coolify create an RSingh project with separate staging and production environments. Select a Docker Image resource for each. Configure container port 3000 behind the proxy, without exposing that port to the public internet. Keep the internal worker without a public domain.
4.  In Cloudflare review existing records first. Add an A record named **staging** to the VPS public IPv4. Use AAAA only if IPv6 is working. Keep unrelated MX, TXT, n8n and live records intact. Do not put a private private network address in public DNS.
5.  Configure the staging resource domain as **https://staging.rsinghsolutions.com**. Configure a valid origin certificate and access protection before making it reachable. For example, use Cloudflare Access with a restricted origin or server-side authentication. Test that direct origin access cannot bypass the restriction. For proxied domains use Full (strict) once the origin certificate is trusted. Check other services before changing any zone-wide TLS setting.

[GHCR access](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-container-registry) · [Coolify images](https://coolify.io/docs/applications/deployments/docker-image) · [Cloudflare Full (strict)](https://developers.cloudflare.com/ssl/origin-configuration/ssl-modes/full-strict/)

### Step 10 · Verify staging.rsinghsolutions.com

Paste the full digest reference into the staging image field. Apply the staging-only settings in the environment matrix. For the initial scaffold use / for the health probe. Introduce /api/health before commerce and configure it only after that route exists. Deploy and inspect pull logs and container health. Check the preview while signed in and in a private browser. An anonymous user must see an access challenge or denial.

``` bash
dig +short staging.rsinghsolutions.com
curl -I https://staging.rsinghsolutions.com
```

Cloudflare proxy addresses may appear instead of the origin IP. A redirect or denial confirms only the boundary. Also sign in, verify the actual page, compare the running digest, test forms with synthetic recipients and rehearse a revert. If testing payment callbacks, protect the rest of staging and accept only verified test events (Razorpay test mode from P1) at the required endpoint.

### Step 11 · Promote to rsinghsolutions.com

After [release sign-off](#release-checks), select the approved staging digest in the separate production resource. Never rebuild a promotion. Use runtime settings for credentials and domain-specific values. Keep build-time public values environment-neutral. Take a verified backup and document the previous image and DNS records.

Configure **https://rsinghsolutions.com** in Coolify. Verify the origin, TLS and required dependencies before routing customers. For an existing site, plan a cutover window and prepare certificate validation first. With approval, set the root A record **@** to the VPS public IPv4 in Cloudflare. Optionally set www as a CNAME to rsinghsolutions.com and configure one canonical redirect at the proxy. Preserve mail and n8n records.

``` bash
dig +short rsinghsolutions.com
curl -I https://rsinghsolutions.com
```

Verify HTTPS and the intended page, order and lead handling, correct release digest, application logs and queue status. Check after 15 minutes and after the first scheduled run. If release checks fail, use the [rollback drill](#rollback-drill). Restoring an image cannot undo data writes. Restore DNS only for a routing problem and reconcile writes first.

DEVELOPMENT / D14

## Deployment checks and recovery

The examples below use the proposed pnpm workspace and apps/web layout. Use them only after the repository and scripts exist. Keep customer contact and checkout disabled in development.

### Files to create when the application is scaffolded

| Proposed file | Purpose |
|---|---|
| apps/web/Dockerfile | Separate web and worker targets sharing application code. Each has its own start command. |
| .dockerignore | Exclude secrets, paid files, local dependencies and build output from the website build context. |
| apps/web/.env.example | Document required variables without values. |
| package.json | Provide the dev, lint, typecheck, test, build, browser-test and migration scripts used below. |
| .github/workflows/checks.yml | Check pull requests with test-only settings. |
| .github/workflows/release.yml | Recheck main, build images, run container smoke tests, publish and report digests. |
| docs/INFRASTRUCTURE.md | Keep resource names, environment mapping, backup location and rollback instructions. |

### GitHub Actions and the image registry

-   For a pull request, install locked dependencies, run lint, type checks, unit tests, a production build and browser tests. Use synthetic records and mocked external services. Fail the check if a required test is skipped.
-   For a trusted merge to main, repeat checks against the merged commit. Build for the VPS platform on a GitHub-hosted runner to keep build load off the 8 GB server. Smoke-test each built image before publishing it.
-   Publish private web and worker packages to GitHub Container Registry (GHCR). Use the workflow token with read access to repository contents and write access to packages only in the publishing job. Record the Git commit and each image digest in the release summary. Retain previous working images.
-   Give the VPS read-only package access through a credential supported by GHCR. Test a private pull as the Coolify deployment user. Keep production secrets out of GitHub builds. The manual flow needs no public access to the Coolify dashboard from GitHub.

### Coolify and Cloudflare

Create separate staging and production environments in Coolify. Use Docker Image resources, initially just the web application. Add the worker when queues are introduced. Leave the existing n8n database and Ollama containers unchanged.

| Setting | Staging | Production |
|---|---|---|
| Domain | staging.rsinghsolutions.com with restricted access | rsinghsolutions.com after approval |
| Database and jobs | Dedicated test database, user and queue | Separate live database, user and queue |
| Redis | Isolated test cache | Isolated live cache |
| Payment and email | Test credentials and email sink | Live credentials and verified sender |
| Downloads | Private sample objects | Private versioned paid files |
| n8n and Sheets | Test workflow, Sheet and owner-only destination | Approved workflow and business destinations |

Configure DNS and TLS only when the appropriate resource is ready. Keep administration private over private network. If a payment provider must reach staging, expose only the required test callback through a restricted design that verifies provider signatures. Keep the rest of staging protected. Do not expose the database, cache or worker on a public port.

For the proposed web container use internal port 3000 and a lightweight /api/health endpoint. Verify the configured port matches the running image. Test database readiness separately. Monitor worker heartbeat and queue age. Configure server secrets at runtime. Keep environment-dependent browser values out of build-time NEXT\_PUBLIC\_ variables where they would prevent promoting the same image.

### Daily feature development

Example task W04 adds the automation savings calculator. Start from the repository root after setup. These commands assume main tracks the private remote, pnpm scripts exist and the working tree is clean. If another assistant has uncommitted changes, coordinate before switching branches.

    git status --short --branch
    git switch main
    git pull --ff-only origin main
    git switch -c feature/w04-savings-calculator
    pnpm install --frozen-lockfile
    pnpm run dev

Open the local URL printed by Next.js. Test the calculator at phone and desktop widths. The reference inputs of 2 hours per day, 25 days, 70% and ₹500 per hour should produce 35 hours and ₹17,500 per month. Also test zero, invalid inputs and the consultation link.

Stop the dev server before running the release checks. Configure the browser test script to start its own test server.

``` bash
pnpm run lint
pnpm run typecheck
pnpm test
pnpm run build
pnpm run test:e2e
git status --short
git diff
```

Stage only the reviewed changes. The example path assumes the calculator lives in that feature folder. Include its tests and any related files after inspecting them.

``` bash
git add -- apps/web/src/features/savings-calculator/
git diff --cached --stat
git diff --cached
git commit -m "W04: calculate monthly automation savings"
git push -u origin feature/w04-savings-calculator
```

Open a pull request into main. Include the feature ID, screenshots, test results, risks and rollback plan. Ask the second assistant to review the diff. The owner reviews the checks and merges when satisfied.

### Deploy to staging

1.  In GitHub Actions, open the successful release run for the merged commit. Copy the full web digest and the worker digest if applicable. Record the current working release first.
2.  In Coolify, open the staging Docker Image resource. Paste the complete image reference using the actual registry path and digest. For example, `ghcr.io/rajdac/rsingh-web@sha256:<64-hex-digits>`. Use the worker reference for the worker resource. Never substitute a mutable latest tag.
3.  Verify staging credentials and test destinations. For schema changes, back up staging, review the migration and run it once as a controlled release step. Prefer additive changes that old and new code can both use.
4.  Save and deploy. Check the pull log, health result and running version. When job formats change, deploy a worker that can read both formats before the new web producer starts sending them.
5.  Complete the checks below and record the result. Stop if a required check fails. Fix through Git so the server and repository stay aligned.

| Check | Expected result |
|---|---|
| Homepage and calculator | Mobile and desktop render correctly. The known calculation passes. |
| Enquiry | One test lead, one Sheet row, one owner alert. AI failure still preserves the lead. |
| Checkout | A failed test payment grants no access. One successful test payment creates one entitlement. |
| Delivery | Repeat the same event and simulate an email failure. A retry does not create another charge or invoice. |
| Download | The correct sample file opens. Expired and wrong-product access fail. |
| Cache and worker | With staging cache unavailable, prices remain correct. A stopped and resumed test worker drains pending work. |
| VPS | Check memory, swap, CPU, disk space and job delays during rollout. Existing n8n and Ollama still respond. |

Test only implemented features for early previews. Record missing checks as pending. Do not treat a visual preview as an approved commerce release.

### Promote and recover

**Production decision.** For the practice month, first rehearse promotion on a second protected test target with dummy data. Do not point the live domain at a test checkout. Confirm provider setup, policies, customer support and recovery readiness before accepting real orders.

1.  Record owner approval, previous digests, runtime settings version, database migration version and a verified off-site backup reference. Avoid concurrent releases.
2.  Check free memory for overlapping containers. If the VPS lacks headroom, stop unneeded staging resources and use a planned maintenance window. Avoid promising uninterrupted service.
3.  Confirm production-specific settings and destinations. Apply only the reviewed compatible migration once. Promote the same tested image digests through the production resources. Never copy staging data or test credentials.
4.  Verify the live version, health, navigation and public pages. Check worker heartbeat, payment callback status, errors and queue age. Use a designated internal lead for verification. Do not create real charges as a routine test.
5.  Monitor the first 15 minutes and the next scheduled run. Write the release record and update the current MVP handoff.

### Rollback drill

If readiness fails, orders stop progressing, duplicate fulfillment appears or resources become unstable, pause the affected action and preserve logs. Switch the relevant Coolify resources back to the recorded previous digests and redeploy. Restore the matching configuration if changed. Check web health, queued jobs and affected orders before reopening.

**Database changes need their own recovery plan.** Redeploying an image does not undo a migration. Keep older columns until the rollback window closes. If data repair is needed, restore the backup into isolation first and reconcile transactions since the backup. Do not overwrite live orders with an older snapshot.

### Release paid downloads and n8n workflows

**Example B01.** Package the clean expense tracker, sample data, instructions, version and license. Verify the ZIP as a new buyer. Upload it privately as `products/B01/1.0.0/ai-for-small-business.zip` to the proposed R2 bucket. Record its checksum and object key. Test through the staging catalog, then approve the live catalog version. Keep the previous file and track which version each purchase includes.

When the catalog is database-backed, a file-only update can point new purchases to a new version without a website deployment. A catalog embedded in code still needs the website release process. Never include paid files in public folders or the application image.

**Example T01.** For internal automation, export a sanitized copy, inspect it for identifiers and embedded secrets, import it inactive, bind test credentials and run a sample event. Switch to the approved version without running two production triggers for the same event. Retain the previous workflow for rollback. For a product sale, distribute a separate credential-free template.

### Release record template

    Release / date / owner / environment
    Feature IDs / change summary / pull request
    Git commit / workflow run
    New and previous web digests
    New and previous worker digests
    Migration version / backup reference / config revision
    Product version and checksum / n8n workflow version
    Checks passed / skipped / failed
    Promotion decision / rollback result
    Next action / responsible person

### Official references

-   [GitHub Actions — publishing Docker images](https://docs.github.com/en/actions/tutorials/publish-packages/publish-docker-images)
-   [Coolify — Docker Image resources and digests](https://coolify.io/docs/applications/deployments/docker-image)
-   [Coolify — private registry access](https://coolify.io/docs/applications/builds/docker-registries)
-   [Coolify — health checks](https://coolify.io/docs/applications/configuration/health-checks) and [rolling updates](https://coolify.io/docs/applications/deployments/rolling-updates)
-   [Next.js — environment variables](https://nextjs.org/docs/app/guides/environment-variables)

### Rehearsal milestones

| Window | Practice | Keep as evidence |
|---|---|---|
| Days 1–7 | Deploy and revert a text change on protected staging | Working image digest and previous digest |
| Days 8–14 | Publish a sample book and test the templated workflows | Download checksum and clean import result |
| Days 15–21 | Replay payments, stop and resume the worker, restore data privately | Order verification, recovery notes and owner decision |
| After launch | Repeat on a fresh host for a fictional second business | Downtime, measured cost and an operator guide |

For later staging automation, use an authenticated deployment integration when a tested image is published. Keep live deployment under manual approval. Retain previous image versions and separate recovery plans for application code, credentials and databases.

DEVELOPMENT / D15

## Release checks

Local checklist · Record shared results in MVP.md

### Public enquiry release

-   [ ] Approved domain, branding, truthful service copy and contact details. No fake testimonials or unlabeled simulations.

-   [ ] Verify mobile at 375 px, desktop at 1440 px, keyboard navigation, focus, contrast, error states and clean browser logs.

-   [ ] Confirm booking, WhatsApp contact and form validation. A duplicate test enquiry creates one lead and one intended notification.

-   [ ] Confirm contact privacy, data retention and optional marketing choices. Keep management interfaces private.

-   [ ] Demonstrate backup recovery and rollback. Check alerts, HTTPS, sitemap and analytics without customer details.

### Additional commerce release (stage P1)

-   [ ] All advertised files are final, versioned, licensed and tested by opening a clean download. Templates contain no credentials.

-   [ ] Owner confirms product prices, tax treatment, invoice requirements, payment eligibility, terms, refund and delivery policies.

-   [ ] Test failed, mismatched, repeated and successful payment events. No access before verification. No double fulfillment.

-   [ ] Test expired links, wrong-product requests and email failure. Recover delivery without charging again.

-   [ ] Confirm order reconciliation with n8n unavailable, worker restart and cache failure. Record how to support a buyer manually.

-   [ ] Verify private files, live credentials, authorized callback URLs, monitored inbox and owner sign-off before enabling real checkout.

**Release outcomes.** All applicable checks pass → owner may enable the corresponding release. Commerce blocked → publish only verified services and clearly label unavailable products. Enquiry release blocked → keep staging private and record the failed check, owner and next retest.

| Decide | Proposed default | Needed by |
|---|---|---|
| Available time | Five focused hours per working day. Track actual hours and revise the day 21 target if needed. | Day 1 |
| Audience | Consultants, trainers and small service businesses. | Day 2 |
| Offer | Two practical ebooks, two rules-based workflows, one free checklist. | Day 2 |
| Content and pricing | Approve titles, sales copy, licenses, sample prices and taxes. | Day 11 |
| Commercial readiness | Email and storage checks start in M0. Razorpay starts in P1; the MVP release is services-only. | Day 1 and P1 |
| First enhancement | JSON assistant, followed by Jev only where routing tests show value. | After release |

**Success measure.** A new buyer can understand the offer, see a safe demonstration, complete an approved purchase and use the file. A prospect can request assistance. The owner can follow both journeys, handle failure and explain how the same setup would work for a client.

DEVELOPMENT / D16

## VPS migration and restore

Practice on a separate host before offering managed deployments.

### VPS migration workflow

             Existing VPS
                       │
            ┌──────────┼───────────┐
            ▼          ▼           ▼
         GitHub     Database    Off-site
         Images     Backups     Storage
            │          │           │
            └──────────┼───────────┘
                       ▼
                    New VPS
                       │
                Install Docker
                       ↓
              Deploy applications
                       ↓
               Restore databases
                       ↓
              Restore configuration
                       ↓
              Verify all modules
                       ↓
           Final data synchronization
                       ↓
              Switch Cloudflare DNS
                       ↓
               Monitor and verify

We must also preserve n8n's existing encryption key when restoring its encrypted credentials. n8n encryption key documentation

I would include a migration rehearsal as a mandatory project milestone before offering managed deployments to clients.

### Migration inventory and rehearsal

**Portability test.** A new operator should be able to deploy a clean copy using only the repository, registry images, documented configuration, separately stored secrets and verified backups. A GitHub clone alone cannot restore customer or student data.

| Asset | What must move |
|---|---|
| Applications | Versioned Docker images and digests, Compose definitions, ports, health checks and release history. Avoid fixed VPS addresses and machine-specific paths. |
| PostgreSQL | Tested backups per database, roles and grants, extension list and migrations. Record database versions. Include the job state and reconcile in-flight work. |
| Redis | Start empty and rebuild the cache. Keep payments, access rights and progress in PostgreSQL. |
| Files | Keep product packages, blog media and learning assets in external object storage. Record keys, checksums and access rules. Back up originals separately. |
| n8n | Back up its database, persistent data, existing encryption key, workflow versions and provider settings. Preserve the same key when restoring encrypted credentials. Keep test triggers inactive. |
| Operations | Record DNS, TLS, private network access, scheduled tasks, environment variable names, callback URLs, health checks and alert destinations. Store secret values outside Git. |

### Migration rehearsal

1.  Provision a temporary second VPS or isolated clean environment. Use the same image digests and compatible database versions. Recreate configuration from the repository and protected secret store.
2.  Restore sanitized databases and media references first. Keep workers, email, scheduled tasks and outbound workflows disabled. Validate with a private hostname.
3.  Test login permissions, draft visibility, ordering, CRM data, enrollment, course progress and file access. Compare record counts and sample file checksums. Record restore time.
4.  For a real cutover, schedule a maintenance window. Stop writes, pause old workers and schedules, preserve incoming provider events for reconciliation and take the final consistent backup. Restore and validate it.
5.  Switch the relevant Cloudflare records and check TLS, payment callbacks and sign-in redirects. Enable workers and schedules on one host only. Check missed events, orders and enrollments. Keep the old host read-only during verification.
6.  If switching back before new writes, restore the old routing and services. After new writes, reconcile changes first. A DNS reversal alone could lose orders or lesson progress.

**When to split hosts.** Start on the Existing VPS with 4 vCPU, 8 GB RAM and 200 GB reported storage. Keep optional staging services off when idle. Measure CPU, memory, swap, disk latency, worker backlog and response time during AI inference and deployments. Avoid local video transcoding. If Ollama is the measured bottleneck, trial an external model before removing it. If another module is responsible, move that service instead. A separate host still needs a private route to the backend.
