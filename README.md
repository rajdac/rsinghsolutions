# RSingh Solutions

Website, digital products and automation services for small business owners. Start with [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md), then [docs/MVP.md](docs/MVP.md) for the current task.

This repository is public. Never commit secrets, `.env` files, customer data, paid products or workflow exports. See [SECURITY.md](SECURITY.md).

## Requirements

- Node 26 (see `.nvmrc`) and pnpm 12.29.0 (pinned in `package.json`)
- Docker Desktop with Compose, for local Postgres, Redis and Mailpit
- Optional until M4: the local n8n at http://localhost:5678

## First run

```sh
pnpm install                       # install exact versions from pnpm-lock.yaml
cp .env.example .env               # then set POSTGRES_PASSWORD
cp .env.example apps/web/.env.local
pnpm dev                           # http://localhost:3000
```

Local services, when a milestone needs them:

```sh
docker compose -f compose.local.yaml up -d    # Postgres 5432, Redis 6379, Mailpit 8025
docker compose -f compose.local.yaml down
```

## Sign in to GitHub (once per Mac)

```sh
brew install gh                    # GitHub's command-line tool
gh auth login --hostname github.com --git-protocol https --web
gh auth status                     # shows the signed-in account
```

1. Answer Yes if it asks to authenticate Git with your GitHub credentials. This lets `git push` work.
2. Terminal shows a one-time code and opens GitHub in the browser. Type the code there and click Continue.
3. Check that the page names GitHub CLI and the right account, then click Authorize.

Only enter a code shown in your own Terminal, from a command you just ran. Never use a code someone sends you, and never share yours. If the code expires, press Control+C and run the command again.

## Everyday Git

Sign in first (above). VS Code uses the same Git and the same sign-in as the terminal, so set it up once.

| Step | Terminal | VS Code (Source Control, Ctrl+Shift+G) |
|---|---|---|
| See what changed | `git status`, then `git diff` | Click a file under Changes |
| Choose files to save | `git add README.md` | Click + next to the file |
| Check what will be saved | `git diff --staged` | Click a file under Staged Changes |
| Save a commit on this Mac | `git commit -m "docs: DEV-001 short summary"` | Type the message, click Commit |
| Get changes from GitHub | `git pull` | ... menu → Pull |
| Publish to GitHub (public) | `git push` | Sync Changes (pulls, then pushes) |

On a new Mac, also set the name and private email that appear on commits. GitHub shows the address under Settings → Emails:

```sh
git config --global user.name "Your Name"
git config --global user.email "ID+username@users.noreply.github.com"
```

## Work with the assistants

All three options read the same `AGENTS.md` and docs, so any of them can pick up the work. Start each session with: "Read Current in docs/MVP.md and tell me the next step."

| Option | Open it | Useful commands |
|---|---|---|
| Claude Code in VS Code | File → Open Folder → `beginer`, then click the Claude icon. Accept or reject each edit it shows as a diff | `/usage`, `/clear` |
| Codex in VS Code | Install the ChatGPT extension (`openai.chatgpt`), click the Codex icon and sign in with ChatGPT | `/review` to check Claude's changes, `/status` for limits |
| Claude in the terminal | `cd` to the `beginer` folder, then run `claude` | `/usage` for limits, `/clear` between tasks, `/compact` during long ones, `/plugin` to see plugins |

- One assistant at a time on a task: Claude builds, then Codex reviews.
- One feature per session. End with "do the handoff" so the next session can carry on.

[CONTRIBUTING.md](CONTRIBUTING.md) has the full workflow and [docs/SKILLS-GUIDE.md](docs/SKILLS-GUIDE.md) says which skill to use when.

## Checks before every commit

```sh
pnpm lint
pnpm typecheck
pnpm build
git diff --staged                  # look for secrets and paid files
```

Install, preview, lint, typecheck and build were verified on 17 Dec 2026. The Docker Compose file is valid, but its services have not been started yet.

## Where things are

See [docs/STRUCTURE.md](docs/STRUCTURE.md) for the full folder plan and [docs/TECH-STACK.md](docs/TECH-STACK.md) for each tool and why it was chosen.
