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

Sign in first (above). VS Code uses the same Git and the same sign-in as the terminal, so set it up once. The usual order is pull, status, add, diff, commit, push.

| Step | Terminal | VS Code (Source Control, Ctrl+Shift+G) |
|---|---|---|
| Get the latest before you start | `git pull` | ... menu → Pull |
| See what changed | `git status`, then `git diff` | Click a file under Changes |
| Choose files to save | `git add README.md` | Click + next to the file |
| Check what will be saved | `git diff --staged` | Click a file under Staged Changes |
| Save a commit on this Mac | `git commit -m "docs: DEV-001 short summary"` | Type the message, click Commit |
| Publish to GitHub (public) | `git push` | Sync Changes (pulls, then pushes) |

Copy commands without any `#` comment, because the Mac Terminal can treat it as part of the command. Press `q` to leave a long view. [CONTRIBUTING.md](CONTRIBUTING.md) shows how to write commit messages.

For a feature or fix, use a branch:

| Command | What it does |
|---|---|
| `git switch -c feat/W01-homepage` | Creates a branch and moves to it |
| `git push -u origin feat/W01-homepage` | Publishes the branch the first time |
| `gh pr create` | Opens a pull request for review |
| `git switch main` | Goes back to the main version |

To look back or undo safely:

| Command | What it does |
|---|---|
| `git log --oneline -5` | Shows the last five commits |
| `git log --oneline origin/main..HEAD` | Shows commits on main that are not on GitHub yet |
| `git restore --staged README.md` | Unpicks a file but keeps the edits |

Don't use `git clean`, `git reset --hard` or `git push --force` here. They can permanently delete work, and ignored files such as `planning/archive/` have no copy on GitHub.

On a new Mac, also set the name and private email that appear on commits. GitHub shows the address under Settings → Emails:

```sh
git config --global user.name "Your Name"
git config --global user.email "ID+username@users.noreply.github.com"
```

## Find or recover an older version

Git keeps every committed version. When the owner accepts a milestone, we tag its commit (`m0-accepted`, `m1-accepted` and so on), so its files are easy to find later:

```sh
git tag -a m0-accepted -m "M0 accepted"
git push origin m0-accepted
```

| Command | What it does |
|---|---|
| `git tag` | Lists the tags |
| `git ls-tree -r --name-only m0-accepted` | Lists every file as it was at M0 |
| `git show m0-accepted:docs/TECH-STACK.md` | Opens the M0 version of one file |
| `git diff m0-accepted main --stat` | Shows what has changed since M0 |
| `git log --oneline --grep="DEV-001"` | Lists the commits for one feature or bug ID |
| `git log --oneline -- docs/TECH-STACK.md` | Lists the commits that changed one file, even if it was deleted |
| `git restore --source=m0-accepted docs/TECH-STACK.md` | Puts the M0 version back in the folder |

Only `git restore` changes your files. It replaces the current copy, so commit your edits first, then review with `git diff` and commit the result.

Git cannot recover files it ignores: `planning/archive/`, `products/private/`, `automations/private/`, `automations/personal/` and the `.env` files. Back those up separately, for example with Time Machine.

## Work with the assistants

All three options read the same `AGENTS.md` and docs, so any of them can pick up the work. Start each session with: "Read Current in docs/MVP.md and tell me the next step."

| Option | Open it | Useful commands |
|---|---|---|
| Claude Code in VS Code | File → Open Folder → `beginer`, then click the Claude icon. Accept or reject each edit it shows as a diff | `/usage`, `/clear` |
| Codex in VS Code | Install the ChatGPT extension (`openai.chatgpt`), click the Codex icon and sign in with ChatGPT | `/review` to check Claude's changes, `/status` for limits |
| Claude in the terminal | `cd` to the `beginer` folder, then run `claude` | `/usage` for limits, `/clear` between tasks, `/compact` during long ones, `/plugin` to see plugins |

- One assistant at a time on a task: Claude builds, then Codex reviews.
- One feature per session. End with "do the handoff" so the next session can carry on.

[CONTRIBUTING.md](CONTRIBUTING.md) has the full workflow and [docs/SKILLS-GUIDE.md](docs/SKILLS-GUIDE.md) says which skill to use when, with a first-time guide to `rs-milestone`.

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
