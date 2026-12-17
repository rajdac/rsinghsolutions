# RSingh Solutions

Website, digital products and automation services for small business owners. Start with [PROJECT_CONTEXT.md](PROJECT_CONTEXT.md), then [docs/MVP.md](docs/MVP.md) for the current task.

This repository is public. Never commit secrets, `.env` files, customer data, paid products or workflow exports. See [SECURITY.md](SECURITY.md).

## Requirements

- Node 26 (see `.nvmrc`) and pnpm 12.29.0 (pinned in `package.json`)
- Docker Desktop with Compose, for local Postgres, Redis and Mailpit
- Optional: the local n8n at http://localhost:5678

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

## Checks before every commit

```sh
pnpm lint
pnpm typecheck
pnpm build
git diff --staged                  # look for secrets and paid files
```

Commands here are recorded as they are verified in M0. Anything not yet verified is marked in docs/MVP.md.

## Where things are

See [docs/STRUCTURE.md](docs/STRUCTURE.md) for the full folder plan and [docs/TECH-STACK.md](docs/TECH-STACK.md) for each tool and why it was chosen.
