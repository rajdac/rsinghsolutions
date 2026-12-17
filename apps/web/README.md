# apps/web

The RSingh Solutions website (Next.js, React, TypeScript). Run these from the beginer root:

- `pnpm install` installs the exact versions in pnpm-lock.yaml
- `pnpm dev` starts the preview at http://localhost:3000 with hot reload
- `pnpm lint`, `pnpm typecheck` and `pnpm build` are the checks to run before a commit

Local settings go in `apps/web/.env.local` (copy from the root `.env.example`). The repository is public: never commit `.env` files, paid product files or real customer data. Use the JSON fixtures for sample data.

Payments: there is no Razorpay code until stage P1. M5 adds a test payment step that must refuse to run in production.
