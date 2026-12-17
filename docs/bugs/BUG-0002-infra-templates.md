# BUG-0002 · Docker and CI templates

Found by Codex in the M0 code review, 17 Dec 2026, DEV-001. Both templates are inactive, so nothing live was affected.

## Cause
Present since the baseline commit 3eea891.

- web.Dockerfile.example started Next.js from /workspace, but the build is in apps/web/.next.
- web-ci.yml.example ran `tsc` without generating Next.js route types first, so a fresh checkout failed with "Cannot find name 'LayoutProps'".
- .dockerignore did not exclude saved Playwright sign-in files.

## Fix
Start from /workspace/apps/web, run `pnpm -C apps/web typecheck` in CI, and ignore `.auth/`, `auth.json`, `storage-state*.json` and `.playwright-cli/`. Fix commit: the commit that adds this file.

## Regression check
In a fresh clone, the old start command failed and the new one returned HTTP 200. The old type check failed and the new one passed. A test Docker context with fake sign-in files left them out. The full image build and the live CI run are checked in M2.
